import SwiftUI

struct RecipeSwipeCardView: View {
    let recipe: Recipe
    let isTopCard: Bool
    let onSwipeLeft: () -> Void
    let onSwipeRight: () -> Void
    let onTapCard: () -> Void

    @State private var dragOffset: CGSize = .zero
    @State private var isDragging = false

    private let swipeThreshold: CGFloat = 105

    var body: some View {
        GeometryReader { geo in
            let cardWidth = geo.size.width
            let cardHeight = geo.size.height
            let imageHeight = cardHeight * 0.63

            VStack(spacing: 0) {
                // 顶部高清辅食大图区
                ZStack(alignment: .top) {
                    Image(recipe.imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: cardWidth, height: imageHeight)
                        .clipped()

                    // 顶部轻柔渐变遮罩让角标更清晰
                    LinearGradient(
                        colors: [Color.black.opacity(0.28), Color.clear],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(height: 82)

                    // 顶部简洁标签：适合月龄 + 含视频角标
                    HStack {
                        HStack(spacing: 5) {
                            Image(systemName: "face.smiling.inverse")
                                .font(.system(size: 12, weight: .semibold))
                            Text("适合 \(recipe.idealMonthBadge)")
                                .font(.system(size: 13, weight: .semibold))
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(.ultraThinMaterial, in: Capsule())
                        .environment(\.colorScheme, .dark)

                        Spacer()

                        if recipe.hasVideo {
                            HStack(spacing: 5) {
                                Image(systemName: "play.circle.fill")
                                    .font(.system(size: 13, weight: .bold))
                                Text("含视频教程")
                                    .font(.system(size: 12, weight: .semibold))
                            }
                            .foregroundStyle(.white)
                            .padding(.horizontal, 11)
                            .padding(.vertical, 6)
                            .background(AppTheme.primaryCoral.opacity(0.92), in: Capsule())
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                    // 左右滑动时的直观盖章提示
                    if isTopCard {
                        swipeOverlayBadge
                            .padding(.top, 66)
                            .padding(.horizontal, 22)
                    }
                }
                .frame(width: cardWidth, height: imageHeight)

                // 底部极简辅食介绍区
                VStack(alignment: .leading, spacing: 10) {
                    HStack(alignment: .firstTextBaseline) {
                        Text(recipe.title)
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundStyle(AppTheme.inkPrimary)
                            .lineLimit(1)

                        Spacer(minLength: 8)

                        Text(recipe.category.rawValue)
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(AppTheme.primaryCoral)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 4)
                            .background(AppTheme.softPeach, in: Capsule())
                    }

                    Text(recipe.subtitle)
                        .font(.system(size: 14))
                        .foregroundStyle(AppTheme.inkSecondary)
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)

                    // 关键属性简明胶囊
                    HStack(spacing: 8) {
                        miniMetaTag(icon: "clock", text: "\(recipe.prepMinutes)分钟")
                        miniMetaTag(icon: "mouth", text: shortTexture(recipe.textureDescription))
                        if let firstHighlight = recipe.nutritionHighlights.first {
                            miniMetaTag(icon: "sparkles", text: firstHighlight, tint: AppTheme.safeGreen, bg: AppTheme.safeGreenBg)
                        }
                    }

                    Spacer(minLength: 0)

                    Divider()
                        .overlay(AppTheme.hairline)

                    HStack {
                        Label("已通过宝宝过敏源筛查", systemImage: "checkmark.shield.fill")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(AppTheme.safeGreen)

                        Spacer()

                        HStack(spacing: 3) {
                            Text("点卡片看详细做法")
                            Image(systemName: "chevron.right")
                                .font(.system(size: 11, weight: .bold))
                        }
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(AppTheme.primaryCoral)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 16)
                .frame(width: cardWidth, height: cardHeight - imageHeight, alignment: .topLeading)
                .background(AppTheme.cardSurface)
            }
            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .stroke(AppTheme.hairline, lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(isTopCard ? 0.09 : 0.04), radius: isTopCard ? 18 : 8, x: 0, y: isTopCard ? 10 : 4)
            .offset(x: isTopCard ? dragOffset.width : 0, y: isTopCard ? dragOffset.height * 0.22 : 0)
            .rotationEffect(.degrees(isTopCard ? Double(dragOffset.width / 22) : 0))
            .contentShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
            .onTapGesture {
                guard isTopCard else { return }
                AppTheme.lightImpact()
                onTapCard()
            }
            .gesture(
                isTopCard ?
                DragGesture(minimumDistance: 10)
                    .onChanged { value in
                        isDragging = true
                        dragOffset = value.translation
                    }
                    .onEnded { value in
                        isDragging = false
                        let horizontal = value.translation.width
                        let predicted = value.predictedEndTranslation.width
                        if horizontal < -swipeThreshold || predicted < -220 {
                            flyOut(toRight: false)
                        } else if horizontal > swipeThreshold || predicted > 220 {
                            flyOut(toRight: true)
                        } else {
                            withAnimation(.spring(response: 0.36, dampingFraction: 0.76)) {
                                dragOffset = .zero
                            }
                        }
                    }
                : nil
            )
        }
    }

    @ViewBuilder
    private var swipeOverlayBadge: some View {
        let progress = dragOffset.width / swipeThreshold
        HStack {
            if progress > 0.15 {
                HStack(spacing: 6) {
                    Image(systemName: "heart.fill")
                    Text("今天吃这个")
                }
                .font(.system(size: 17, weight: .heavy, design: .rounded))
                .foregroundStyle(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 9)
                .background(AppTheme.safeGreen, in: Capsule())
                .rotationEffect(.degrees(-10))
                .opacity(min(1, Double(progress)))
                Spacer()
            } else if progress < -0.15 {
                Spacer()
                HStack(spacing: 6) {
                    Image(systemName: "xmark")
                    Text("换下一个")
                }
                .font(.system(size: 17, weight: .heavy, design: .rounded))
                .foregroundStyle(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 9)
                .background(AppTheme.inkPrimary.opacity(0.85), in: Capsule())
                .rotationEffect(.degrees(10))
                .opacity(min(1, Double(-progress)))
            }
        }
    }

    private func flyOut(toRight: Bool) {
        if toRight {
            AppTheme.successFeedback()
        } else {
            AppTheme.lightImpact()
        }
        withAnimation(.easeIn(duration: 0.22)) {
            dragOffset = CGSize(width: toRight ? 520 : -520, height: 30)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.20) {
            dragOffset = .zero
            if toRight {
                onSwipeRight()
            } else {
                onSwipeLeft()
            }
        }
    }

    private func shortTexture(_ text: String) -> String {
        if let bracketIndex = text.firstIndex(of: "（") {
            return String(text[..<bracketIndex])
        }
        return text
    }

    private func miniMetaTag(icon: String, text: String, tint: Color = AppTheme.inkSecondary, bg: Color = AppTheme.secondarySurface) -> some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 11, weight: .semibold))
            Text(text)
                .font(.system(size: 12, weight: .medium))
                .lineLimit(1)
        }
        .foregroundStyle(tint)
        .padding(.horizontal, 9)
        .padding(.vertical, 5)
        .background(bg, in: Capsule())
    }
}
