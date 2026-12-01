import Foundation
import SwiftUI

// MARK: - 中国婴幼儿常见过敏原（参考 GB 7718 及儿保门诊排敏共识）
enum AllergenTag: String, CaseIterable, Codable, Identifiable, Hashable {
    case eggWhite = "egg_white"
    case eggYolk = "egg_yolk"
    case dairy = "dairy"
    case wheat = "wheat"
    case fish = "fish"
    case shellfish = "shellfish"
    case soy = "soy"
    case peanut = "peanut"
    case treeNut = "tree_nut"
    case beef = "beef"
    case yam = "yam"
    case mango = "mango"
    case sesame = "sesame"
    case tomato = "tomato"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .eggWhite: return "鸡蛋（蛋清）"
        case .eggYolk: return "鸡蛋（蛋黄）"
        case .dairy: return "牛奶 / 乳制品"
        case .wheat: return "小麦 / 面粉面条"
        case .fish: return "鱼类（鳕鱼/三文鱼）"
        case .shellfish: return "虾蟹贝类"
        case .soy: return "大豆 / 豆制品"
        case .peanut: return "花生"
        case .treeNut: return "坚果（核桃等）"
        case .beef: return "牛肉"
        case .yam: return "山药"
        case .mango: return "芒果 / 热带果"
        case .sesame: return "芝麻"
        case .tomato: return "番茄（西红柿）"
        }
    }

    var shortName: String {
        switch self {
        case .eggWhite: return "蛋清"
        case .eggYolk: return "蛋黄"
        case .dairy: return "牛奶乳品"
        case .wheat: return "小麦麸质"
        case .fish: return "鱼类"
        case .shellfish: return "虾蟹类"
        case .soy: return "大豆制品"
        case .peanut: return "花生"
        case .treeNut: return "坚果"
        case .beef: return "牛肉"
        case .yam: return "山药"
        case .mango: return "芒果"
        case .sesame: return "芝麻"
        case .tomato: return "番茄"
        }
    }

    var emoji: String {
        switch self {
        case .eggWhite: return "🥚"
        case .eggYolk: return "🍳"
        case .dairy: return "🥛"
        case .wheat: return "🌾"
        case .fish: return "🐟"
        case .shellfish: return "🦐"
        case .soy: return "🫘"
        case .peanut: return "🥜"
        case .treeNut: return "🌰"
        case .beef: return "🥩"
        case .yam: return "🍠"
        case .mango: return "🥭"
        case .sesame: return "✨"
        case .tomato: return "🍅"
        }
    }

    var pediatricHint: String {
        switch self {
        case .eggWhite: return "1岁内蛋清蛋白易致敏，常建议满1岁再试"
        case .eggYolk: return "7月龄起可从1/4颗熟蛋黄排敏观察"
        case .dairy: return "牛奶蛋白过敏宝宝需避开牛奶、奶酪与普通配方奶"
        case .wheat: return "包含普通面粉、宝宝面条、馄饨皮、蝴蝶面等"
        case .fish: return "包含三文鱼、银鳕鱼等深海及淡水鱼"
        case .shellfish: return "包含鲜虾仁、虾皮、螃蟹、贝类等"
        case .soy: return "包含嫩豆腐、豆浆、低钠酱油等大豆制品"
        case .peanut: return "高敏坚果，婴幼儿需严防过敏及整粒呛咳"
        case .treeNut: return "包含核桃碎、腰果、巴旦木等树坚果"
        case .beef: return "小月龄常见慢性不耐受或红肉蛋白敏感食材"
        case .yam: return "黏液含皂角素易致口周发红，部分宝宝食入敏感"
        case .mango: return "含漆树酸等致敏物，易引起口周皮疹"
        case .sesame: return "包含芝麻酱、黑白芝麻碎等"
        case .tomato: return "酸性及组胺较高，部分小月龄宝宝口周易泛红"
        }
    }

    var matchKeywords: [String] {
        switch self {
        case .eggWhite: return ["蛋清", "全蛋", "鸡蛋 1个", "鸡蛋液"]
        case .eggYolk: return ["蛋黄", "全蛋", "鸡蛋"]
        case .dairy: return ["牛奶", "奶酪", "黄油", "酸奶"]
        case .wheat: return ["面粉", "面条", "碎碎面", "馄饨皮", "蝴蝶面", "小麦"]
        case .fish: return ["三文鱼", "鳕鱼", "鱼肉", "鲈鱼", "龙利鱼"]
        case .shellfish: return ["虾仁", "鲜虾", "虾皮", "大虾", "蟹", "扇贝", "蛤蜊"]
        case .soy: return ["豆腐", "大豆", "豆浆", "酱油", "腐竹"]
        case .peanut: return ["花生"]
        case .treeNut: return ["核桃仁", "核桃碎", "腰果", "杏仁", "巴旦木"]
        case .beef: return ["牛肉", "牛里脊", "牛腩"]
        case .yam: return ["山药"]
        case .mango: return ["芒果", "菠萝", "猕猴桃"]
        case .sesame: return ["芝麻"]
        case .tomato: return ["番茄", "西红柿"]
        }
    }
}

// MARK: - 过敏症状记录类型
enum ReactionSymptom: String, CaseIterable, Codable, Identifiable, Hashable {
    case perioralRedness = "口周发红"
    case eczema = "湿疹/红疹"
    case hives = "荨麻疹风团"
    case diarrhea = "腹泻/便稀"
    case vomiting = "呕吐反胃"
    case fussiness = "哭闹拒食"

    var id: String { rawValue }
}

// MARK: - 自定义过敏食物记录
struct CustomAllergenRecord: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var foodName: String
    var symptoms: [ReactionSymptom]
    var note: String
    var recordedDate: Date = Date()
}

// MARK: - 中国营养学会分月龄喂养阶段说明
struct FeedingStageInfo {
    let stageTitle: String
    let textureGuide: String
    let mealFrequency: String
    let saltRule: String
}

// MARK: - 宝宝档案
struct BabyProfile: Codable, Equatable {
    var babyNickname: String = "小团子"
    var useBirthDate: Bool = false
    var birthDate: Date = Calendar.current.date(byAdding: .month, value: -8, to: Date()) ?? Date()
    var manualMonths: Int = 8
    var presetAllergens: Set<AllergenTag> = []
    var customAllergens: [CustomAllergenRecord] = []
    var hasCompletedInitialSetup: Bool = false

    var currentMonths: Int {
        if useBirthDate {
            let comps = Calendar.current.dateComponents([.month, .day], from: birthDate, to: Date())
            let rawMonths = max(6, min(36, comps.month ?? 6))
            return rawMonths
        } else {
            return max(6, min(36, manualMonths))
        }
    }

    var totalAllergenCount: Int {
        presetAllergens.count + customAllergens.count
    }

    var feedingStage: FeedingStageInfo {
        let m = currentMonths
        switch m {
        case ..<7:
            return FeedingStageInfo(
                stageTitle: "6月龄 · 泥糊初尝期",
                textureGuide: "细腻顺滑泥糊状（勺舀不即滴落）",
                mealFrequency: "每日 1-2 次辅食 · 奶量 600-800ml",
                saltRule: "严禁加盐、糖及任何调味品，优先补充高铁米粉与红肉泥"
            )
        case 7...8:
            return FeedingStageInfo(
                stageTitle: "\(m)月龄 · 末状乳嚼期",
                textureGuide: "舌头可碾碎的细茸状、软烂碎末状",
                mealFrequency: "每日 2 次辅食 · 奶量 600-800ml",
                saltRule: "1岁内不加盐糖，每次引入1种新食材连续观察3天排敏"
            )
        case 9...10:
            return FeedingStageInfo(
                stageTitle: "\(m)月龄 · 碎末与手指食物期",
                textureGuide: "牙床可咀嚼的小颗粒、软糯条块手指食物",
                mealFrequency: "每日 2-3 次辅食 + 1次点心 · 奶量约 600ml",
                saltRule: "1岁内不加盐糖，鼓励手抓自主进食锻炼手眼协调"
            )
        case 11...12:
            return FeedingStageInfo(
                stageTitle: "\(m)月龄 · 小块膳食过渡期",
                textureGuide: "0.5-1cm 软烂小丁、小馄饨、软饭、小软饼",
                mealFrequency: "一日三餐辅食 + 点心 · 奶量 500-600ml",
                saltRule: "满1岁前坚持零盐零糖，利用番茄、虾皮、海苔天然提鲜"
            )
        case 13...18:
            return FeedingStageInfo(
                stageTitle: "\(m)月龄 · 幼儿自主进食期",
                textureGuide: "软烂家常小块、饭团、小丸子、焖面焖饭",
                mealFrequency: "一日三餐正餐 + 1-2次健康加餐 · 奶量 400-500ml",
                saltRule: "清淡少油，尽量保持原味或仅极微量低钠调味"
            )
        default:
            return FeedingStageInfo(
                stageTitle: "\(m)月龄 · 丰富幼儿均衡餐",
                textureGuide: "多样化软熟块状食物，锻炼独立使用勺叉",
                mealFrequency: "规律三餐两点 · 每日奶制品 350-500ml",
                saltRule: "低盐低油无重口调料，食材种类每日力求达 12 种以上"
            )
        }
    }
}

// MARK: - 辅食分类
enum MealCategory: String, CaseIterable, Identifiable, Codable, Hashable {
    case all = "全部推荐"
    case puree = "泥糊果蔬"
    case staple = "粥饭面条"
    case fingerFood = "手指蒸糕"
    case ironProtein = "补铁肉蛋"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .all: return "sparkles"
        case .puree: return "spoon"
        case .staple: return "bowl.fill"
        case .fingerFood: return "hand.point.up.left.fill"
        case .ironProtein: return "heart.circle.fill"
        }
    }
}

// MARK: - 食材与步骤模型
struct IngredientItem: Identifiable, Hashable, Codable {
    var id: String { "\(name)-\(amount)" }
    let name: String
    let amount: String
    let prepNote: String?
    let isMain: Bool
}

struct CookingStep: Identifiable, Hashable, Codable {
    var id: Int { stepNumber }
    let stepNumber: Int
    let title: String
    let detail: String
    let durationMinutes: Int?
    let keyTip: String?
}

struct VideoTutorialInfo: Hashable, Codable {
    let localVideoFileName: String
    let durationText: String
    let summaryTitle: String
    let bilibiliSearchKeyword: String
    let xiachufangSearchKeyword: String
}

// MARK: - 核心辅食菜谱模型
struct Recipe: Identifiable, Hashable, Codable {
    let id: String
    let title: String
    let subtitle: String
    let imageName: String
    let minMonth: Int
    let maxMonth: Int
    let category: MealCategory
    let mealTimeSuggestion: String
    let prepMinutes: Int
    let textureDescription: String
    let nutritionHighlights: [String]
    let allergenTags: [AllergenTag]
    let ingredients: [IngredientItem]
    let toolsNeeded: [String]
    let steps: [CookingStep]
    let ageAdaptationTip: String
    let storageAndSafetyTip: String
    let videoTutorial: VideoTutorialInfo?

    var idealMonthBadge: String {
        if maxMonth >= 36 {
            return "\(minMonth)月龄+"
        }
        return "\(minMonth)-\(maxMonth)月龄"
    }

    var hasVideo: Bool {
        videoTutorial != nil
    }
}
