import SwiftUI

/// 原生 60fps 交互式分步跟做播放器（支持播放/暂停、进度条拖拽、步骤跳转与成品动效展示）
struct StepByStepVideoPlayerView: View {
    let recipe: Recipe
    let videoInfo: VideoTutorialInfo

    @State private var isPlaying: Bool = false
    @State private var elapsedSeconds: Double = 0
    @State private var lastTick: Date = Date()

    private var totalDuration: Double {
        Double(max(12, (recipe.steps.count + 1) * 4))
    }

    private var progress: Double {
        min(1.0, max(0.0, elapsedSeconds / totalDuration))
    }

    private var currentSceneIndex: Int {
        let totalScenes = recipe.steps.count + 1
        let raw = Int(progress * Double(totalScenes))
        return min(totalScenes - 1, max(0, raw))
    }

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.16, green: 0.13, blue: 0.11),
                                Color(red: 0.24, green: 0.19, blue: 0.16)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                GeometryReader { geo in
                    Image(recipe.imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height)
                        .scaleEffect(1.04 + 0.08 * CGFloat(progress))
                        .opacity(currentSceneIndex == 0 ? 0.52 : 0.22)
                        .blur(radius: currentSceneIndex == 0 ? 1 : 8)
                        .clipped()
                }
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))

                VStack(spacing: 0) {
                    HStack(spacing: 5) {
                        ForEach(0..<(recipe.steps.count + 1), id: \.self) { idx in
                            Capsule()
                                .fill(idx <= currentSceneIndex ? AppTheme.primaryCoral : Color.white.opacity(0.28))
                                .frame(height: 4)
                        }
                    }
                    .padding(.horizontal, 14)
                    .padding(.top, 12)

                    Spacer()

                    if currentSceneIndex == 0 {
                        introSlideContent
                            .transition(.opacity.combined(with: .scale(scale: 0.97)))
                    } else {
                        let step = recipe.steps[currentSceneIndex - 1]
                        stepSlideContent(step: step)
                            .transition(.opacity.combined(with: .move(edge: .trailing)))
                    }

                    Spacer()

                    controlBar
                        .padding(.horizontal, 14)
                        .padding(.bottom, 11)
                }

                if !isPlaying && elapsedSeconds == 0 {
                    Button {
                        AppTheme.lightImpact()
                        lastTick = Date()
                        isPlaying = true
                    } label: {
                        HStack(spacing: 7) {
                            Image(systemName: "play.fill")
                                .font(.system(size: 16, weight: .bold))
                            Text("点击播放分步跟做")
                                .font(.system(size: 14, weight: .bold))
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 18)
                        .padding(.vertical, 11)
                        .background(AppTheme.primaryCoral.opacity(0.95), in: Capsule())
                        .shadow(color: .black.opacity(0.28), radius: 10, y: 4)
                    }
                }
            }
            .frame(height: 228)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(AppTheme.hairline, lineWidth: 1)
            )
            .onReceive(Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()) { now in
                guard isPlaying else {
                    lastTick = now
                    return
                }
                let delta = min(0.25, now.timeIntervalSince(lastTick))
                lastTick = now
                if elapsedSeconds + delta >= totalDuration {
                    elapsedSeconds = totalDuration
                    isPlaying = false
                } else {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        elapsedSeconds += delta
                    }
                }
            }
        }
    }

    private var introSlideContent: some View {
        HStack(spacing: 14) {
            Image(recipe.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 96, height: 96)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.white.opacity(0.45), lineWidth: 1.5))

            VStack(alignment: .leading, spacing: 6) {
                Text("适合 \(recipe.idealMonthBadge) · \(recipe.prepMinutes)分钟")
                    .font(.system(size: 11.5, weight: .bold))
                    .foregroundStyle(AppTheme.softPeach)

                Text(recipe.title)
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .lineLimit(2)

                let mainIngs = recipe.ingredients.prefix(3).map { "\($0.name)\($0.amount)" }.joined(separator: " · ")
                Text(mainIngs)
                    .font(.system(size: 12))
                    .foregroundStyle(Color.white.opacity(0.85))
                    .lineLimit(2)
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
    }

    private func stepSlideContent(step: CookingStep) -> some View {
        HStack(alignment: .center, spacing: 12) {
            Image(recipe.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 78, height: 78)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

            VStack(alignment: .leading, spacing: 5) {
                HStack(spacing: 6) {
                    Text("第 \(step.stepNumber)/\(recipe.steps.count) 步")
                        .font(.system(size: 11, weight: .heavy))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 3)
                        .background(AppTheme.primaryCoral, in: Capsule())

                    Text(step.title)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(.white)
                        .lineLimit(1)
                }

                Text(step.detail)
                    .font(.system(size: 12.5))
                    .foregroundStyle(Color.white.opacity(0.92))
                    .lineLimit(3)
                    .lineSpacing(2)

                if let tip = step.keyTip {
                    Text("贴士：\(tip)")
                        .font(.system(size: 11.5, weight: .semibold))
                        .foregroundStyle(Color(red: 1.0, green: 0.84, blue: 0.52))
                        .lineLimit(1)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
    }

    private var controlBar: some View {
        HStack(spacing: 10) {
            Button {
                AppTheme.lightImpact()
                if elapsedSeconds >= totalDuration {
                    elapsedSeconds = 0
                }
                lastTick = Date()
                isPlaying.toggle()
            } label: {
                Image(systemName: isPlaying ? "pause.fill" : (elapsedSeconds >= totalDuration ? "arrow.counterclockwise" : "play.fill"))
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 28, height: 28)
                    .background(Color.white.opacity(0.20), in: Circle())
            }

            Slider(
                value: Binding(
                    get: { elapsedSeconds },
                    set: { newVal in
                        elapsedSeconds = newVal
                    }
                ),
                in: 0...totalDuration
            )
            .tint(AppTheme.primaryCoral)

            Text("\(formatSec(elapsedSeconds))/\(formatSec(totalDuration))")
                .font(.system(size: 11, weight: .semibold, design: .monospaced))
                .foregroundStyle(Color.white.opacity(0.85))
        }
    }

    private func formatSec(_ sec: Double) -> String {
        let s = Int(sec.rounded())
        return String(format: "00:%02d", s)
    }
}
