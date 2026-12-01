import SwiftUI

struct TodayMenuSheetView: View {
    @EnvironmentObject private var store: AppStore
    @Environment(\.dismiss) private var dismiss

    let onSelectRecipe: (Recipe) -> Void

    @State private var tabIndex: Int = 0

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.background.ignoresSafeArea()

                VStack(spacing: 14) {
                    Picker("列表切换", selection: $tabIndex) {
                        Text("今日菜单 (\(store.todayPickedRecipes.count))").tag(0)
                        Text("收藏菜谱 (\(store.favoriteRecipes.count))").tag(1)
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 20)
                    .padding(.top, 8)

                    let list = tabIndex == 0 ? store.todayPickedRecipes : store.favoriteRecipes

                    if list.isEmpty {
                        Spacer()
                        VStack(spacing: 12) {
                            Image(systemName: tabIndex == 0 ? "fork.knife.circle" : "bookmark.circle")
                                .font(.system(size: 48))
                                .foregroundStyle(AppTheme.inkSecondary.opacity(0.4))
                            Text(tabIndex == 0 ? "今天还没有选定辅食哦" : "暂未收藏辅食菜谱")
                                .font(.system(size: 17, weight: .bold))
                                .foregroundStyle(AppTheme.inkPrimary)
                            Text(tabIndex == 0 ? "在首页看到心仪的卡片向右划或点「今天吃这个」，就会出现在这里方便做饭时随时查看。" : "在菜谱详情页右上角点击「收藏菜谱」，方便常做菜式快速查找。")
                                .font(.system(size: 13.5))
                                .foregroundStyle(AppTheme.inkSecondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 36)
                        }
                        Spacer()
                    } else {
                        ScrollView(showsIndicators: false) {
                            VStack(spacing: 12) {
                                ForEach(list) { recipe in
                                    HStack(spacing: 14) {
                                        Image(recipe.imageName)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 78, height: 78)
                                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                                        VStack(alignment: .leading, spacing: 5) {
                                            HStack(spacing: 6) {
                                                Text(recipe.title)
                                                    .font(.system(size: 16, weight: .bold))
                                                    .foregroundStyle(AppTheme.inkPrimary)
                                                    .lineLimit(1)
                                                if recipe.hasVideo {
                                                    Image(systemName: "play.circle.fill")
                                                        .font(.system(size: 13))
                                                        .foregroundStyle(AppTheme.primaryCoral)
                                                }
                                            }

                                            Text("\(recipe.idealMonthBadge) · 约\(recipe.prepMinutes)分钟 · \(recipe.category.rawValue)")
                                                .font(.system(size: 12.5, weight: .medium))
                                                .foregroundStyle(AppTheme.primaryCoral)

                                            Text(recipe.subtitle)
                                                .font(.system(size: 12.5))
                                                .foregroundStyle(AppTheme.inkSecondary)
                                                .lineLimit(1)
                                        }

                                        Spacer()

                                        if tabIndex == 0 {
                                            Button {
                                                AppTheme.lightImpact()
                                                store.removeFromTodayMenu(recipe)
                                            } label: {
                                                Image(systemName: "trash")
                                                    .font(.system(size: 14))
                                                    .foregroundStyle(AppTheme.inkSecondary)
                                                    .padding(8)
                                            }
                                        } else {
                                            Image(systemName: "chevron.right")
                                                .font(.system(size: 13, weight: .bold))
                                                .foregroundStyle(AppTheme.inkSecondary)
                                        }
                                    }
                                    .padding(12)
                                    .background(AppTheme.cardSurface, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                                    .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).stroke(AppTheme.hairline, lineWidth: 1))
                                    .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                                    .onTapGesture {
                                        onSelectRecipe(recipe)
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.bottom, 24)
                        }
                    }
                }
            }
            .navigationTitle("今日辅食与收藏")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("关闭") { dismiss() }
                        .foregroundStyle(AppTheme.primaryCoral)
                }
            }
        }
    }
}
