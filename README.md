# 宝宝辅食 (BabyFoodApp) — 极简卡片式中国婴幼儿辅食推荐 iOS App

专为中国新手爸妈设计的极简原生 iOS SwiftUI 应用。遵循《中国居民膳食指南（7~24月龄婴幼儿喂养指南）》科学喂养规范，打开即用、零广告打扰、精准过滤过敏食材。

## 核心功能亮点

1. **打开即推荐 · 极简卡片交互**
   - 日常打开 App 直达今日辅食推荐大卡片（高清实拍级配图 + 适用月龄 + 耗时 + 性状一目了然）。
   - **向左划 / 点「换下一个」**：丝滑飞出卡片，立即推荐下一道适合当前月龄的安全辅食（支持随时撤回上一张）。
   - **向右划 / 点「今天吃这个」**：一键收入「今日已选菜单」，做饭时随时调出对照。

2. **宝宝月龄与过敏源双重安全引擎**
   - **月龄设置**：支持 **6~36个月直接滑块/加减调节** 或 **输入出生日期自动按天折算月龄**，实时展示对应阶段的性状要求、餐次奶量及「1岁内零盐零糖」提醒。
   - **过敏食物记录本**：
     - 内置 14 类中国宝宝高频致敏物一键点选（特意区分 **鸡蛋蛋清** 与 **鸡蛋蛋黄**，并涵盖牛奶乳品、小麦面粉面条、鱼类、虾蟹贝类、大豆制品、牛肉、山药、花生、坚果、芝麻、芒果、番茄等）。
     - 支持 **自定义输入任意过敏或不耐受食材**（如草莓、胡萝卜、鸡肉等），记录当时的过敏表现（口周发红、湿疹、腹泻、呕吐等）与日期，自动将所有含该食材的菜谱 100% 从推荐池屏蔽。

3. **30 道分阶段保姆级中式辅食菜谱（视频 + 高清图文自适应）**
   - 覆盖 **6月龄泥糊初尝期 → 7-8月龄末状乳嚼期 → 9-10月龄碎末与手指食物期 → 11-12月龄小块过渡期 → 13-36月龄幼儿自主进食餐**。
   - **食材精确到克/毫升**：标注主辅料生重、水温及去腥/去草酸/摸刺/戴手套等关键预处理细节，点按即可打钩备菜。
   - **视频 + 图文双模详情页**：
     - 12 道经典代表菜配备 **原生分步视频教程播放器**，并内置 **哔哩哔哩 (B站)** 与 **下厨房** 真人实拍一键免跳出直达（`SFSafariViewController`）。
     - 其余 18 道菜谱采用清爽的高清成品图 + 编号卡片式详尽文字步骤呈现。

## 如何在 Xcode 中运行

1. 双击打开工程文件：`BabyFoodApp.xcodeproj`
2. 在 Xcode 顶部设备栏选择任意 iPhone 模拟器（如 iPhone 16 / iPhone 17 Pro）或连接真机（真机运行只需在 `Signing & Capabilities` 中选择您的个人 Apple ID Team）。
3. 按下 `⌘ + R` 即可编译并启动运行。

## 工程目录结构

```text
BabyFoodApp/
├── BabyFoodApp.xcodeproj/
└── BabyFoodApp/
    ├── BabyFoodApp.swift                    # App 入口
    ├── Models/
    │   └── BabyModels.swift                 # 月龄阶段、过敏原、菜谱与步骤数据模型
    ├── Data/
    │   ├── RecipeDatabase.swift             # 菜谱总库入口
    │   ├── RecipeDatabase+Stage1To3.swift   # 6-8月龄 14 道详尽菜谱
    │   └── RecipeDatabase+Stage4To6.swift   # 9-36月龄 16 道详尽菜谱
    ├── ViewModels/
    │   └── AppStore.swift                   # 状态持久化、过敏源同义词过滤与每日卡片队列
    ├── Views/
    │   ├── HomeCardDeckView.swift           # 首页卡片堆叠推荐与单手操控栏
    │   ├── RecipeSwipeCardView.swift        # 手势物理划动卡片组件
    │   ├── RecipeDetailView.swift           # 详细做法页（含视频教程自适应模块）
    │   ├── SettingsSheetView.swift          # 宝宝月龄与过敏食物记录本
    │   └── TodayMenuSheetView.swift         # 今日已选菜单与收藏夹
    ├── Components/
    │   ├── AppTheme.swift                   # 暖奶白母婴视觉主题与触感反馈
    │   ├── SafariAndFlowLayout.swift        # 内置浏览器与自适应流式布局
    │   └── StepByStepVideoPlayerView.swift  # 60fps 交互式分步跟做播放器
    └── Assets.xcassets/                     # AppIcon 与 30 道高清辅食配图
```
