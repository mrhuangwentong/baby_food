import SwiftUI
import AVKit

struct RecipeDetailView: View {
    @EnvironmentObject private var store: AppStore
    @Environment(\.dismiss) private var dismiss

    let recipe: Recipe
    let onDislikeAndNext: (() -> Void)?
    let onPickForToday: (() -> Void)?

    @State private var checkedIngredients: Set<String> = []
    @State private var completedSteps: Set<Int> = []
    @State private var player: AVPlayer?
    @State private var activeWebItem: SafariWebItem?

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                AppTheme.background.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 20) {
                        heroImageHeader

                        VStack(alignment: .leading, spacing: 20) {
                            titleAndBadgesSection

                            allergenSafetyNoticeCard

                            // 如果该菜谱包含视频教程则展示原生播放器与国内平台跟做入口；若无视频则以高清图文分步呈现
                            if let video = recipe.videoTutorial {
                                videoTutorialSection(video)
                            }

                            ingredientsCardSection

                            toolsNeededSection

                            detailedStepsSection

                            feedingAndStorageTipsSection
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 108)
                    }
                }
                .ignoresSafeArea(edges: .top)

                bottomStickyBar
            }
            .toolbar(.hidden, for: .navigationBar)
            .onAppear {
                setupLocalPlayerIfAvailable()
            }
            .onDisappear {
                player?.pause()
            }
            .sheet(item: $activeWebItem) { item in
                SafariWebSheet(url: item.url)
                    .ignoresSafeArea()
            }
        }
    }

    // MARK: - 顶部大图与悬浮返回收藏栏
    private var heroImageHeader: some View {
        ZStack(alignment: .top) {
            Image(recipe.imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 310)
                .frame(maxWidth: .infinity)
                .clipped()

            LinearGradient(
                colors: [Color.black.opacity(0.38), Color.clear],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 105)

            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(width: 38, height: 38)
                        .background(.ultraThinMaterial, in: Circle())
                        .environment(\.colorScheme, .dark)
                }

                Spacer()

                Button {
                    AppTheme.lightImpact()
                    store.toggleFavorite(recipe)
                } label: {
                    HStack(spacing: 5) {
                        Image(systemName: store.isFavorite(recipe) ? "bookmark.fill" : "bookmark")
                            .font(.system(size: 14, weight: .bold))
                        Text(store.isFavorite(recipe) ? "已收藏" : "收藏菜谱")
                            .font(.system(size: 13, weight: .semibold))
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 13)
                    .padding(.vertical, 9)
                    .background(.ultraThinMaterial, in: Capsule())
                    .environment(\.colorScheme, .dark)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 52)
        }
    }

    // MARK: - 标题、月龄与核心营养区
    private var titleAndBadgesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Text("适合 \(recipe.idealMonthBadge)")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 11)
                    .padding(.vertical, 5)
                    .background(AppTheme.primaryCoral, in: Capsule())

                Text(recipe.category.rawValue)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(AppTheme.primaryCoral)
                    .padding(.horizontal, 11)
                    .padding(.vertical, 5)
                    .background(AppTheme.softPeach, in: Capsule())

                Spacer()
            }

            Text(recipe.title)
                .font(.system(size: 26, weight: .bold, design: .rounded))
                .foregroundStyle(AppTheme.inkPrimary)

            Text(recipe.subtitle)
                .font(.system(size: 15))
                .foregroundStyle(AppTheme.inkSecondary)

            // 三栏关键指标卡
            HStack(spacing: 10) {
                metricBox(icon: "clock.fill", label: "制作耗时", value: "约 \(recipe.prepMinutes) 分钟")
                metricBox(icon: "mouth.fill", label: "性状质地", value: shortLabel(recipe.textureDescription))
                metricBox(icon: "sun.max.fill", label: "推荐餐次", value: shortLabel(recipe.mealTimeSuggestion))
            }
            .padding(.top, 4)

            FlowLayout(spacing: 8, lineSpacing: 8) {
                ForEach(recipe.nutritionHighlights, id: \.self) { tag in
                    HStack(spacing: 4) {
                        Image(systemName: "sparkles")
                            .font(.system(size: 11))
                        Text(tag)
                            .font(.system(size: 12, weight: .semibold))
                    }
                    .foregroundStyle(AppTheme.safeGreen)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(AppTheme.safeGreenBg, in: Capsule())
                }
            }
        }
    }

    private func metricBox(icon: String, label: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 11))
                    .foregroundStyle(AppTheme.primaryCoral)
                Text(label)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(AppTheme.inkSecondary)
            }
            Text(value)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(AppTheme.inkPrimary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .padding(11)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppTheme.cardSurface, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).stroke(AppTheme.hairline, lineWidth: 1))
    }

    // MARK: - 过敏源核查提示
    private var allergenSafetyNoticeCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 7) {
                Image(systemName: "checkmark.shield.fill")
                    .foregroundStyle(AppTheme.safeGreen)
                Text("已核对宝宝过敏记录 · 不含已标记致敏物")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(AppTheme.safeGreen)
            }

            if !recipe.allergenTags.isEmpty {
                let names = recipe.allergenTags.map(\.displayName).joined(separator: "、")
                Text("排敏提示：本道辅食含有「\(names)」。若宝宝是第一次尝试该食材，建议上午少量喂食并连续观察 3 天。")
                    .font(.system(size: 12.5))
                    .foregroundStyle(AppTheme.inkSecondary)
            } else {
                Text("低敏友好：本道辅食不含蛋、奶、小麦、鱼虾坚果等常见高敏食材，适合安心制作。")
                    .font(.system(size: 12.5))
                    .foregroundStyle(AppTheme.inkSecondary)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppTheme.safeGreenBg.opacity(0.75), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    // MARK: - 视频教程板块（仅当该菜谱提供视频时渲染）
    private func videoTutorialSection(_ video: VideoTutorialInfo) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label("视频跟做教程", systemImage: "play.rectangle.fill")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundStyle(AppTheme.inkPrimary)
                Spacer()
                Text(video.durationText)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(AppTheme.primaryCoral)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(AppTheme.softPeach, in: Capsule())
            }

            if let activePlayer = player {
                VideoPlayer(player: activePlayer)
                    .frame(height: 215)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .stroke(AppTheme.hairline, lineWidth: 1)
                    )

                HStack {
                    Text(video.summaryTitle)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(AppTheme.inkSecondary)
                    Spacer()
                    Button {
                        activePlayer.seek(to: .zero)
                        activePlayer.play()
                    } label: {
                        Label("重播", systemImage: "arrow.counterclockwise")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(AppTheme.primaryCoral)
                    }
                }
            } else {
                StepByStepVideoPlayerView(recipe: recipe, videoInfo: video)

                Text(video.summaryTitle)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(AppTheme.inkSecondary)
            }

            // 国内宝妈常用实拍视频平台一键直达（内置浏览器无跳出）
            HStack(spacing: 10) {
                Button {
                    if let encoded = video.bilibiliSearchKeyword.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
                       let url = URL(string: "https://m.bilibili.com/search?keyword=\(encoded)") {
                        player?.pause()
                        activeWebItem = SafariWebItem(url: url)
                    }
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "play.tv.fill")
                            .font(.system(size: 13))
                        Text("哔哩哔哩看真人实拍")
                            .font(.system(size: 13, weight: .semibold))
                    }
                    .foregroundStyle(AppTheme.primaryCoral)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(AppTheme.softPeach.opacity(0.75), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                }

                Button {
                    if let encoded = video.xiachufangSearchKeyword.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
                       let url = URL(string: "https://m.xiachufang.com/search/?keyword=\(encoded)") {
                        player?.pause()
                        activeWebItem = SafariWebItem(url: url)
                    }
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "book.pages.fill")
                            .font(.system(size: 13))
                        Text("下厨房同款实拍")
                            .font(.system(size: 13, weight: .semibold))
                    }
                    .foregroundStyle(AppTheme.warmAmber)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(AppTheme.warmAmberBg, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
            }
        }
        .padding(16)
        .background(AppTheme.cardSurface, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(AppTheme.hairline, lineWidth: 1))
    }

    // MARK: - 精确克数食材清单（点按可打钩备菜）
    private var ingredientsCardSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Label("食材准备与精确克数", systemImage: "scalemass.fill")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundStyle(AppTheme.inkPrimary)
                Spacer()
                Text("轻触可打钩备菜")
                    .font(.system(size: 12))
                    .foregroundStyle(AppTheme.inkSecondary)
            }

            VStack(spacing: 0) {
                ForEach(Array(recipe.ingredients.enumerated()), id: \.element.id) { index, item in
                    let isChecked = checkedIngredients.contains(item.id)
                    Button {
                        AppTheme.lightImpact()
                        if isChecked {
                            checkedIngredients.remove(item.id)
                        } else {
                            checkedIngredients.insert(item.id)
                        }
                    } label: {
                        HStack(alignment: .top, spacing: 10) {
                            Image(systemName: isChecked ? "checkmark.circle.fill" : "circle")
                                .font(.system(size: 18))
                                .foregroundStyle(isChecked ? AppTheme.safeGreen : AppTheme.inkSecondary.opacity(0.45))
                                .padding(.top, 2)

                            VStack(alignment: .leading, spacing: 3) {
                                HStack {
                                    Text(item.name)
                                        .font(.system(size: 15, weight: item.isMain ? .bold : .medium))
                                        .foregroundStyle(isChecked ? AppTheme.inkSecondary : AppTheme.inkPrimary)
                                        .strikethrough(isChecked)

                                    if item.isMain {
                                        Text("主料")
                                            .font(.system(size: 10, weight: .bold))
                                            .foregroundStyle(AppTheme.primaryCoral)
                                            .padding(.horizontal, 6)
                                            .padding(.vertical, 2)
                                            .background(AppTheme.softPeach, in: Capsule())
                                    }

                                    Spacer()

                                    Text(item.amount)
                                        .font(.system(size: 14, weight: .bold, design: .rounded))
                                        .foregroundStyle(AppTheme.primaryCoral)
                                }

                                if let note = item.prepNote {
                                    Text(note)
                                        .font(.system(size: 12.5))
                                        .foregroundStyle(AppTheme.inkSecondary)
                                        .multilineTextAlignment(.leading)
                                }
                            }
                        }
                        .padding(.vertical, 11)
                    }
                    .buttonStyle(.plain)

                    if index < recipe.ingredients.count - 1 {
                        Divider().overlay(AppTheme.hairline)
                    }
                }
            }
        }
        .padding(16)
        .background(AppTheme.cardSurface, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(AppTheme.hairline, lineWidth: 1))
    }

    // MARK: - 所需辅食工具
    private var toolsNeededSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label("所需厨具", systemImage: "frying.pan.fill")
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundStyle(AppTheme.inkPrimary)

            FlowLayout(spacing: 8, lineSpacing: 8) {
                ForEach(recipe.toolsNeeded, id: \.self) { tool in
                    Text(tool)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(AppTheme.inkSecondary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(AppTheme.secondarySurface, in: Capsule())
                }
            }
        }
    }

    // MARK: - 保姆级分步做法说明
    private var detailedStepsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Label("详细制作步骤", systemImage: "list.number")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundStyle(AppTheme.inkPrimary)
                Spacer()
                Text("共 \(recipe.steps.count) 步")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(AppTheme.inkSecondary)
            }

            ForEach(recipe.steps) { step in
                let done = completedSteps.contains(step.stepNumber)
                VStack(alignment: .leading, spacing: 11) {
                    HStack {
                        HStack(spacing: 8) {
                            Text("\(step.stepNumber)")
                                .font(.system(size: 14, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)
                                .frame(width: 26, height: 26)
                                .background(done ? AppTheme.safeGreen : AppTheme.primaryCoral, in: Circle())

                            Text(step.title)
                                .font(.system(size: 16, weight: .bold))
                                .foregroundStyle(AppTheme.inkPrimary)
                        }

                        Spacer()

                        if let mins = step.durationMinutes {
                            HStack(spacing: 3) {
                                Image(systemName: "timer")
                                Text("约\(mins)分钟")
                            }
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(AppTheme.inkSecondary)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(AppTheme.secondarySurface, in: Capsule())
                        }
                    }

                    Text(step.detail)
                        .font(.system(size: 15))
                        .lineSpacing(4)
                        .foregroundStyle(AppTheme.inkPrimary.opacity(0.9))

                    if let tip = step.keyTip {
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "lightbulb.fill")
                                .font(.system(size: 13))
                                .foregroundStyle(AppTheme.warmAmber)
                                .padding(.top, 2)
                            Text(tip)
                                .font(.system(size: 13, weight: .medium))
                                .foregroundStyle(AppTheme.warmAmber)
                                .lineSpacing(2)
                        }
                        .padding(11)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(AppTheme.warmAmberBg, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                }
                .padding(16)
                .background(AppTheme.cardSurface, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(done ? AppTheme.safeGreen.opacity(0.6) : AppTheme.hairline, lineWidth: 1.2)
                )
                .onTapGesture {
                    AppTheme.lightImpact()
                    if done {
                        completedSteps.remove(step.stepNumber)
                    } else {
                        completedSteps.insert(step.stepNumber)
                    }
                }
            }
        }
    }

    // MARK: - 分月龄性状调整与科学喂养贴士
    private var feedingAndStorageTipsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 6) {
                Label("分月龄性状调整建议", systemImage: "chart.line.uptrend.xyaxis")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(AppTheme.inkPrimary)
                Text(recipe.ageAdaptationTip)
                    .font(.system(size: 14))
                    .lineSpacing(3)
                    .foregroundStyle(AppTheme.inkSecondary)
            }

            Divider().overlay(AppTheme.hairline)

            VStack(alignment: .leading, spacing: 6) {
                Label("保存方式与喂养安全", systemImage: "refrigerator.fill")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(AppTheme.inkPrimary)
                Text(recipe.storageAndSafetyTip)
                    .font(.system(size: 14))
                    .lineSpacing(3)
                    .foregroundStyle(AppTheme.inkSecondary)
            }

            if store.profile.currentMonths < 12 {
                HStack(spacing: 8) {
                    Image(systemName: "exclamationmark.circle.fill")
                        .foregroundStyle(AppTheme.primaryCoral)
                    Text("您的宝宝当前 \(store.profile.currentMonths) 个月（未满1周岁），制作时请全程不加盐、糖、酱油及味精。")
                        .font(.system(size: 12.5, weight: .semibold))
                        .foregroundStyle(AppTheme.primaryCoral)
                }
                .padding(11)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(AppTheme.softPeach.opacity(0.8), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
        }
        .padding(16)
        .background(AppTheme.cardSurface, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(AppTheme.hairline, lineWidth: 1))
    }

    // MARK: - 底部悬浮决策栏
    private var bottomStickyBar: some View {
        let alreadyPicked = store.isPickedToday(recipe)
        return HStack(spacing: 12) {
            if let dislikeAction = onDislikeAndNext, !alreadyPicked {
                Button {
                    AppTheme.lightImpact()
                    dislikeAction()
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .bold))
                        Text("换下一个")
                            .font(.system(size: 15, weight: .bold))
                            .lineLimit(1)
                    }
                    .foregroundStyle(AppTheme.inkPrimary)
                    .padding(.horizontal, 20)
                    .frame(height: 50)
                    .background(AppTheme.secondarySurface, in: Capsule())
                    .fixedSize(horizontal: true, vertical: false)
                }
            }

            Button {
                AppTheme.successFeedback()
                if alreadyPicked {
                    dismiss()
                } else if let pickAction = onPickForToday {
                    pickAction()
                } else {
                    store.pickRecipeForToday(recipe)
                    dismiss()
                }
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: alreadyPicked ? "checkmark.circle.fill" : "heart.fill")
                        .font(.system(size: 15, weight: .bold))
                    Text(alreadyPicked ? "已在今日菜单（返回）" : "今天吃这个")
                        .font(.system(size: 16, weight: .bold))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(alreadyPicked ? AppTheme.safeGreen : AppTheme.primaryCoral, in: Capsule())
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 18)
        .background(
            AppTheme.cardSurface
                .shadow(color: .black.opacity(0.08), radius: 12, y: -4)
                .ignoresSafeArea(edges: .bottom)
        )
    }

    private func setupLocalPlayerIfAvailable() {
        guard let video = recipe.videoTutorial, player == nil else { return }
        let candidateURL =
            Bundle.main.url(forResource: video.localVideoFileName, withExtension: "mp4") ??
            Bundle.main.url(forResource: video.localVideoFileName, withExtension: "mp4", subdirectory: "Videos") ??
            Bundle.main.url(forResource: video.localVideoFileName, withExtension: "mp4", subdirectory: "Resources/Videos")

        if let url = candidateURL {
            let avPlayer = AVPlayer(url: url)
            avPlayer.isMuted = true
            self.player = avPlayer
        }
    }

    private func shortLabel(_ raw: String) -> String {
        if let idx = raw.firstIndex(of: "（") {
            return String(raw[..<idx])
        }
        return raw
    }
}
