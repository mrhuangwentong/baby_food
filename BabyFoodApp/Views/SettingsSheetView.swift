import SwiftUI

struct SettingsSheetView: View {
    @EnvironmentObject private var store: AppStore
    @Environment(\.dismiss) private var dismiss

    @State private var customFoodInput: String = ""
    @State private var selectedSymptoms: Set<ReactionSymptom> = []
    @State private var customNoteInput: String = ""
    @FocusState private var isInputFocused: Bool

    private var isFirstTimeSetup: Bool {
        !store.profile.hasCompletedInitialSetup
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.background.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 22) {
                        if isFirstTimeSetup {
                            welcomeBannerCard
                        }

                        babyMonthAgeSection

                        allergenManagementSection

                        customAllergenRecorderSection
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 12)
                    .padding(.bottom, 100)
                }
            }
            .navigationTitle(isFirstTimeSetup ? "初始化宝宝档案" : "月龄与过敏记录")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("完成") {
                        completeAndClose()
                    }
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(AppTheme.primaryCoral)
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button {
                    completeAndClose()
                } label: {
                    Text(isFirstTimeSetup ? "保存设置，开始推荐今日辅食" : "保存并返回推荐卡片（当前匹配 \(store.ageAndAllergySafeRecipes.count) 道）")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(AppTheme.primaryCoral, in: Capsule())
                        .shadow(color: AppTheme.primaryCoral.opacity(0.28), radius: 10, y: 4)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(AppTheme.background.opacity(0.95))
            }
        }
        .environment(\.locale, Locale(identifier: "zh_CN"))
    }

    private func completeAndClose() {
        AppTheme.successFeedback()
        store.profile.hasCompletedInitialSetup = true
        dismiss()
    }

    // MARK: - 首次进入极简引导横幅
    private var welcomeBannerCard: some View {
        HStack(spacing: 14) {
            Image(systemName: "sparkles.rectangle.stack.fill")
                .font(.system(size: 28))
                .foregroundStyle(AppTheme.primaryCoral)

            VStack(alignment: .leading, spacing: 4) {
                Text("只需两步：设好月龄 + 勾选过敏食材")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(AppTheme.inkPrimary)
                Text("之后每次打开 App 都会直接进入卡片页，精准推荐当天适合宝宝的安全辅食。")
                    .font(.system(size: 13))
                    .foregroundStyle(AppTheme.inkSecondary)
            }
        }
        .padding(16)
        .background(AppTheme.softPeach.opacity(0.75), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    // MARK: - 1. 宝宝月龄设置
    private var babyMonthAgeSection: some View {
        let stage = store.profile.feedingStage
        return VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 8) {
                Label("当前宝宝月龄", systemImage: "calendar.badge.clock")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(AppTheme.inkPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)

                Spacer(minLength: 4)

                Picker("计算方式", selection: $store.profile.useBirthDate) {
                    Text("直接选").tag(false)
                    Text("按生日算").tag(true)
                }
                .pickerStyle(.segmented)
                .frame(width: 156)
            }

            if store.profile.useBirthDate {
                DatePicker(
                    "宝宝出生日期",
                    selection: $store.profile.birthDate,
                    in: (Calendar.current.date(byAdding: .month, value: -36, to: Date()) ?? Date())...(Calendar.current.date(byAdding: .month, value: -6, to: Date()) ?? Date()),
                    displayedComponents: .date
                )
                .font(.system(size: 15, weight: .semibold))
                .tint(AppTheme.primaryCoral)

                HStack {
                    Text("自动折算当前月龄：")
                        .font(.system(size: 14))
                        .foregroundStyle(AppTheme.inkSecondary)
                    Text("\(store.profile.currentMonths) 个月")
                        .font(.system(size: 20, weight: .heavy, design: .rounded))
                        .foregroundStyle(AppTheme.primaryCoral)
                }
            } else {
                HStack(spacing: 18) {
                    Button {
                        if store.profile.manualMonths > 6 {
                            AppTheme.lightImpact()
                            store.profile.manualMonths -= 1
                        }
                    } label: {
                        Image(systemName: "minus")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundStyle(AppTheme.inkPrimary)
                            .frame(width: 42, height: 42)
                            .background(AppTheme.secondarySurface, in: Circle())
                    }

                    Spacer()

                    VStack(spacing: 2) {
                        HStack(alignment: .firstTextBaseline, spacing: 3) {
                            Text("\(store.profile.manualMonths)")
                                .font(.system(size: 36, weight: .heavy, design: .rounded))
                                .foregroundStyle(AppTheme.primaryCoral)
                            Text("个月")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundStyle(AppTheme.inkPrimary)
                        }
                        if store.profile.manualMonths >= 12 {
                            let y = store.profile.manualMonths / 12
                            let m = store.profile.manualMonths % 12
                            Text(m == 0 ? "满 \(y) 周岁" : "\(y) 岁 \(m) 个月")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundStyle(AppTheme.inkSecondary)
                        }
                    }

                    Spacer()

                    Button {
                        if store.profile.manualMonths < 36 {
                            AppTheme.lightImpact()
                            store.profile.manualMonths += 1
                        }
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundStyle(AppTheme.inkPrimary)
                            .frame(width: 42, height: 42)
                            .background(AppTheme.secondarySurface, in: Circle())
                    }
                }

                Slider(
                    value: Binding(
                        get: { Double(store.profile.manualMonths) },
                        set: { store.profile.manualMonths = Int($0.rounded()) }
                    ),
                    in: 6...36,
                    step: 1
                )
                .tint(AppTheme.primaryCoral)
            }

            // 科学阶段提示框
            VStack(alignment: .leading, spacing: 6) {
                Text(stage.stageTitle)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(AppTheme.primaryCoral)
                Text("性状重点：\(stage.textureGuide)")
                    .font(.system(size: 13))
                    .foregroundStyle(AppTheme.inkPrimary)
                Text("喂养参考：\(stage.mealFrequency)")
                    .font(.system(size: 12.5))
                    .foregroundStyle(AppTheme.inkSecondary)
                Text("调味原则：\(stage.saltRule)")
                    .font(.system(size: 12.5, weight: .medium))
                    .foregroundStyle(AppTheme.safeGreen)
            }
            .padding(13)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AppTheme.background, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .padding(18)
        .background(AppTheme.cardSurface, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 22, style: .continuous).stroke(AppTheme.hairline, lineWidth: 1))
    }

    // MARK: - 2. 常见高敏食物一键勾选屏蔽
    private var allergenManagementSection: some View {
        let columns = [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)]
        return VStack(alignment: .leading, spacing: 14) {
            HStack {
                Label("宝宝过敏食物记录", systemImage: "allergens.fill")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundStyle(AppTheme.inkPrimary)
                Spacer()
                if store.profile.totalAllergenCount > 0 {
                    Text("已屏蔽 \(store.filteredOutByAllergenCount) 道含敏菜谱")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(AppTheme.allergenRed)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 4)
                        .background(AppTheme.allergenRedBg, in: Capsule())
                }
            }

            Text("点选宝宝过敏或尚未排敏的食物，含相关食材的菜谱将从每日卡片推荐中严格过滤。")
                .font(.system(size: 13))
                .foregroundStyle(AppTheme.inkSecondary)

            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(AllergenTag.allCases) { tag in
                    let isSelected = store.profile.presetAllergens.contains(tag)
                    Button {
                        AppTheme.lightImpact()
                        store.togglePresetAllergen(tag)
                    } label: {
                        HStack(spacing: 8) {
                            Text(tag.emoji)
                                .font(.system(size: 18))

                            VStack(alignment: .leading, spacing: 2) {
                                Text(tag.displayName)
                                    .font(.system(size: 13.5, weight: .bold))
                                    .foregroundStyle(isSelected ? AppTheme.allergenRed : AppTheme.inkPrimary)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.85)
                            }

                            Spacer(minLength: 2)

                            Image(systemName: isSelected ? "xmark.shield.fill" : "circle")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundStyle(isSelected ? AppTheme.allergenRed : AppTheme.inkSecondary.opacity(0.35))
                        }
                        .padding(.horizontal, 11)
                        .padding(.vertical, 11)
                        .background(isSelected ? AppTheme.allergenRedBg : AppTheme.background, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .stroke(isSelected ? AppTheme.allergenRed.opacity(0.6) : AppTheme.hairline, lineWidth: 1)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(18)
        .background(AppTheme.cardSurface, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 22, style: .continuous).stroke(AppTheme.hairline, lineWidth: 1))
    }

    // MARK: - 3. 自定义过敏食物与反应症状记录本
    private var customAllergenRecorderSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Label("记录其他过敏食物与症状", systemImage: "square.and.pencil")
                .font(.system(size: 17, weight: .bold, design: .rounded))
                .foregroundStyle(AppTheme.inkPrimary)

            Text("如宝宝对某些特定果蔬或肉类（例如：胡萝卜、草莓、鸡肉、菠菜等）有不良反应，可在此输入记录，系统同样会自动避开。")
                .font(.system(size: 13))
                .foregroundStyle(AppTheme.inkSecondary)

            TextField("输入过敏食物名称（如：草莓、胡萝卜、猕猴桃）", text: $customFoodInput)
                .font(.system(size: 15))
                .padding(12)
                .background(AppTheme.background, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 12, style: .continuous).stroke(AppTheme.hairline, lineWidth: 1))
                .focused($isInputFocused)

            VStack(alignment: .leading, spacing: 8) {
                Text("记录当时出现的反应（可多选，选填）：")
                    .font(.system(size: 12.5, weight: .semibold))
                    .foregroundStyle(AppTheme.inkSecondary)

                FlowLayout(spacing: 8, lineSpacing: 8) {
                    ForEach(ReactionSymptom.allCases) { symptom in
                        let picked = selectedSymptoms.contains(symptom)
                        Button {
                            if picked {
                                selectedSymptoms.remove(symptom)
                            } else {
                                selectedSymptoms.insert(symptom)
                            }
                        } label: {
                            Text(symptom.rawValue)
                                .font(.system(size: 12.5, weight: picked ? .bold : .medium))
                                .foregroundStyle(picked ? AppTheme.allergenRed : AppTheme.inkSecondary)
                                .padding(.horizontal, 11)
                                .padding(.vertical, 6)
                                .background(picked ? AppTheme.allergenRedBg : AppTheme.background, in: Capsule())
                                .overlay(Capsule().stroke(picked ? AppTheme.allergenRed.opacity(0.5) : AppTheme.hairline, lineWidth: 1))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            TextField("补充备注（选填，如：吃两勺后2小时下巴起红点）", text: $customNoteInput)
                .font(.system(size: 14))
                .padding(11)
                .background(AppTheme.background, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 12, style: .continuous).stroke(AppTheme.hairline, lineWidth: 1))
                .focused($isInputFocused)

            Button {
                let name = customFoodInput.trimmingCharacters(in: .whitespacesAndNewlines)
                guard !name.isEmpty else { return }
                AppTheme.mediumImpact()
                store.addCustomAllergen(
                    name: name,
                    symptoms: Array(selectedSymptoms),
                    note: customNoteInput
                )
                customFoodInput = ""
                selectedSymptoms.removeAll()
                customNoteInput = ""
                isInputFocused = false
            } label: {
                Label("添加记录并自动屏蔽该食材", systemImage: "plus.circle.fill")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        customFoodInput.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                        ? AppTheme.inkSecondary.opacity(0.35)
                        : AppTheme.allergenRed,
                        in: RoundedRectangle(cornerRadius: 13, style: .continuous)
                    )
            }
            .disabled(customFoodInput.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)

            // 已记录的自定义过敏食物列表
            if !store.profile.customAllergens.isEmpty {
                Divider().overlay(AppTheme.hairline).padding(.top, 4)

                Text("已记录的自定义过敏档案")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(AppTheme.inkSecondary)

                ForEach(store.profile.customAllergens) { record in
                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: "exclamationmark.shield.fill")
                            .foregroundStyle(AppTheme.allergenRed)
                            .padding(.top, 2)

                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(record.foodName)
                                    .font(.system(size: 15, weight: .bold))
                                    .foregroundStyle(AppTheme.inkPrimary)
                                Text(Self.shortDate(record.recordedDate))
                                    .font(.system(size: 11.5))
                                    .foregroundStyle(AppTheme.inkSecondary)
                            }

                            if !record.symptoms.isEmpty {
                                Text("反应：" + record.symptoms.map(\.rawValue).joined(separator: "、"))
                                    .font(.system(size: 12.5, weight: .medium))
                                    .foregroundStyle(AppTheme.allergenRed)
                            }

                            if !record.note.isEmpty {
                                Text("备注：\(record.note)")
                                    .font(.system(size: 12.5))
                                    .foregroundStyle(AppTheme.inkSecondary)
                            }
                        }

                        Spacer()

                        Button {
                            AppTheme.lightImpact()
                            store.removeCustomAllergen(record)
                        } label: {
                            Text("已脱敏移除")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundStyle(AppTheme.inkSecondary)
                                .padding(.horizontal, 9)
                                .padding(.vertical, 5)
                                .background(AppTheme.secondarySurface, in: Capsule())
                        }
                    }
                    .padding(12)
                    .background(AppTheme.allergenRedBg.opacity(0.45), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
            }
        }
        .padding(18)
        .background(AppTheme.cardSurface, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 22, style: .continuous).stroke(AppTheme.hairline, lineWidth: 1))
    }

    private static func shortDate(_ date: Date) -> String {
        let f = DateFormatter()
        f.dateFormat = "yyyy.MM.dd 记录"
        return f.string(from: date)
    }
}
