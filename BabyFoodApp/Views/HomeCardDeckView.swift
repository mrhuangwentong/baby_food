import SwiftUI

struct HomeCardDeckView: View {
    @EnvironmentObject private var store: AppStore

    @State private var activeRecipeDetail: Recipe?
    @State private var showingSettings = false
    @State private var showingTodayMenu = false
    @State private var toastMessage: String?

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()

            VStack(spacing: 12) {
                topNavigationHeader
                    .padding(.horizontal, 20)
                    .padding(.top, 6)

                categoryFilterStrip

                // 中央推荐大卡片舞台
                ZStack {
                    let cards = store.deckRecipes
                    if cards.isEmpty {
                        emptyDeckCard
                            .padding(.horizontal, 20)
                    } else {
                        let visibleSlice = Array(cards.prefix(3))
                        ForEach(Array(visibleSlice.enumerated().reversed()), id: \.element.id) { index, recipe in
                            let isTop = (index == 0)
                            RecipeSwipeCardView(
                                recipe: recipe,
                                isTopCard: isTop,
                                onSwipeLeft: {
                                    withAnimation(.spring(response: 0.36, dampingFraction: 0.82)) {
                                        store.passRecipe(recipe)
                                    }
                                },
                                onSwipeRight: {
                                    withAnimation(.spring(response: 0.36, dampingFraction: 0.82)) {
                                        store.pickRecipeForToday(recipe)
                                    }
                                    showToast("已加入今日辅食菜单：\(recipe.title)")
                                },
                                onTapCard: {
                                    activeRecipeDetail = recipe
                                }
                            )
                            .scaleEffect(1.0 - CGFloat(index) * 0.042)
                            .offset(y: CGFloat(index) * 11)
                            .allowsHitTesting(isTop)
                            .padding(.horizontal, 20)
                            .padding(.bottom, 8)
                        }
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                bottomActionControls
                    .padding(.horizontal, 24)
                    .padding(.bottom, 12)
            }

            // 轻提示 Toast
            if let message = toastMessage {
                VStack {
                    Spacer()
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(AppTheme.safeGreen)
                        Text(message)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(.white)
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 11)
                    .background(AppTheme.inkPrimary.opacity(0.92), in: Capsule())
                    .shadow(color: .black.opacity(0.15), radius: 10, y: 4)
                    .padding(.bottom, 96)
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .allowsHitTesting(false)
            }
        }
        .onAppear {
            let args = ProcessInfo.processInfo.arguments
            if args.contains("-PreviewMode") {
                store.profile.hasCompletedInitialSetup = true
                store.profile.manualMonths = 8
                store.profile.presetAllergens = [.eggWhite, .peanut]
                if store.profile.customAllergens.isEmpty {
                    store.addCustomAllergen(name: "芒果", symptoms: [.perioralRedness], note: "初次尝试嘴角微红")
                }
                if args.contains("-OpenDetail") {
                    activeRecipeDetail = store.allRecipes.first(where: { $0.id == "r06" }) ?? store.deckRecipes.first
                } else if args.contains("-OpenSettings") {
                    showingSettings = true
                }
            } else if !store.profile.hasCompletedInitialSetup {
                showingSettings = true
            }
        }
        .sheet(item: $activeRecipeDetail) { recipe in
            RecipeDetailView(
                recipe: recipe,
                onDislikeAndNext: {
                    activeRecipeDetail = nil
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                        withAnimation(.spring(response: 0.36, dampingFraction: 0.82)) {
                            store.passRecipe(recipe)
                        }
                    }
                },
                onPickForToday: {
                    store.pickRecipeForToday(recipe)
                    activeRecipeDetail = nil
                    showToast("已加入今日辅食菜单：\(recipe.title)")
                }
            )
        }
        .sheet(isPresented: $showingSettings) {
            SettingsSheetView()
        }
        .sheet(isPresented: $showingTodayMenu) {
            TodayMenuSheetView { chosenRecipe in
                showingTodayMenu = false
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    activeRecipeDetail = chosenRecipe
                }
            }
        }
    }

    // MARK: - 顶部宝宝月龄与过敏源状态栏
    private var topNavigationHeader: some View {
        HStack(spacing: 10) {
            Button {
                AppTheme.lightImpact()
                showingSettings = true
            } label: {
                VStack(alignment: .leading, spacing: 3) {
                    HStack(spacing: 6) {
                        Text("今日辅食推荐")
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundStyle(AppTheme.inkPrimary)
                        Image(systemName: "slider.horizontal.3")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundStyle(AppTheme.primaryCoral)
                    }

                    HStack(spacing: 6) {
                        Text("\(store.profile.currentMonths)个月宝宝")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(AppTheme.primaryCoral)
                        Text("·")
                            .foregroundStyle(AppTheme.inkSecondary)
                        if store.profile.totalAllergenCount > 0 {
                            Text("已避开 \(store.profile.totalAllergenCount) 种过敏食物")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundStyle(AppTheme.safeGreen)
                        } else {
                            Text("点此设置月龄与过敏源")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundStyle(AppTheme.inkSecondary)
                        }
                    }
                }
            }
            .buttonStyle(.plain)

            Spacer()

            // 今日已选菜单入口
            Button {
                AppTheme.lightImpact()
                showingTodayMenu = true
            } label: {
                HStack(spacing: 5) {
                    Image(systemName: "fork.knife")
                        .font(.system(size: 13, weight: .bold))
                    Text("今日已选")
                        .font(.system(size: 13, weight: .semibold))
                    if !store.todayPickedRecipes.isEmpty {
                        Text("\(store.todayPickedRecipes.count)")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(AppTheme.primaryCoral, in: Capsule())
                    }
                }
                .foregroundStyle(AppTheme.inkPrimary)
                .padding(.horizontal, 12)
                .padding(.vertical, 9)
                .background(AppTheme.cardSurface, in: Capsule())
                .overlay(Capsule().stroke(AppTheme.hairline, lineWidth: 1))
            }

            // 设置按钮
            Button {
                AppTheme.lightImpact()
                showingSettings = true
            } label: {
                Image(systemName: "gearshape.fill")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(AppTheme.inkPrimary)
                    .frame(width: 38, height: 38)
                    .background(AppTheme.cardSurface, in: Circle())
                    .overlay(Circle().stroke(AppTheme.hairline, lineWidth: 1))
            }
            .accessibilityLabel("宝宝月龄与过敏设置")
        }
    }

    // MARK: - 分类筛选条
    private var categoryFilterStrip: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(MealCategory.allCases) { category in
                    let selected = store.selectedCategory == category
                    Button {
                        AppTheme.lightImpact()
                        withAnimation(.easeInOut(duration: 0.2)) {
                            store.selectedCategory = category
                        }
                    } label: {
                        HStack(spacing: 5) {
                            Image(systemName: category.icon)
                                .font(.system(size: 12, weight: .semibold))
                            Text(category.rawValue)
                                .font(.system(size: 13, weight: selected ? .bold : .medium))
                        }
                        .foregroundStyle(selected ? .white : AppTheme.inkSecondary)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(selected ? AppTheme.primaryCoral : AppTheme.cardSurface, in: Capsule())
                        .overlay(
                            Capsule()
                                .stroke(selected ? Color.clear : AppTheme.hairline, lineWidth: 1)
                        )
                    }
                }
            }
            .padding(.horizontal, 20)
        }
    }

    // MARK: - 卡片划完时的温馨提示与一键重新洗牌
    private var emptyDeckCard: some View {
        VStack(spacing: 18) {
            Image("empty_bowl")
                .resizable()
                .scaledToFit()
                .frame(width: 150, height: 150)
                .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))

            Text(store.ageAndAllergySafeRecipes.isEmpty ? "当前筛选下暂无匹配菜谱" : "本轮适合宝宝的辅食已逛完啦")
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundStyle(AppTheme.inkPrimary)

            Text(
                store.ageAndAllergySafeRecipes.isEmpty
                ? "您设置了较多过敏限制，可在设置中调整宝宝月龄或检查过敏食材记录。"
                : "您可以重新洗牌再挑一轮，或打开「今日已选」直接跟着详细步骤开始做辅食！"
            )
            .font(.system(size: 14))
            .foregroundStyle(AppTheme.inkSecondary)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 18)

            HStack(spacing: 12) {
                if !store.ageAndAllergySafeRecipes.isEmpty {
                    Button {
                        AppTheme.mediumImpact()
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                            store.resetPassedCardsForCurrentView()
                        }
                    } label: {
                        Label("重新推荐一轮", systemImage: "arrow.clockwise")
                            .font(.system(size: 15, weight: .bold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 13)
                            .background(AppTheme.primaryCoral, in: Capsule())
                    }
                }

                if !store.todayPickedRecipes.isEmpty {
                    Button {
                        showingTodayMenu = true
                    } label: {
                        Label("看今日已选(\(store.todayPickedRecipes.count))", systemImage: "list.clipboard")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(AppTheme.inkPrimary)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 13)
                            .background(AppTheme.secondarySurface, in: Capsule())
                    }
                } else {
                    Button {
                        showingSettings = true
                    } label: {
                        Label("设置月龄与过敏", systemImage: "slider.horizontal.3")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(AppTheme.inkPrimary)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 13)
                            .background(AppTheme.secondarySurface, in: Capsule())
                    }
                }
            }
        }
        .padding(28)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppTheme.cardSurface, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(AppTheme.hairline, lineWidth: 1)
        )
    }

    // MARK: - 底部单手快捷操作栏（抱娃也能单手点按）
    private var bottomActionControls: some View {
        let topRecipe = store.deckRecipes.first
        return HStack(spacing: 16) {
            // 撤回上一张
            Button {
                AppTheme.lightImpact()
                withAnimation(.spring(response: 0.36, dampingFraction: 0.8)) {
                    store.undoLastSwipe()
                }
            } label: {
                Image(systemName: "arrow.uturn.backward")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(store.canUndoSwipe ? AppTheme.inkPrimary : AppTheme.inkSecondary.opacity(0.35))
                    .frame(width: 48, height: 48)
                    .background(AppTheme.cardSurface, in: Circle())
                    .overlay(Circle().stroke(AppTheme.hairline, lineWidth: 1))
            }
            .disabled(!store.canUndoSwipe)
            .accessibilityLabel("撤回上一张卡片")

            // 左划：不喜欢 / 换下一个
            Button {
                guard let recipe = topRecipe else { return }
                AppTheme.lightImpact()
                withAnimation(.spring(response: 0.36, dampingFraction: 0.82)) {
                    store.passRecipe(recipe)
                }
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "xmark")
                        .font(.system(size: 15, weight: .bold))
                    Text("换下一个")
                        .font(.system(size: 16, weight: .bold))
                }
                .foregroundStyle(AppTheme.inkPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(AppTheme.cardSurface, in: Capsule())
                .overlay(Capsule().stroke(AppTheme.hairline, lineWidth: 1.2))
                .shadow(color: .black.opacity(0.04), radius: 6, y: 3)
            }
            .disabled(topRecipe == nil)
            .opacity(topRecipe == nil ? 0.45 : 1)

            // 右划：今天吃这个
            Button {
                guard let recipe = topRecipe else { return }
                AppTheme.successFeedback()
                withAnimation(.spring(response: 0.36, dampingFraction: 0.82)) {
                    store.pickRecipeForToday(recipe)
                }
                showToast("已加入今日辅食菜单：\(recipe.title)")
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "heart.fill")
                        .font(.system(size: 15, weight: .bold))
                    Text("今天吃这个")
                        .font(.system(size: 16, weight: .bold))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(AppTheme.primaryCoral, in: Capsule())
                .shadow(color: AppTheme.primaryCoral.opacity(0.30), radius: 10, y: 4)
            }
            .disabled(topRecipe == nil)
            .opacity(topRecipe == nil ? 0.45 : 1)
        }
    }

    private func showToast(_ text: String) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
            toastMessage = text
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
            if toastMessage == text {
                withAnimation(.easeOut(duration: 0.25)) {
                    toastMessage = nil
                }
            }
        }
    }
}
