import Foundation

extension RecipeDatabase {
    static let extra11To36mRecipes: [Recipe] = [
        // MARK: 79. 鲜虾玉米胡萝卜一口小水饺 (11m+, 含视频)
        Recipe(
            id: "r79",
            title: "鲜虾甜玉米胡萝卜一口小水饺",
            subtitle: "迷你元宝一口一个 · 清甜脆嫩无盐鲜汁，周末备餐王",
            imageName: "r22",
            minMonth: 11,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "早中晚餐皆宜暖心主食",
            prepMinutes: 30,
            textureDescription: "薄皮Q弹一口迷你小水饺",
            nutritionHighlights: ["钙铁蛋白兼备", "可批量冷冻备餐", "自主勺叉好夹"],
            allergenTags: [.shellfish, .wheat],
            ingredients: [
                IngredientItem(name: "鲜虾仁", amount: "60克", prepNote: "挑净双虾线剁成细虾泥与微粒混合", isMain: true),
                IngredientItem(name: "猪里脊或前腿瘦肉", amount: "40克", prepNote: "打成细腻肉泥增加柔润多汁感", isMain: true),
                IngredientItem(name: "去衣甜玉米碎+熟胡萝卜碎", amount: "各15克", prepNote: "玉米粒焯熟切碎去外衣", isMain: false),
                IngredientItem(name: "薄饺子皮（切小圆或用宝宝专用迷你皮）", amount: "16张", prepNote: "普通饺子皮用小杯口压成5cm迷你圆皮", isMain: true),
                IngredientItem(name: "葱姜水与核桃油", amount: "15毫升 + 5滴", prepNote: "顺时针打馅锁汁", isMain: false)
            ],
            toolsNeeded: ["辅食机", "汤锅", "分格冷冻盒"],
            steps: [
                CookingStep(stepNumber: 1, title: "虾肉双鲜打入葱姜水拌入玉米胡萝卜", detail: "虾仁与猪肉泥加 15 毫升葱姜水顺时针搅打上劲，拌入去衣甜玉米碎、熟胡萝卜碎和 5 滴核桃油锁水。", durationMinutes: 8, keyTip: "虾配猪肉做饺子馅鲜甜不柴，1岁内完全不用加盐！"),
                CookingStep(stepNumber: 2, title: "迷你薄皮包成一口小元宝", detail: "将普通饺子皮压小（或擀薄裁小）包入小拇指尖大小的肉馅，捏紧封口包成迷你小饺子。", durationMinutes: 12, keyTip: "控制个头为一颗樱桃大小，宝宝一口一个吃得超有成就感。"),
                CookingStep(stepNumber: 3, title: "沸水点两次凉水煮至鼓肚浮起", detail: "宽水烧开下入小水饺，水再开后点少许凉水共两次，煮约 5 分钟至全部鼓肚浮起全熟即可捞出。", durationMinutes: 6, keyTip: "周末一次多包 50 颗分格速冻，平时 5 分钟搞定一顿营养餐！")
            ],
            ageAdaptationTip: "11-12月龄剪成两半吹温喂食；15月龄以上整颗插着吃。",
            storageAndSafetyTip: "速冻生水饺密封保存 2 周内吃完口感最新鲜。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r79",
                durationText: "00:15 分步演示",
                summaryTitle: "鲜甜多汁虾仁玉米馅调配与一口迷你小水饺包法",
                bilibiliSearchKeyword: "宝宝辅食 鲜虾玉米小水饺",
                xiachufangSearchKeyword: "宝宝一口鲜虾水饺"
            )
        ),

        // MARK: 80. 番茄龙利鱼嫩豆腐烩软饭 (11m+)
        Recipe(
            id: "r80",
            title: "茄汁无刺龙利鱼豆腐烩软饭",
            subtitle: "15分钟快手开胃盖浇饭 · 鱼柳如丝滑嫩零鱼刺顾虑",
            imageName: "r24",
            minMonth: 11,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "忙碌日快手午晚餐",
            prepMinutes: 18,
            textureDescription: "浓稠红汤裹滑嫩鱼丁与软饭",
            nutritionHighlights: ["无刺好操作", "高蛋白高钙", "15分钟快手"],
            allergenTags: [.fish, .soy, .tomato],
            ingredients: [
                IngredientItem(name: "真龙利鱼柳", amount: "40克", prepNote: "切 0.6cm 小丁，柠檬去腥加少许淀粉抓嫩", isMain: true),
                IngredientItem(name: "红熟番茄", amount: "80克", prepNote: "烫水剥皮切细丁", isMain: true),
                IngredientItem(name: "南豆腐", amount: "35克", prepNote: "焯水切小丁", isMain: false),
                IngredientItem(name: "软米饭", amount: "75克", prepNote: "温热软饭", isMain: true)
            ],
            toolsNeeded: ["小不粘炒锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "去皮番茄煸出红汤下豆腐丁", detail: "少油小火将去皮番茄丁炒烂出浓汁，加 120 毫升清水和豆腐丁煮沸 2 分钟。", durationMinutes: 6, keyTip: "番茄尽量选沙瓤粉红番茄，酸甜度最适合宝宝。"),
                CookingStep(stepNumber: 2, title: "滑入浆嫩龙利鱼丁煮熟浇饭", detail: "放入裹了薄淀粉的龙利鱼小丁中火煮 3 分钟至雪白全熟，汤汁自然微稠后浇在软米饭上拌匀即可。", durationMinutes: 5, keyTip: "龙利鱼裹极薄淀粉下锅久煮不散且滑嫩如豆腐。")
            ],
            ageAdaptationTip: "11-12月龄鱼丁切 0.5cm；18月龄以上切 1cm 嫩鱼块。",
            storageAndSafetyTip: "选购冷冻鱼柳务必检查配料表无磷酸盐保水剂。",
            videoTutorial: nil
        ),

        // MARK: 81. 奶香南瓜紫薯双色花卷 (11m+)
        Recipe(
            id: "r81",
            title: "松软南瓜紫薯双色迷你花卷",
            subtitle: "颜值爆表中式发酵面点 · 酵母发面易消化，手抓不脏手",
            imageName: "r20",
            minMonth: 11,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "早餐主食或外出干粮",
            prepMinutes: 50,
            textureDescription: "宣软蓬松双色小花卷",
            nutritionHighlights: ["发酵面食好消化", "无蛋无奶零糖", "色彩激发食欲"],
            allergenTags: [.wheat],
            ingredients: [
                IngredientItem(name: "中筋面粉（分两份各50克）", amount: "100克", prepNote: "分别和出黄色与紫色两个面团", isMain: true),
                IngredientItem(name: "熟南瓜泥", amount: "35克", prepNote: "晾至微温和黄色面团", isMain: true),
                IngredientItem(name: "熟紫薯泥+温水", amount: "25克 + 15毫升", prepNote: "和紫色面团", isMain: true),
                IngredientItem(name: "高活性干酵母", amount: "1克", prepNote: "两份面团各放 0.5 克", isMain: false)
            ],
            toolsNeeded: ["揉面垫", "擀面杖", "蒸锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "分别揉成光滑金黄与紫色面团", detail: "两份 50 克面粉各加 0.5 克酵母，分别用南瓜泥和紫薯泥+温水揉成光滑不粘手软面团。", durationMinutes: 10, keyTip: "一次发酵法省时省力，揉光滑直接整形即可。"),
                CookingStep(stepNumber: 2, title: "双色叠擀卷起切迷你小花卷醒发", detail: "两块面团分别擀成 0.3cm 薄片叠放在一起（中间刷极薄清水粘合），卷成长条切成 2.5cm 宽小段，用筷子在中间轻轻一压成双色花卷，放温水蒸锅上醒发 25 分钟至轻盈1.5倍大。", durationMinutes: 30, keyTip: "醒发到位拿起手感轻飘飘的，蒸出来才宣软如云！"),
                CookingStep(stepNumber: 3, title: "大火蒸12分钟关火焖3分钟", detail: "开大火水沸后蒸 12 分钟，关火焖 3 分钟防表皮皱缩即可。", durationMinutes: 15, keyTip: "冷冻保存 2 周，早上水开复蒸 4 分钟热乎宣软。")
            ],
            ageAdaptationTip: "11-12月龄扯小块配汤粥；1岁半以上直接手拿迷你花卷啃着吃。",
            storageAndSafetyTip: "无蛋无奶纯谷物果蔬面点，对蛋奶过敏宝宝非常友好。",
            videoTutorial: nil
        ),

        // MARK: 82. 鸡肉香菇豆腐嫩肉饼 (11m+)
        Recipe(
            id: "r82",
            title: "嫩豆腐鲜香菇鸡肉软煎饼",
            subtitle: "老豆腐压泥掺入鸡肉 · 咬下去像棉花糖般松软多汁",
            imageName: "r25",
            minMonth: 11,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "午餐手抓主菜或便当配菜",
            prepMinutes: 22,
            textureDescription: "外金黄内嫩滑松软肉饼",
            nutritionHighlights: ["动植物双蛋白", "无蛋无小麦", "松软不柴"],
            allergenTags: [.soy],
            ingredients: [
                IngredientItem(name: "鸡腿肉或鸡胸肉", amount: "60克", prepNote: "去皮剁成细腻肉泥", isMain: true),
                IngredientItem(name: "北豆腐（老豆腐/卤水豆腐）", amount: "45克", prepNote: "焯水挤干多余水分压碎，钙高且易成型", isMain: true),
                IngredientItem(name: "鲜香菇碎+胡萝卜碎", amount: "各15克", prepNote: "焯水切极细碎", isMain: false),
                IngredientItem(name: "玉米淀粉", amount: "8克", prepNote: "黏合锁汁", isMain: false)
            ],
            toolsNeeded: ["平底不粘锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "鸡肉泥与挤干豆腐泥香菇碎拌上劲", detail: "将鸡肉泥、捏碎的焯水北豆腐、香菇碎、胡萝卜碎和 8 克玉米淀粉顺时针搅匀上劲。", durationMinutes: 6, keyTip: "豆腐与肉 1:1.3 比例搭配，是肉饼嫩到一抿即化的黄金秘诀！"),
                CookingStep(stepNumber: 2, title: "薄油小火水煎焖熟两面金黄", detail: "手蘸水团成扁圆小饼，不粘锅薄刷油小火煎定型翻面，淋两勺清水盖盖焖煎 4 分钟全熟即可。", durationMinutes: 8, keyTip: "配一碗小米粥或青菜汤就是完美一餐。")
            ],
            ageAdaptationTip: "11-14月龄煎得偏软嫩；18月龄以上可滴 2 滴低钠宝宝酱油提鲜。",
            storageAndSafetyTip: "北豆腐含水量比南豆腐低，挤干水分再和肉泥不会松散。",
            videoTutorial: nil
        ),

        // MARK: 83. 黑芝麻核桃红枣无糖发糕 (11m+)
        Recipe(
            id: "r83",
            title: "黑芝麻核桃红枣补钙小发糕",
            subtitle: "中式养生级宝宝粗粮糕 · 满口芝麻核桃枣香零蔗糖",
            imageName: "r26",
            minMonth: 11,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "早餐主食或下午营养点心",
            prepMinutes: 45,
            textureDescription: "蓬松蜂窝黑芝麻软糕",
            nutritionHighlights: ["超高植物钙", "补脑健发", "无蛋无奶零糖"],
            allergenTags: [.wheat, .sesame, .treeNut],
            ingredients: [
                IngredientItem(name: "中筋面粉", amount: "80克", prepNote: "普通面粉", isMain: true),
                IngredientItem(name: "熟黑芝麻粉+熟核桃细粉", amount: "15克 + 8克", prepNote: "磨成极细粉无硬颗粒", isMain: true),
                IngredientItem(name: "去皮去核红枣泥", amount: "25克（约4颗红枣）", prepNote: "提供天然焦糖枣甜", isMain: true),
                IngredientItem(name: "干酵母与35℃温水", amount: "1克 + 75毫升", prepNote: "温水化开酵母调稠糊", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "耐高温小碗模具"],
            steps: [
                CookingStep(stepNumber: 1, title: "调匀黑芝麻红枣浓稠面糊醒发", detail: "酵母温水化开，与面粉、黑芝麻粉、核桃粉、去皮红枣泥搅拌成无干粉的浓稠挂筷面糊，倒入刷油模具覆膜温暖处醒发至 1.8 倍大。", durationMinutes: 28, keyTip: "红枣提前蒸软剥净皮打泥，甜度完全足够无需一粒白糖。"),
                CookingStep(stepNumber: 2, title: "覆膜扎孔大火蒸22分钟焖5分钟", detail: "保鲜膜扎孔冷水上锅，水沸后大火蒸 22 分钟，关火虚焖 5 分钟脱模切块。", durationMinutes: 27, keyTip: "切块冷冻保存，早餐复蒸 5 分钟满屋芝麻枣香。")
            ],
            ageAdaptationTip: "11-12月龄切去边缘略干处取中心软糕；15月龄以上整块手抓。",
            storageAndSafetyTip: "核桃与芝麻务必磨极细粉，并确认宝宝已排敏无异常。",
            videoTutorial: nil
        ),

        // MARK: 84. 鲜嫩猪肝番茄疙瘩汤 (11m+, 含视频)
        Recipe(
            id: "r84",
            title: "老北京风味番茄猪肝软疙瘩汤",
            subtitle: "暖心暖胃中式传统汤面 · 珍珠般细腻软面疙瘩易吞咽",
            imageName: "r55",
            minMonth: 11,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "晚餐暖胃补铁主食",
            prepMinutes: 20,
            textureDescription: "浓稠红汤配珍珠大小软面疙瘩",
            nutritionHighlights: ["铁+维C双补", "暖胃好消化", "中式经典"],
            allergenTags: [.wheat, .tomato],
            ingredients: [
                IngredientItem(name: "中筋面粉", amount: "35克", prepNote: "分次淋水搅成米粒大小湿面疙瘩", isMain: true),
                IngredientItem(name: "去皮红熟番茄", amount: "75克", prepNote: "烫水剥皮切细丁", isMain: true),
                IngredientItem(name: "熟猪肝泥（或猪肝碎）", amount: "15克", prepNote: "去腥熟肝碎", isMain: true),
                IngredientItem(name: "小白菜嫩叶碎", amount: "15克", prepNote: "出锅前点缀", isMain: false)
            ],
            toolsNeeded: ["小炖锅", "筷子"],
            steps: [
                CookingStep(stepNumber: 1, title: "细流淋水搅出小米粒大小软疙瘩", detail: "35 克面粉放宽碗，水龙头调成滴水状（或用小勺极少量分次洒水），另一手拿筷子快速朝同一方向画圈搅拌，拌成均匀米粒大小的小面絮。", durationMinutes: 4, keyTip: "疙瘩越细碎煮出来越软滑，不会有生硬大面团！"),
                CookingStep(stepNumber: 2, title: "番茄炒出红沙汁加宽水烧开", detail: "不粘锅刷薄油小火将去皮番茄丁炒化成红汁，倒入 280 毫升清水大火煮沸。", durationMinutes: 5, keyTip: "汤水一定要宽，面疙瘩下锅才浓稠适中不糊成浆糊。"),
                CookingStep(stepNumber: 3, title: "抖散下入面疙瘩与猪肝碎青菜煮透", detail: "沸水状态下抖散撒入面疙瘩边下边搅，中火煮 4 分钟至面疙瘩透明软烂，最后放入熟猪肝碎和青菜碎滚 1 分钟即可。", durationMinutes: 6, keyTip: "天冷或换季时喝一碗热乎乎的番茄猪肝疙瘩汤，暖胃又补铁！")
            ],
            ageAdaptationTip: "11-12月龄搅成小米粒大小细疙瘩；18月龄以上可淋入半个鸡蛋液升级番茄蛋花疙瘩汤。",
            storageAndSafetyTip: "面疙瘩下锅后必须煮足 4-5 分钟确认中心无生白粉芯。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r84",
                durationText: "00:15 分步演示",
                summaryTitle: "零大坨珍珠细面疙瘩搅法+番茄猪肝暖胃汤",
                bilibiliSearchKeyword: "宝宝辅食 番茄疙瘩汤做法",
                xiachufangSearchKeyword: "宝宝番茄猪肝疙瘩汤"
            )
        ),

        // MARK: 85. 鸡蛋西红柿青菜拌面 (12m+)
        Recipe(
            id: "r85",
            title: "国民经典番茄炒蛋青菜软拌面",
            subtitle: "1周岁解锁全蛋美味 · 滑嫩炒蛋配浓香茄汁百吃不厌",
            imageName: "r55",
            minMonth: 12,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "午晚餐皆宜家常主食",
            prepMinutes: 15,
            textureDescription: "软滑面条裹酸甜滑蛋茄汁",
            nutritionHighlights: ["全蛋优质蛋白", "番茄红素", "15分钟快手"],
            allergenTags: [.eggYolk, .eggWhite, .wheat, .tomato],
            ingredients: [
                IngredientItem(name: "宝宝无盐挂面或细面", amount: "35克", prepNote: "煮软捞出沥水", isMain: true),
                IngredientItem(name: "鸡蛋", amount: "1个", prepNote: "打散加1勺温水炒得更嫩滑", isMain: true),
                IngredientItem(name: "红熟番茄", amount: "80克", prepNote: "去皮切小丁", isMain: true),
                IngredientItem(name: "小油菜嫩叶", amount: "20克", prepNote: "煮面时顺便烫熟切碎", isMain: false)
            ],
            toolsNeeded: ["煮锅", "平底不粘锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "蛋液加温水滑炒成嫩蛋块盛出", detail: "鸡蛋打散调入 1 勺温开水，不粘锅薄油小火倒入蛋液，凝固即划散盛出，嫩滑不老。", durationMinutes: 3, keyTip: "蛋液加一勺温水是炒出云朵般嫩鸡蛋的小妙招。"),
                CookingStep(stepNumber: 2, title: "炒化番茄出红汁合入嫩蛋浇在软面上", detail: "原锅倒入去皮番茄丁压炒出浓红汁，加 50 毫升清水煮沸，倒回嫩鸡蛋翻匀，直接浇在煮软的青菜面条上拌匀即可。", durationMinutes: 8, keyTip: "1岁以上若全家同吃，先盛出宝宝这份原味版，再给大人锅里加盐。")
            ],
            ageAdaptationTip: "12-15月龄面条剪 3-4cm 段；18月龄以上整根软面练吸溜。",
            storageAndSafetyTip: "满 1 周岁且已确认全蛋不过敏即可放心享用。",
            videoTutorial: nil
        ),

        // MARK: 86. 三文鱼西兰花奶香通心粉 (12m+)
        Recipe(
            id: "r86",
            title: "三文鱼西兰花奶香小通心粉",
            subtitle: "1周岁解锁纯牛奶西式浓酱 · 空心小弯管宝宝超爱抓",
            imageName: "r29",
            minMonth: 12,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "周末西式风味午餐",
            prepMinutes: 20,
            textureDescription: "软弹小通心粉裹奶油浓汁",
            nutritionHighlights: ["深海DHA+乳钙", "趣味造型自主进食", "零奶油健康白酱"],
            allergenTags: [.fish, .wheat, .dairy],
            ingredients: [
                IngredientItem(name: "宝宝迷你空心通心粉（或螺旋面）", amount: "35克", prepNote: "提前煮10分钟至彻底软透无硬芯", isMain: true),
                IngredientItem(name: "无刺三文鱼肉", amount: "35克", prepNote: "柠檬去腥切小丁", isMain: true),
                IngredientItem(name: "纯牛奶", amount: "80毫升", prepNote: "1岁+用纯牛奶加极少许芝士代替厚重淡奶油", isMain: true),
                IngredientItem(name: "西兰花小朵", amount: "25克", prepNote: "焯熟切碎", isMain: false),
                IngredientItem(name: "低钠原制奶酪（可选）", amount: "5克", prepNote: "令奶汁更浓香挂面", isMain: false)
            ],
            toolsNeeded: ["煮锅", "不粘小平底锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "宽水煮透小通心粉并焯熟西兰花", detail: "通心粉沸水煮 10 分钟至掐开无白芯捞出；顺手焯熟西兰花切小碎朵。", durationMinutes: 10, keyTip: "意面类比中式挂面耐煮，一定要多煮几分钟到软弹好嚼。"),
                CookingStep(stepNumber: 2, title: "微油煎熟三文鱼丁冲入纯牛奶烩面", detail: "平底锅薄油小火将三文鱼丁煎至变色全熟，倒入 80 毫升纯牛奶和 5 克原制奶酪碎小火煮融，放入通心粉和西兰花翻拌 2 分钟至奶汁浓稠包裹每一颗通心粉即可。", durationMinutes: 6, keyTip: "用纯牛奶+一点原制奶酪做出零反式脂肪的宝宝健康白酱！")
            ],
            ageAdaptationTip: "12-15月龄将通心粉煮得更软烂；18月龄以上非常适合练习儿童叉子。",
            storageAndSafetyTip: "满 1 周岁且无乳蛋白与鱼类过敏的宝宝可以开始在辅食中适量使用纯牛奶烹饪。",
            videoTutorial: nil
        ),

        // MARK: 87. 牛肉萝卜清炖软烂汤饭 (12m+)
        Recipe(
            id: "r87",
            title: "清甜白萝卜炖嫩牛肉软饭",
            subtitle: "秋冬传统清炖滋补名菜 · 白萝卜吸饱肉香入口即化",
            imageName: "r19",
            minMonth: 12,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "秋冬暖身午餐正餐",
            prepMinutes: 45,
            textureDescription: "软烂酥香牛肉丁与透亮白萝卜配软饭",
            nutritionHighlights: ["高铁高锌", "秋冬顺气润燥", "全家共享"],
            allergenTags: [.beef],
            ingredients: [
                IngredientItem(name: "牛腩或牛里脊", amount: "45克", prepNote: "牛腩带微脂炖烂更香，切 0.8cm 嫩丁", isMain: true),
                IngredientItem(name: "白萝卜", amount: "60克", prepNote: "去厚皮切 0.8cm 小方丁", isMain: true),
                IngredientItem(name: "熟软米饭", amount: "75克", prepNote: "温热软饭", isMain: true),
                IngredientItem(name: "葱段与姜片", amount: "各1小段", prepNote: "清炖去腥，出锅挑出", isMain: false)
            ],
            toolsNeeded: ["高压锅或小炖锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "牛肉冷水焯水后加开水慢炖酥烂", detail: "牛肉丁冷水加姜片焯去血沫温水洗净，转入小炖锅加足量开水、葱姜小火炖 30 分钟（电压力锅 15 分钟）至一抿即烂。", durationMinutes: 30, keyTip: "切忌只煮几分钟就给宝宝吃，炖到筷子能轻松夹断才不塞牙！"),
                CookingStep(stepNumber: 2, title: "下入白萝卜丁再炖10分钟拌软饭", detail: "放入白萝卜小丁继续炖 10 分钟至白萝卜透明甘甜，挑去葱姜，连少许鲜肉汤浇拌在温热软米饭中即可。", durationMinutes: 12, keyTip: "白萝卜吸收牛肉油脂后清甜多汁，宝宝超级爱吃。")
            ],
            ageAdaptationTip: "12-15月龄牛肉丁切 0.5cm 压散；18-36月龄切 1cm 软烂肉块。",
            storageAndSafetyTip: "盛给宝宝的肉汤不要过多变成稀汤泡饭，保留少量鲜汁润饭即可。",
            videoTutorial: nil
        ),

        // MARK: 88. 鲜虾豆腐紫菜蛋花汤配软饭 (12m+)
        Recipe(
            id: "r88",
            title: "鲜虾嫩豆腐无盐紫菜蛋花汤",
            subtitle: "10分钟超高钙快手暖汤 · 干湿搭配再也不怕宝宝吃饭噎",
            imageName: "r17",
            minMonth: 12,
            maxMonth: 36,
            category: .ironProtein,
            mealTimeSuggestion: "正餐配菜暖胃汤",
            prepMinutes: 12,
            textureDescription: "清鲜滑嫩虾仁豆腐蛋花汤",
            nutritionHighlights: ["四重补钙富碘", "10分钟快手", "天然海鲜鲜"],
            allergenTags: [.shellfish, .soy, .eggYolk, .eggWhite],
            ingredients: [
                IngredientItem(name: "鲜虾仁", amount: "35克（约4只大虾）", prepNote: "去壳挑双虾线切小段", isMain: true),
                IngredientItem(name: "南豆腐", amount: "45克", prepNote: "切 0.8cm 小方丁", isMain: true),
                IngredientItem(name: "无盐头水免洗紫菜", amount: "2克（一小撮）", prepNote: "温水冲洗撕成极碎小片防粘嗓子", isMain: false),
                IngredientItem(name: "鸡蛋", amount: "1个", prepNote: "打散淋细腻蛋花", isMain: true),
                IngredientItem(name: "芝麻香油", amount: "2滴", prepNote: "关火滴入提香", isMain: false)
            ],
            toolsNeeded: ["小汤锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "水开下入嫩豆腐丁与极碎紫菜", detail: "300 毫升清水煮沸，放入嫩豆腐小丁和撕碎的头水紫菜小火煮 3 分钟出鲜。", durationMinutes: 5, keyTip: "紫菜务必撕成指甲盖一半大小的碎瓣，大片紫菜容易贴住宝宝喉咙！"),
                CookingStep(stepNumber: 2, title: "滑入鲜虾段煮红后淋入滑嫩蛋花", detail: "倒入鲜虾段煮 2 分钟变粉红，转微火画圈淋入鸡蛋液静置 5 秒推散成丝滑蛋花，关火滴 2 滴香油即可。", durationMinutes: 4, keyTip: "紫菜与鲜虾自带天然海味，1岁+一粒盐不加也鲜美无比。")
            ],
            ageAdaptationTip: "12-18月龄汤内豆腐虾仁捞出配软饭吃；2岁以上可端小汤碗学着慢慢喝汤。",
            storageAndSafetyTip: "本汤含海鲜、大豆及全蛋，请确认均已耐受。",
            videoTutorial: nil
        ),

        // MARK: 89. 香蕉燕麦无糖小松饼 (12m+)
        Recipe(
            id: "r89",
            title: "快手香蕉纯燕麦无糖小松饼",
            subtitle: "3样食材10分钟搞定营养早餐 · 零面粉零糖满屋焦香",
            imageName: "r21",
            minMonth: 12,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "工作日10分钟快手早餐",
            prepMinutes: 10,
            textureDescription: "松软湿润厚实迷你松饼",
            nutritionHighlights: ["10分钟快手", "全谷物粗粮", "零添加蔗糖"],
            allergenTags: [.eggYolk, .eggWhite],
            ingredients: [
                IngredientItem(name: "熟透甜香蕉", amount: "65克（约半根大香蕉）", prepNote: "压成细腻泥", isMain: true),
                IngredientItem(name: "鸡蛋", amount: "1个", prepNote: "全蛋打散增蓬松", isMain: true),
                IngredientItem(name: "纯即食燕麦片", amount: "35克", prepNote: "稍微打碎成燕麦粉口感更细软", isMain: true)
            ],
            toolsNeeded: ["辅食机或叉子", "平底不粘锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "三样食材一键搅成浓稠香蕉燕麦糊", detail: "熟香蕉、1 个全蛋和 35 克即食燕麦片一同入辅食机打 30 秒成细腻厚糊（若不用机器，香蕉压泥加蛋和碎燕麦静置 5 分钟亦可）。", durationMinutes: 3, keyTip: "只要 3 样家里常备食材，早上睡懒觉也能 10 分钟端上桌！"),
                CookingStep(stepNumber: 2, title: "平底锅免油小火慢烙两面金黄", detail: "不粘锅最小火预热，舀小勺摊成巴掌一半大小的迷你松饼，盖盖焖烙 1.5 分钟翻面再烙 1 分钟即松软出锅。", durationMinutes: 6, keyTip: "配一杯温牛奶和几颗切瓣蓝莓就是超赞幼儿早餐。")
            ],
            ageAdaptationTip: "12月龄以上整片手抓；1岁内对蛋清敏感者可改用 2 颗纯蛋黄制作。",
            storageAndSafetyTip: "火候务必开最小火，香蕉含天然果糖火大了表皮容易发黑。",
            videoTutorial: nil
        ),

        // MARK: 90. 猪肉莲藕胡萝卜手抓小肉饼 (12m+)
        Recipe(
            id: "r90",
            title: "脆甜莲藕鲜猪肉胡萝卜小肉饼",
            subtitle: "秋冬润肺中式经典藕饼 · 清脆嫩藕碎让肉饼爽口不腻",
            imageName: "r23",
            minMonth: 12,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "正餐手抓肉菜主菜",
            prepMinutes: 25,
            textureDescription: "外香里嫩带微脆清爽口感小肉饼",
            nutritionHighlights: ["秋冬润燥", "补铁瘦肉", "锻炼臼齿咀嚼"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "猪前腿瘦肉（夹心瘦肉）", amount: "70克", prepNote: "剁成细腻肉糜", isMain: true),
                IngredientItem(name: "嫩白莲藕", amount: "35克", prepNote: "去皮焯水1分钟剁成极细碎末", isMain: true),
                IngredientItem(name: "胡萝卜", amount: "15克", prepNote: "焯水切极细碎", isMain: false),
                IngredientItem(name: "玉米淀粉与葱姜水", amount: "8克 + 15毫升", prepNote: "锁汁黏合", isMain: false)
            ],
            toolsNeeded: ["平底不粘锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "莲藕焯水切细碎拌入多汁猪肉糜", detail: "猪肉糜分两次打入 15 毫升葱姜水上劲，加入焯水剁碎的嫩莲藕末、胡萝卜碎和 8 克玉米淀粉充分拌匀。", durationMinutes: 8, keyTip: "莲藕先焯水 1 分钟既去涩味又不会发黑，拌入肉饼清甜多汁！"),
                CookingStep(stepNumber: 2, title: "平底锅薄油水煎焖熟两面金黄", detail: "团成 0.8cm 厚迷你小圆饼，小火两面煎微黄后沿锅边淋两勺清水盖盖焖 4 分钟至中心全熟即可。", durationMinutes: 10, keyTip: "零蛋、零奶、零小麦、零海鲜，几乎适合所有 1 岁+宝宝！")
            ],
            ageAdaptationTip: "12-15月龄莲藕擦蓉剁极碎；18-36月龄留 0.2cm 微脆小藕粒锻炼磨牙。",
            storageAndSafetyTip: "选九孔脆藕或七孔粉藕皆可，12月龄初建议选更软糯的七孔粉藕。",
            videoTutorial: nil
        ),

        // MARK: 91. 番茄牛猪双拼肉酱彩蔬意面 (13m+, 含视频)
        Recipe(
            id: "r91",
            title: "意式番茄双肉酱彩蔬软意面",
            subtitle: "宝宝版零盐波隆那肉酱面 · 牛猪双拼多汁不柴浓香拉满",
            imageName: "r29",
            minMonth: 13,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "午晚餐人气大餐",
            prepMinutes: 28,
            textureDescription: "软弹短意面裹浓郁红亮肉酱",
            nutritionHighlights: ["血红素铁+维C", "牛猪双拼嫩多汁", "可批量做肉酱备餐"],
            allergenTags: [.beef, .wheat, .tomato],
            ingredients: [
                IngredientItem(name: "宝宝无盐意面（或剪短细意面）", amount: "40克", prepNote: "煮10分钟至中心无白芯", isMain: true),
                IngredientItem(name: "牛里脊末 + 猪瘦肉末", amount: "各25克", prepNote: "牛猪1:1双拼比纯牛肉肉酱香嫩一倍", isMain: true),
                IngredientItem(name: "自然红熟番茄", amount: "120克（约1大个）", prepNote: "烫水剥皮切细丁", isMain: true),
                IngredientItem(name: "胡萝卜碎 + 洋葱碎", amount: "各15克", prepNote: "切极细末慢炒出天然意式底香", isMain: false),
                IngredientItem(name: "牛油果油或橄榄油", amount: "5毫升", prepNote: "慢炒蔬肉底料", isMain: false)
            ],
            toolsNeeded: ["煮锅", "不粘小炖锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "慢炒洋葱胡萝卜激出甘甜底味", detail: "不粘锅放橄榄油小火把洋葱末和胡萝卜末耐心炒软出甜香，倒入牛猪双拼肉末迅速划散炒至变色。", durationMinutes: 6, keyTip: "纯牛肉末略柴，加一半猪瘦肉末油脂平衡，浓香顺滑！"),
                CookingStep(stepNumber: 2, title: "倒入去皮番茄小火熬成浓稠红肉酱", detail: "倒入去皮番茄丁压炒出汁，加 100 毫升清水盖盖最小火慢熬 12 分钟至汤汁收浓成诱人红亮肉酱。", durationMinutes: 14, keyTip: "一次可多熬 3 份肉酱分装冷冻，平时煮好面一拌就开饭！"),
                CookingStep(stepNumber: 3, title: "与煮软意面翻拌挂酱出盘", detail: "将煮透的宝宝短意面倒入肉酱锅中翻拌 1 分钟让每根面条裹满酸甜肉酱即可。", durationMinutes: 3, keyTip: "点缀两朵焯熟小西兰花，像儿童餐厅高颜值大餐！")
            ],
            ageAdaptationTip: "13-18月龄用短意面或蝴蝶面；2岁以上可换正常细意面练卷叉。",
            storageAndSafetyTip: "自制零盐零添加番茄肉酱远比市售高糖高钠番茄酱健康。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r91",
                durationText: "00:15 分步演示",
                summaryTitle: "牛猪双拼不柴+洋葱番茄慢熬零盐意式肉酱面",
                bilibiliSearchKeyword: "宝宝辅食 番茄肉酱意面",
                xiachufangSearchKeyword: "宝宝番茄牛肉酱意面"
            )
        ),

        // MARK: 92. 鲜嫩鳕鱼豆腐白菜锅仔饭 (13m+)
        Recipe(
            id: "r92",
            title: "暖心银鳕鱼白菜豆腐砂锅软饭",
            subtitle: "冬日清淡鲜甜一锅端 · 白菜帮炖出清汤润泽软饭",
            imageName: "r57",
            minMonth: 13,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "秋冬暖胃晚餐",
            prepMinutes: 25,
            textureDescription: "清甜鲜汤润软饭配嫩鱼豆腐",
            nutritionHighlights: ["深海DHA", "高钙润燥", "清淡不上火"],
            allergenTags: [.fish, .soy],
            ingredients: [
                IngredientItem(name: "银鳕鱼或真鳕鱼肉", amount: "40克", prepNote: "柠檬去腥切小块查刺", isMain: true),
                IngredientItem(name: "大白菜嫩叶", amount: "45克", prepNote: "洗净切细丝", isMain: true),
                IngredientItem(name: "南豆腐", amount: "40克", prepNote: "切 0.8cm 小块", isMain: true),
                IngredientItem(name: "软米饭", amount: "85克", prepNote: "温热软饭", isMain: true)
            ],
            toolsNeeded: ["小砂锅或奶锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "白菜丝微油煸软加清水熬甜汤", detail: "小砂锅刷薄油小火将大白菜细丝煸软，加 150 毫升清水和嫩豆腐块中火炖 6 分钟至白菜透明鲜甜。", durationMinutes: 8, keyTip: "大白菜炖透后汤色乳白清甜。"),
                CookingStep(stepNumber: 2, title: "铺入鳕鱼块煮熟拌软米饭", detail: "放入鳕鱼块加盖中火焖煮 4 分钟全熟，最后拌入温热软米饭微焖 1 分钟即可端锅享食。", durationMinutes: 6, keyTip: "感冒初愈或清淡饮食日特别适合这道温和暖锅饭。")
            ],
            ageAdaptationTip: "13-16月龄白菜切极碎；18-36月龄切小片锻炼咀嚼。",
            storageAndSafetyTip: "砂锅保温强，喂前盛入宝宝凉温餐碗试温。",
            videoTutorial: nil
        ),

        // MARK: 93. 黄金滑蛋包软饭 (13m+)
        Recipe(
            id: "r93",
            title: "童趣黄金嫩滑蛋包彩蔬软饭",
            subtitle: "把不爱吃的蔬菜藏进番茄饭 · 盖上柔软金黄蛋被子",
            imageName: "r63",
            minMonth: 13,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "周末仪式感午餐",
            prepMinutes: 18,
            textureDescription: "软润茄汁彩蔬饭裹柔嫩蛋皮",
            nutritionHighlights: ["高颜值治挑食", "全蛋优质蛋白", "彩蔬均衡"],
            allergenTags: [.eggYolk, .eggWhite, .tomato],
            ingredients: [
                IngredientItem(name: "温热软米饭", amount: "80克", prepNote: "松软不粘块", isMain: true),
                IngredientItem(name: "鸡蛋", amount: "1个", prepNote: "加1勺水淀粉打匀摊蛋皮不易破且极柔嫩", isMain: true),
                IngredientItem(name: "去皮红番茄丁", amount: "50克", prepNote: "炒出红汁裹米饭", isMain: true),
                IngredientItem(name: "熟鸡肉末 + 豌豆胡萝卜碎", amount: "各20克", prepNote: "提前焯熟切碎", isMain: false)
            ],
            toolsNeeded: ["平底不粘锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "炒出酸甜彩蔬番茄软饭塑成小椭圆", detail: "薄油小火将去皮番茄丁炒化，放入熟鸡肉末、胡萝卜豌豆碎和软米饭翻拌均匀，盛在盘中整成可爱的椭圆形小山丘。", durationMinutes: 7, keyTip: "用自制去皮番茄沙代替市售含糖番茄酱更健康！"),
                CookingStep(stepNumber: 2, title: "小火摊柔软金黄滑蛋皮盖在饭上", detail: "鸡蛋加 1 勺稀水淀粉打匀，平底锅薄刷油开最小火倒入蛋液轻晃成圆蛋皮，刚刚凝固全熟即滑出盖在番茄饭上，切成宝宝好挖的小块即可。", durationMinutes: 4, keyTip: "蛋液里加一勺稀水淀粉，蛋皮像丝绸一样柔嫩不断裂！")
            ],
            ageAdaptationTip: "13-18月龄用勺切小块方便挖食；2岁以上可画上可爱笑脸造型激发食欲。",
            storageAndSafetyTip: "给婴幼儿做蛋包饭务必将蛋液 100% 煎熟凝固，切忌做成半生流心蛋！",
            videoTutorial: nil
        ),

        // MARK: 94. 鲜虾滑丝瓜菌菇暖胃汤面 (13m+, 含视频)
        Recipe(
            id: "r94",
            title: "手打鲜虾滑丝瓜菌菇汤面",
            subtitle: "弹嫩妈妈牌手打虾滑 · 丝瓜海鲜菇清甜鲜美一碗光盘",
            imageName: "r28",
            minMonth: 13,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "午晚餐暖心汤面",
            prepMinutes: 22,
            textureDescription: "Q弹嫩虾滑配软滑细面与嫩丝瓜",
            nutritionHighlights: ["高钙高蛋白", "零添加手打虾滑", "菌菇清甜"],
            allergenTags: [.shellfish, .wheat],
            ingredients: [
                IngredientItem(name: "鲜活大虾仁", amount: "60克（约7只）", prepNote: "挑净双虾线剁成黏弹虾滑", isMain: true),
                IngredientItem(name: "嫩丝瓜", amount: "45克", prepNote: "削皮切 0.6cm 小嫩丁", isMain: true),
                IngredientItem(name: "白玉菇或海鲜菇", amount: "20克", prepNote: "焯水1分钟切细小段", isMain: false),
                IngredientItem(name: "宝宝细面条", amount: "35克", prepNote: "折适口长度", isMain: true),
                IngredientItem(name: "玉米淀粉", amount: "5克", prepNote: "加1勺清水顺时针搅打虾滑上劲", isMain: false)
            ],
            toolsNeeded: ["小煮锅", "小圆勺"],
            steps: [
                CookingStep(stepNumber: 1, title: "手剁鲜虾仁加淀粉搅打成Q弹虾滑", detail: "虾仁用刀背拍松再剁碎，加 5 克玉米淀粉和 1 小勺清水顺时针快速搅打 1 分钟至发黏抱团。", durationMinutes: 5, keyTip: "用刀背先拍再剁，虾滑比机器打得更有弹性惊喜感！"),
                CookingStep(stepNumber: 2, title: "丝瓜菌菇煮出清甜汤底下面条", detail: "锅中薄油轻炒丝瓜丁和菌菇碎 1 分钟，冲入 300 毫升开水煮沸，下入宝宝面条中火煮 4 分钟。", durationMinutes: 6, keyTip: "菌菇+丝瓜炒一下再冲开水，汤头瞬间变奶白清甜。"),
                CookingStep(stepNumber: 3, title: "微沸状态舀入迷你虾滑煮至变粉浮起", detail: "转小火用蘸水小勺挖花生米大小虾滑下入锅中，中火再煮 2-3 分钟至虾滑全部变粉红浮起全熟即可。", durationMinutes: 4, keyTip: "13-18月龄虾滑挖小一点（约1.5cm），方便宝宝一口嚼碎。")
            ],
            ageAdaptationTip: "13-18月龄虾滑挖迷你小颗；2岁以上可与全家同煮火锅虾滑面。",
            storageAndSafetyTip: "鲜虾务必挑净背腹两条虾线减少土腥味。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r94",
                durationText: "00:15 分步演示",
                summaryTitle: "零添加手打弹嫩鲜虾滑+奶白丝瓜菌菇汤面做法",
                bilibiliSearchKeyword: "宝宝辅食 鲜虾滑丝瓜面",
                xiachufangSearchKeyword: "宝宝鲜虾滑汤面"
            )
        ),

        // MARK: 95. 苹果汁无糖照烧嫩鸡腿焖饭 (14m+)
        Recipe(
            id: "r95",
            title: "鲜苹果汁无糖照烧滑鸡盖饭",
            subtitle: "鲜榨苹果汁替代白砂糖 · 琥珀光泽嫩鸡腿丁香到舔盘",
            imageName: "r30",
            minMonth: 14,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "午晚餐人气能量正餐",
            prepMinutes: 22,
            textureDescription: "裹满果香微甜琥珀汁的嫩鸡腿丁配软饭",
            nutritionHighlights: ["纯果汁零蔗糖", "嫩滑高蛋白", "宝宝版照烧饭"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "去骨去皮鲜鸡琵琶腿肉", amount: "65克", prepNote: "切 0.8cm 适口嫩丁", isMain: true),
                IngredientItem(name: "新鲜甜苹果（擦汁）", amount: "50克（挤出约35ml苹果汁）", prepNote: "天然果糖替代照烧酱里的白糖和蜂蜜", isMain: true),
                IngredientItem(name: "焯熟西兰花与胡萝卜片", amount: "35克", prepNote: "配菜均衡", isMain: false),
                IngredientItem(name: "软米饭", amount: "85克", prepNote: "温热软饭", isMain: true)
            ],
            toolsNeeded: ["平底不粘锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "鸡腿丁小火慢煎出微黄焦香", detail: "鸡腿丁用少许葱姜水抓匀去腥，不粘锅薄刷油小火煎 3 分钟至表面微金黄锁住肉汁。", durationMinutes: 5, keyTip: "不用鸡胸用鸡腿肉，香嫩多汁绝不塞牙！"),
                CookingStep(stepNumber: 2, title: "倒入鲜榨苹果汁小火收出琥珀亮汁", detail: "倒入 35 毫升鲜榨苹果汁和 30 毫升清水（若宝宝不过敏大豆可滴 3 滴无添加低钠酱油，不加亦可），加盖小火焖 5 分钟后开盖大火收浓汤汁，浇在软米饭和时蔬上即可。", durationMinutes: 8, keyTip: "苹果汁浓缩后自带迷人果香光泽，零蔗糖也能做出餐厅级儿童照烧鸡腿饭！")
            ],
            ageAdaptationTip: "14-18月龄鸡腿切 0.6cm 小丁；2岁以上可切小条让宝宝叉着吃。",
            storageAndSafetyTip: "默认无大豆酱油配方，大豆过敏宝宝也完全安心。",
            videoTutorial: nil
        ),

        // MARK: 96. 红豆沙铁棍山药小软饼 (14m+)
        Recipe(
            id: "r96",
            title: "自制低糖红豆沙铁棍山药饼",
            subtitle: "外糯里甜中式传统点心 · 绵沙自熬红豆馅零猪油零蔗糖",
            imageName: "r26",
            minMonth: 14,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "下午茶中式点心或早餐",
            prepMinutes: 25,
            textureDescription: "外皮微焦糯软、内馅绵沙清甜小圆饼",
            nutritionHighlights: ["健脾补血红豆", "零蔗糖无猪油", "中式传统糕点"],
            allergenTags: [.yam, .wheat],
            ingredients: [
                IngredientItem(name: "熟铁棍山药泥", amount: "80克", prepNote: "蒸熟压成细腻干爽泥", isMain: true),
                IngredientItem(name: "普通面粉（或糯米粉少量）", amount: "25克", prepNote: "2岁内建议用中筋面粉或低筋面粉防糯米难消化", isMain: true),
                IngredientItem(name: "自制红枣红豆沙馅", amount: "30克", prepNote: "红豆煮烂加2颗去皮红枣压泥，零白糖", isMain: true)
            ],
            toolsNeeded: ["蒸锅", "平底不粘锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "熟山药泥与面粉揉成不粘手软团", detail: "80 克熟山药泥加入 25 克面粉揉成柔软光滑面团，均分成 4 小剂子。", durationMinutes: 6, keyTip: "用普通面粉替代糯米粉，既有软糯口感又不会像汤圆那样难消化粘牙。"),
                CookingStep(stepNumber: 2, title: "包入自制红枣豆沙压扁小火烙熟", detail: "面剂压扁包入一小勺自制红枣红豆沙收口压成小圆饼，平底锅薄刷油最小火两面各烙 3 分钟至金黄鼓起即可。", durationMinutes: 8, keyTip: "咬开满满清甜红豆沙，完美替代外面高糖高油的小点心。")
            ],
            ageAdaptationTip: "14-18月龄掰成两半吃；2岁以上整块手拿着配豆浆或牛奶。",
            storageAndSafetyTip: "市售袋装红豆沙含大量白砂糖与氢化植物油，强烈建议用电饭煲自煮红豆+红枣压泥。",
            videoTutorial: nil
        ),

        // MARK: 97. 牛肉彩蔬海苔紫菜包饭卷 (15m+)
        Recipe(
            id: "r97",
            title: "嫩牛肉彩蔬海苔迷你紫菜卷",
            subtitle: "野餐外出高颜值神器 · 一口一卷有肉有蛋有菜有主食",
            imageName: "r27",
            minMonth: 15,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "郊游便当或周末趣味正餐",
            prepMinutes: 25,
            textureDescription: "一口大小软糯紧实迷你海苔饭卷",
            nutritionHighlights: ["四类营养一卷全含", "高颜值便当", "海苔富碘补钙"],
            allergenTags: [.beef, .eggYolk, .eggWhite, .sesame],
            ingredients: [
                IngredientItem(name: "温热软米饭", amount: "90克", prepNote: "拌3滴香油和少许熟白芝麻增香防粘", isMain: true),
                IngredientItem(name: "熟嫩牛里脊细末", amount: "30克", prepNote: "提前炒熟炖嫩", isMain: true),
                IngredientItem(name: "熟鸡蛋薄皮细条", amount: "半个蛋", prepNote: "切细长条", isMain: false),
                IngredientItem(name: "焯软胡萝卜细条 + 黄瓜嫩条", amount: "各15克", prepNote: "胡萝卜务必提前焯软方便宝宝咬断", isMain: false),
                IngredientItem(name: "婴幼儿原味无盐寿司海苔片", amount: "1大片", prepNote: "薄脆易咬断的头水宝宝海苔", isMain: true)
            ],
            toolsNeeded: ["竹帘或保鲜膜", "沾水快刀"],
            steps: [
                CookingStep(stepNumber: 1, title: "海苔薄铺温热芝麻软米饭", detail: "铺一张保鲜膜放上宝宝无盐海苔片（若海苔较大可裁半做迷你细卷），均匀薄铺一层拌了香油的温热软米饭，顶端留 1.5cm 空白边。", durationMinutes: 5, keyTip: "米饭一定要铺得薄而匀，卷出来才细巧适合宝宝一口咬下。"),
                CookingStep(stepNumber: 2, title: "码入牛肉蛋条彩蔬卷紧切小块", detail: "码入嫩牛肉末、鸡蛋条、焯软胡萝卜条和去籽黄瓜条，借助保鲜膜卷紧，刀刃蘸温水切成 1.5cm 厚的迷你小卷即可。", durationMinutes: 6, keyTip: "务必选用一抿就化、薄脆易嚼断的婴幼儿海苔，避免普通厚韧寿司海苔卡喉！")
            ],
            ageAdaptationTip: "15-18月龄切成 1.2cm 薄小卷；2岁以上可让宝宝帮忙摆食材体验亲子乐趣。",
            storageAndSafetyTip: "海苔吸潮后会变韧不易咬断，建议卷好后趁鲜食用。",
            videoTutorial: nil
        ),

        // MARK: 98. 鲜肉冬瓜玉米营养小笼包 (15m+)
        Recipe(
            id: "r98",
            title: "鲜肉冬瓜甜玉米一口小笼包",
            subtitle: "汁水丰盈不油腻 · 宣软发酵薄皮包裹鲜甜蔬菜肉馅",
            imageName: "r22",
            minMonth: 15,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "营养早餐或早茶点心",
            prepMinutes: 45,
            textureDescription: "宣软薄皮一口多汁小包子",
            nutritionHighlights: ["发面好消化", "冬瓜锁汁不油腻", "可批量冷冻备餐"],
            allergenTags: [.wheat],
            ingredients: [
                IngredientItem(name: "中筋面粉 + 干酵母 + 温水", amount: "100克 + 1克 + 55毫升", prepNote: "揉成柔软光滑发酵面团", isMain: true),
                IngredientItem(name: "猪前腿瘦肉馅", amount: "70克", prepNote: "打入15ml葱姜水上劲", isMain: true),
                IngredientItem(name: "嫩冬瓜碎 + 去衣甜玉米碎 + 胡萝卜碎", amount: "各20克", prepNote: "冬瓜切极细碎挤去少许生水防破皮", isMain: false),
                IngredientItem(name: "核桃油或香油", amount: "5滴", prepNote: "锁住菜肉水分", isMain: false)
            ],
            toolsNeeded: ["揉面垫", "擀面杖", "蒸锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "调鲜甜多汁冬瓜玉米肉馅", detail: "猪肉馅顺时针打入葱姜水，拌入挤去多余水分的嫩冬瓜碎、去衣玉米碎、胡萝卜碎和几滴香油拌匀。", durationMinutes: 8, keyTip: "冬瓜碎蒸熟后化出清甜汁水，让小包子一口爆汁又清淡不腻！"),
                CookingStep(stepNumber: 2, title: "面团分迷你小剂包小笼包醒发蒸熟", detail: "揉光滑的面团分成 12 个约 12 克的小剂子擀薄包入馅料，放温水锅上二次醒发 20 分钟至轻盈饱满，大火蒸 12 分钟关火焖 3 分钟即成。", durationMinutes: 35, keyTip: "一次做一屉，吃不完放凉冷冻，平时早上蒸 6 分钟全家都能吃！")
            ],
            ageAdaptationTip: "15-18月龄撕开吹散热气防烫嘴；2岁以上自己拿着迷你小笼包大口啃。",
            storageAndSafetyTip: "冬瓜玉米肉馅蒸好后内部汁水极烫，务必掰开吹凉试温再给宝宝吃。",
            videoTutorial: nil
        ),

        // MARK: 99. 奶香南瓜海鲜焗软饭 (16m+)
        Recipe(
            id: "r99",
            title: "金黄南瓜银鳕鱼鲜虾奶香焗饭",
            subtitle: "餐厅级宝宝海鲜焗饭 · 绵密南瓜白酱配微融原制奶酪",
            imageName: "r30",
            minMonth: 16,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "周末仪式感丰盛午餐",
            prepMinutes: 25,
            textureDescription: "金黄浓郁奶香微拉丝海鲜焗软饭",
            nutritionHighlights: ["深海DHA+双钙", "无奶油健康金酱", "宝宝超爱拉丝感"],
            allergenTags: [.fish, .shellfish, .dairy],
            ingredients: [
                IngredientItem(name: "熟软米饭", amount: "90克", prepNote: "温热软饭", isMain: true),
                IngredientItem(name: "无刺银鳕鱼 + 鲜虾仁", amount: "各25克", prepNote: "去腥切小丁焯熟沥干", isMain: true),
                IngredientItem(name: "熟南瓜泥 + 纯牛奶", amount: "45克 + 50毫升", prepNote: "混合成金黄丝滑南瓜奶酱", isMain: true),
                IngredientItem(name: "低钠原制马苏里拉奶酪碎", amount: "10克", prepNote: "铺面微融增香补钙", isMain: false)
            ],
            toolsNeeded: ["烤碗", "烤箱或空气炸锅（无烤箱可小锅加盖焖融奶酪）"],
            steps: [
                CookingStep(stepNumber: 1, title: "南瓜泥与纯牛奶调金酱拌海鲜软饭", detail: "熟南瓜泥加 50 毫升纯牛奶小火搅煮至顺滑金黄浓酱，倒入温热软米饭、焯熟的鳕鱼丁、鲜虾丁和少许熟西兰花碎拌匀装入耐高温小烤碗。", durationMinutes: 10, keyTip: "用南瓜泥配纯牛奶做底酱，金黄诱人且告别高脂淡奶油！"),
                CookingStep(stepNumber: 2, title: "撒低钠原制奶酪碎烘烤至微融金黄", detail: "表面均匀撒 10 克低钠原制马苏里拉奶酪碎，烤箱 180℃ 烤 8 分钟（或空气炸锅 175℃ 6 分钟）至奶酪融化微金黄即可。", durationMinutes: 8, keyTip: "奶酪微融拉丝时孩子眼睛都会发亮，连吃两大碗！")
            ],
            ageAdaptationTip: "16-24月龄奶酪不要烤焦变硬，微融柔滑最好嚼；2岁以上可加点甜玉米粒。",
            storageAndSafetyTip: "烤碗出炉极烫，务必小心端取并挖进凉温餐碗吹凉再喂。",
            videoTutorial: nil
        ),

        // MARK: 100. 板栗滑鸡胡萝卜电饭煲焖饭 (18m+, 含视频)
        Recipe(
            id: "r100",
            title: "秋日板栗滑鸡胡萝卜电饭煲焖饭",
            subtitle: "电饭煲一锅出收官王牌 · 粉糯板栗配多汁滑鸡全家光盘",
            imageName: "r30",
            minMonth: 18,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "全家共享省心午晚餐",
            prepMinutes: 40,
            textureDescription: "油润喷香软糯颗粒焖饭",
            nutritionHighlights: ["一锅出超省心", "健脾板栗+嫩鸡腿", "全家同吃"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "大米", amount: "65克", prepNote: "洗净提前浸泡20分钟", isMain: true),
                IngredientItem(name: "去骨去皮鲜鸡腿肉", amount: "60克", prepNote: "切 0.8cm 嫩丁，葱姜水与油抓腌10分钟", isMain: true),
                IngredientItem(name: "去皮生板栗仁（或熟栗仁）", amount: "35克（约4-5颗）", prepNote: "务必切成 0.5cm 小碎块防整颗呛噎", isMain: true),
                IngredientItem(name: "胡萝卜丁 + 鲜香菇丁", amount: "各20克", prepNote: "切小丁增甜提鲜", isMain: false)
            ],
            toolsNeeded: ["电饭煲", "小平底锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "煸炒鸡腿丁香菇胡萝卜激发复合香气", detail: "平底锅刷薄油小火先炒香香菇丁和胡萝卜丁，倒入腌嫩的鸡腿肉丁滑炒至表面刚刚变白即关火（满18月龄若大豆不过敏可滴3滴低钠无添加宝宝酱油）。", durationMinutes: 5, keyTip: "鸡腿丁简单滑炒一下锁住鲜汁，电饭煲焖完滑嫩得像蒸鸡！"),
                CookingStep(stepNumber: 2, title: "切碎板栗铺满生米按标准煮饭键", detail: "浸泡好的大米入电饭煲加 1.3 倍清水，将切小块的板栗仁和炒好的滑鸡时蔬连汤汁平铺在米面之上，按下标准煮饭键。", durationMinutes: 25, keyTip: "生板栗仁一定要切碎成小块，既易焖粉糯又彻底杜绝整颗呛咳风险！"),
                CookingStep(stepNumber: 3, title: "跳保温后再焖8分钟彻底翻拌出锅", detail: "煮饭完成后再虚焖 8 分钟，开盖把软糯粉甜的板栗、滑鸡与喷香米饭彻底翻拌均匀即可开饭！", durationMinutes: 8, keyTip: "先盛出宝宝的一碗原味版，锅里剩下的加点葱花蚝油就是爸妈的超香煲仔饭！")
            ],
            ageAdaptationTip: "18-24月龄将板栗压得偏粉碎；2-3岁切 0.6cm 软糯板栗小块自主勺食。",
            storageAndSafetyTip: "默认零八大过敏原配方，周末带娃没空炒菜时的满分一锅端正餐！",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r100",
                durationText: "00:15 分步演示",
                summaryTitle: "电饭煲一锅出！粉糯板栗滑鸡全家共享焖饭做法",
                bilibiliSearchKeyword: "宝宝辅食 板栗鸡肉焖饭",
                xiachufangSearchKeyword: "宝宝电饭煲板栗鸡肉焖饭"
            )
        )
    ]
}
