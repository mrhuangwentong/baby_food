import Foundation
import SwiftUI

@MainActor
final class AppStore: ObservableObject {
    @Published var profile: BabyProfile {
        didSet { saveProfile() }
    }

    @Published var selectedCategory: MealCategory = .all
    @Published private(set) var passedRecipeIdsToday: [String] = []
    @Published private(set) var todayPickedIds: [String] = []
    @Published private(set) var favoriteIds: Set<String> = []
    @Published private(set) var swipeHistory: [SwipeActionRecord] = []

    struct SwipeActionRecord: Equatable {
        let recipeId: String
        let wasLiked: Bool
    }

    let allRecipes: [Recipe] = RecipeDatabase.allRecipes

    private let profileKey = "baby_food_profile_v1"
    private let passedKey = "baby_food_passed_today_v1"
    private let pickedKey = "baby_food_picked_today_v1"
    private let favoritesKey = "baby_food_favorites_v1"
    private let lastActiveDayKey = "baby_food_last_day_v1"

    init() {
        if let data = UserDefaults.standard.data(forKey: profileKey),
           let decoded = try? JSONDecoder().decode(BabyProfile.self, from: data) {
            self.profile = decoded
        } else {
            self.profile = BabyProfile()
        }

        let todayToken = Self.dayString(for: Date())
        let savedDay = UserDefaults.standard.string(forKey: lastActiveDayKey)

        if savedDay == todayToken {
            self.passedRecipeIdsToday = UserDefaults.standard.stringArray(forKey: passedKey) ?? []
            self.todayPickedIds = UserDefaults.standard.stringArray(forKey: pickedKey) ?? []
        } else {
            // 新的一天自动刷新今日推荐池，每天一打开都有新鲜推荐
            UserDefaults.standard.set(todayToken, forKey: lastActiveDayKey)
            UserDefaults.standard.removeObject(forKey: passedKey)
            UserDefaults.standard.removeObject(forKey: pickedKey)
            self.passedRecipeIdsToday = []
            self.todayPickedIds = []
        }

        let savedFavs = UserDefaults.standard.stringArray(forKey: favoritesKey) ?? []
        self.favoriteIds = Set(savedFavs)
    }

    private static func dayString(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }

    private func saveProfile() {
        if let data = try? JSONEncoder().encode(profile) {
            UserDefaults.standard.set(data, forKey: profileKey)
        }
    }

    private func saveTodayState() {
        UserDefaults.standard.set(Self.dayString(for: Date()), forKey: lastActiveDayKey)
        UserDefaults.standard.set(passedRecipeIdsToday, forKey: passedKey)
        UserDefaults.standard.set(todayPickedIds, forKey: pickedKey)
    }

    private func saveFavorites() {
        UserDefaults.standard.set(Array(favoriteIds), forKey: favoritesKey)
    }

    // MARK: - 过敏源安全引擎
    /// 返回某道菜谱命中的宝宝过敏原名称列表；若为空数组代表安全可推荐
    func matchedAllergens(for recipe: Recipe) -> [String] {
        var hits: [String] = []

        // 1. 检查预设常见过敏源标签与食材文本
        for tag in profile.presetAllergens {
            if recipe.allergenTags.contains(tag) {
                hits.append(tag.shortName)
                continue
            }
            let haystacks = [recipe.title] + recipe.ingredients.map(\.name)
            if tag.matchKeywords.contains(where: { kw in haystacks.contains(where: { $0.localizedCaseInsensitiveContains(kw) }) }) {
                hits.append(tag.shortName)
            }
        }

        // 2. 检查家长自定义记录的过敏食物（标题 + 所有主辅料名称模糊匹配 + 常见同义词）
        for custom in profile.customAllergens {
            let keyword = custom.foodName.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !keyword.isEmpty else { continue }
            let expandedTerms = expandSynonyms(for: keyword)
            let haystacks = [recipe.title] + recipe.ingredients.map(\.name)
            let isMatched = expandedTerms.contains { term in
                haystacks.contains { text in
                    text.localizedCaseInsensitiveContains(term)
                }
            }
            if isMatched {
                hits.append(keyword)
            }
        }

        // 去重保持顺序
        var seen = Set<String>()
        return hits.filter { seen.insert($0).inserted }
    }

    private func expandSynonyms(for keyword: String) -> [String] {
        var list = [keyword]
        if keyword.contains("鸡蛋") || keyword == "蛋" {
            list.append(contentsOf: ["蛋黄", "蛋清", "鸡蛋", "全蛋"])
        }
        if keyword.contains("西红柿") || keyword.contains("番茄") {
            list.append(contentsOf: ["番茄", "西红柿"])
        }
        if keyword.contains("虾") {
            list.append(contentsOf: ["虾仁", "鲜虾", "虾皮"])
        }
        if keyword.contains("牛奶") || keyword.contains("奶") {
            list.append(contentsOf: ["牛奶", "奶酪", "黄油", "酸奶"])
        }
        if keyword.contains("面") || keyword.contains("小麦") {
            list.append(contentsOf: ["面粉", "面条", "馄饨皮", "蝴蝶面"])
        }
        if keyword.contains("猪") {
            list.append(contentsOf: ["猪肉", "猪里脊", "猪肝", "猪血"])
        }
        if keyword.contains("鸡") && !keyword.contains("鸡蛋") {
            list.append(contentsOf: ["鸡胸肉", "鸡腿肉", "鸡肉", "鸡肝"])
        }
        return list
    }

    /// 统计当前因过敏源被自动拦截的辅食数量
    var filteredOutByAllergenCount: Int {
        allRecipes.filter { !matchedAllergens(for: $0).isEmpty }.count
    }

    /// 适合当前宝宝月龄且不含任何已记录过敏源的全部安全菜谱
    var ageAndAllergySafeRecipes: [Recipe] {
        let months = profile.currentMonths
        let strictMatches = allRecipes.filter { recipe in
            months >= recipe.minMonth &&
            months <= recipe.maxMonth &&
            matchedAllergens(for: recipe).isEmpty
        }

        // 按与当前月龄贴合度排序 + 每日稳定种子洗牌，兼顾精准度与每日新鲜感
        let daySeed = Self.dailySeed()
        return strictMatches.sorted { a, b in
            let scoreA = suitabilityScore(for: a, months: months, seed: daySeed)
            let scoreB = suitabilityScore(for: b, months: months, seed: daySeed)
            return scoreA > scoreB
        }
    }

    private static func dailySeed() -> Int {
        let comps = Calendar.current.dateComponents([.year, .month, .day], from: Date())
        return (comps.year ?? 2026) * 10000 + (comps.month ?? 1) * 100 + (comps.day ?? 1)
    }

    private func suitabilityScore(for recipe: Recipe, months: Int, seed: Int) -> Int {
        // 越刚进入该月龄阶段的新解锁食谱权重越高，辅以每日轻度轮换
        let recencyBonus = max(0, 20 - abs(months - recipe.minMonth) * 3)
        var hasher = Hasher()
        hasher.combine(recipe.id)
        hasher.combine(seed)
        let dailyJitter = abs(hasher.finalize()) % 15
        return recencyBonus + dailyJitter
    }

    /// 当前待推荐的卡片队列（过滤掉今日已划掉和已加入今日菜单的卡片）
    var deckRecipes: [Recipe] {
        let excluded = Set(passedRecipeIdsToday).union(todayPickedIds)
        return ageAndAllergySafeRecipes.filter { recipe in
            guard !excluded.contains(recipe.id) else { return false }
            if selectedCategory == .all { return true }
            return recipe.category == selectedCategory
        }
    }

    var todayPickedRecipes: [Recipe] {
        todayPickedIds.compactMap { id in allRecipes.first(where: { $0.id == id }) }
    }

    var favoriteRecipes: [Recipe] {
        allRecipes.filter { favoriteIds.contains($0.id) && matchedAllergens(for: $0).isEmpty }
    }

    var canUndoSwipe: Bool {
        !swipeHistory.isEmpty
    }

    // MARK: - 卡片交互动作
    func passRecipe(_ recipe: Recipe) {
        if !passedRecipeIdsToday.contains(recipe.id) {
            passedRecipeIdsToday.append(recipe.id)
        }
        swipeHistory.append(SwipeActionRecord(recipeId: recipe.id, wasLiked: false))
        saveTodayState()
    }

    func pickRecipeForToday(_ recipe: Recipe) {
        if !todayPickedIds.contains(recipe.id) {
            todayPickedIds.append(recipe.id)
        }
        passedRecipeIdsToday.removeAll { $0 == recipe.id }
        swipeHistory.append(SwipeActionRecord(recipeId: recipe.id, wasLiked: true))
        saveTodayState()
    }

    func removeFromTodayMenu(_ recipe: Recipe) {
        todayPickedIds.removeAll { $0 == recipe.id }
        saveTodayState()
    }

    func undoLastSwipe() {
        guard let last = swipeHistory.popLast() else { return }
        if last.wasLiked {
            todayPickedIds.removeAll { $0 == last.recipeId }
        } else {
            passedRecipeIdsToday.removeAll { $0 == last.recipeId }
        }
        saveTodayState()
    }

    func resetPassedCardsForCurrentView() {
        if selectedCategory == .all {
            passedRecipeIdsToday.removeAll()
        } else {
            let categoryIds = Set(allRecipes.filter { $0.category == selectedCategory }.map(\.id))
            passedRecipeIdsToday.removeAll { categoryIds.contains($0) }
        }
        swipeHistory.removeAll()
        saveTodayState()
    }

    func toggleFavorite(_ recipe: Recipe) {
        if favoriteIds.contains(recipe.id) {
            favoriteIds.remove(recipe.id)
        } else {
            favoriteIds.insert(recipe.id)
        }
        saveFavorites()
    }

    func isFavorite(_ recipe: Recipe) -> Bool {
        favoriteIds.contains(recipe.id)
    }

    func isPickedToday(_ recipe: Recipe) -> Bool {
        todayPickedIds.contains(recipe.id)
    }

    // MARK: - 过敏源增删管理
    func togglePresetAllergen(_ tag: AllergenTag) {
        if profile.presetAllergens.contains(tag) {
            profile.presetAllergens.remove(tag)
        } else {
            profile.presetAllergens.insert(tag)
        }
        // 自动移除今日已选中但现在包含过敏源的食谱，确保安全
        sanitizeTodayPicksAgainstAllergens()
    }

    func addCustomAllergen(name: String, symptoms: [ReactionSymptom], note: String) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        if let idx = profile.customAllergens.firstIndex(where: { $0.foodName == trimmed }) {
            profile.customAllergens[idx].symptoms = symptoms
            profile.customAllergens[idx].note = note
            profile.customAllergens[idx].recordedDate = Date()
        } else {
            let record = CustomAllergenRecord(
                foodName: trimmed,
                symptoms: symptoms,
                note: note.trimmingCharacters(in: .whitespacesAndNewlines)
            )
            profile.customAllergens.insert(record, at: 0)
        }
        sanitizeTodayPicksAgainstAllergens()
    }

    func removeCustomAllergen(_ record: CustomAllergenRecord) {
        profile.customAllergens.removeAll { $0.id == record.id }
    }

    private func sanitizeTodayPicksAgainstAllergens() {
        todayPickedIds.removeAll { id in
            guard let recipe = allRecipes.first(where: { $0.id == id }) else { return false }
            return !matchedAllergens(for: recipe).isEmpty
        }
        saveTodayState()
    }
}
