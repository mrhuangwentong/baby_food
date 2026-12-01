import Foundation

extension RecipeDatabase {
    static let extra6To8mRecipes: [Recipe] = [
        // MARK: 31. 翡翠甜豌豆细腻泥 (6m+)
        Recipe(
            id: "r31",
            title: "翡翠嫩甜豌豆细腻泥",
            subtitle: "自带清甜青草香 · 富含植物蛋白与膳食纤维防便秘",
            imageName: "r31",
            minMonth: 6,
            maxMonth: 11,
            category: .puree,
            mealTimeSuggestion: "午餐拌高铁米粉或单吃",
            prepMinutes: 18,
            textureDescription: "无皮丝滑翡翠泥糊状",
            nutritionHighlights: ["膳食纤维润肠", "植物蛋白", "清甜不涩"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "新鲜甜豌豆粒", amount: "40克", prepNote: "洗净煮熟后务必剥去外层透明豆衣或过细筛", isMain: true),
                IngredientItem(name: "温开水（或母乳）", amount: "20-25毫升", prepNote: "调节细腻顺滑度", isMain: false)
            ],
            toolsNeeded: ["小煮锅", "辅食机", "细目不锈钢滤网"],
            steps: [
                CookingStep(stepNumber: 1, title: "宽水煮软嫩豌豆粒", detail: "锅中水开后下入新鲜豌豆粒，中火煮 8-10 分钟至手指轻捏一压即成泥，捞出沥水。", durationMinutes: 10, keyTip: "现剥鲜豌豆最清甜；若用冷冻青豆需多煮 2 分钟至彻底软烂。"),
                CookingStep(stepNumber: 2, title: "打泥并过细筛去除豆皮", detail: "将熟豌豆加 20 毫升温开水放入辅食机搅打 40 秒，随后用勺背按压通过细目滤网，滤除小月龄不易消化的豌豆外皮即可。", durationMinutes: 5, keyTip: "过筛后质地像丝绒奶油，6月龄吞咽毫无负担。")
            ],
            ageAdaptationTip: "6-7月龄必须过筛去皮；9月龄以上可将煮烂的豌豆轻压破皮直接练手指捏取。",
            storageAndSafetyTip: "豌豆属易产气豆类，首次添加从 1-2 小勺开始，避免傍晚过量喂食引起夜间胀气。",
            videoTutorial: nil
        ),

        // MARK: 32. 嫩绿西兰花高铁米糊 (6m+)
        Recipe(
            id: "r32",
            title: "嫩绿西兰花高铁米糊",
            subtitle: "维C之王助铁吸收 · 仅取花蕾零粗纤维",
            imageName: "r32",
            minMonth: 6,
            maxMonth: 11,
            category: .puree,
            mealTimeSuggestion: "上午或午餐辅食",
            prepMinutes: 12,
            textureDescription: "顺滑微绿细腻米糊状",
            nutritionHighlights: ["高维C促铁吸收", "零粗纤维", "温和绿叶菜"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "西兰花顶端嫩花蕾", amount: "25克", prepNote: "淡盐水浸泡10分钟洗净，仅剪取顶部绿色花蕾", isMain: true),
                IngredientItem(name: "婴儿强化铁米粉", amount: "10克", prepNote: "温水调匀", isMain: true),
                IngredientItem(name: "45℃温开水", amount: "50毫升", prepNote: "冲调米粉与搅打菜泥用", isMain: false)
            ],
            toolsNeeded: ["小煮锅", "辅食机或研磨碗"],
            steps: [
                CookingStep(stepNumber: 1, title: "西兰花焯煮至软烂", detail: "水开后放入西兰花小朵煮 3-4 分钟至软烂捞出，用剪刀仅剪下顶端深绿色柔软花珠，舍去硬茎。", durationMinutes: 5, keyTip: "水煮 3 分钟可有效去除农药残留与生菜味。"),
                CookingStep(stepNumber: 2, title: "打泥拌入冲好的高铁米粉", detail: "花蕾加少许温水打成细腻翠绿菜泥，直接拌入 45℃ 温水调好的高铁米粉糊中搅匀即可。", durationMinutes: 3, keyTip: "维C能将米粉中的铁吸收率大幅提升，是最经典的6月龄绿菜搭配。")
            ],
            ageAdaptationTip: "6月龄打成无颗粒菜泥；8月龄以上直接刀切花蕾碎拌粥煮面。",
            storageAndSafetyTip: "绿叶蔬菜泥建议现做现吃，不建议隔夜冷藏反复加热，避免亚硝酸盐升高。",
            videoTutorial: nil
        ),

        // MARK: 33. 香甜红薯奶香泥 (6m+)
        Recipe(
            id: "r33",
            title: "蜜甜红薯温润奶香泥",
            subtitle: "自带烤薯香甜 · 富含胡萝卜素与果胶通便润肠",
            imageName: "r33",
            minMonth: 6,
            maxMonth: 14,
            category: .puree,
            mealTimeSuggestion: "下午加餐或午餐辅食",
            prepMinutes: 20,
            textureDescription: "金黄绵密细腻泥糊",
            nutritionHighlights: ["润肠防便秘", "天然蜜甜", "温和好吸收"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "红心蜜薯（如烟薯25号）", amount: "45克", prepNote: "削去厚皮及皮下白筋，切 0.5cm 薄片", isMain: true),
                IngredientItem(name: "温开水（或母乳/配方奶）", amount: "20-30毫升", prepNote: "牛奶过敏宝宝直接用温开水或母乳", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "研磨碗或辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "去筋切片大火蒸熟", detail: "红薯去皮切薄片铺入蒸碗，水开后大火蒸 15 分钟至筷子一戳即化。", durationMinutes: 15, keyTip: "削皮时稍微多削掉 1 毫米把皮下筋络去掉，打出的红薯泥丝滑无粗丝。"),
                CookingStep(stepNumber: 2, title: "加温水研磨至顺滑酸奶状", detail: "趁热压泥或入辅食机，少量多次加入温开水或母乳调成顺滑不噎口的稀稠泥糊。", durationMinutes: 3, keyTip: "红薯淀粉偏干，切忌调得太稠粘住宝宝上颚。")
            ],
            ageAdaptationTip: "6-7月龄调成稀糊状；9月龄以上直接蒸成手指红薯条抓握吃。",
            storageAndSafetyTip: "红薯富含膳食纤维能改善便秘，但单次不宜过量以免胀气反酸。",
            videoTutorial: nil
        ),

        // MARK: 34. 细嫩鸡胸肉补铁泥 (6m+, 含视频)
        Recipe(
            id: "r34",
            title: "细嫩滑爽鸡胸肉泥",
            subtitle: "低脂高蛋白低敏白肉 · 嫩滑如慕斯不发柴秘诀",
            imageName: "r34",
            minMonth: 6,
            maxMonth: 12,
            category: .ironProtein,
            mealTimeSuggestion: "午餐拌米粉或南瓜泥",
            prepMinutes: 22,
            textureDescription: "雪白细腻无渣肉泥",
            nutritionHighlights: ["优质低脂蛋白", "温和低敏", "好消化吸收"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "新鲜鸡小胸（鸡里脊）", amount: "30克", prepNote: "抽去中间白色细筋，逆纹切小丁", isMain: true),
                IngredientItem(name: "生姜", amount: "1薄片", prepNote: "焯水去腥，打泥前取出", isMain: false),
                IngredientItem(name: "温开水或温鸡汤", amount: "30毫升", prepNote: "充足水量防鸡肉泥发干", isMain: false)
            ],
            toolsNeeded: ["小煮锅", "蒸锅", "辅食料理机"],
            steps: [
                CookingStep(stepNumber: 1, title: "抽筋切小丁冷水焯水", detail: "鸡小胸抽出中间白筋，逆着纹理切成 1cm 小丁，冷水加 1 片姜煮沸撇沫，立刻捞出用温水洗净。", durationMinutes: 6, keyTip: "鸡小胸比普通大块鸡胸肉嫩一倍，做宝宝肉泥首选！"),
                CookingStep(stepNumber: 2, title: "隔水蒸8分钟锁嫩", detail: "小碗加少量温水放鸡丁，水开大火蒸 8-10 分钟至刚熟透即关火，切忌久煮变柴。", durationMinutes: 9, keyTip: "蒸制时间不超过10分钟，肉汁充盈不干硬。"),
                CookingStep(stepNumber: 3, title: "加温水高速打成雪白肉慕斯", detail: "连碗底清汤加 25-30 毫升温水高速搅打 1 分钟至细腻无颗粒，可拌入胡萝卜泥或高铁米粉喂食。", durationMinutes: 3, keyTip: "初次尝试可分装入 15g 辅食格冷冻 5 天。")
            ],
            ageAdaptationTip: "6-7月龄打成细腻奶油泥；8-9月龄剁成细肉绒煮青菜鸡肉面。",
            storageAndSafetyTip: "鸡肉属白肉极低敏，适合作为宝宝尝试红肉（猪肉）之后的第二种肉类蛋白。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r34",
                durationText: "00:15 分步演示",
                summaryTitle: "鸡小胸抽筋蒸打、嫩滑不柴鸡肉泥3步法",
                bilibiliSearchKeyword: "宝宝辅食 鸡肉泥怎么做细腻",
                xiachufangSearchKeyword: "6个月宝宝鸡肉泥"
            )
        ),

        // MARK: 35. 清润雪梨百合泥 (6m+)
        Recipe(
            id: "r35",
            title: "清润冰糖心雪梨百合泥",
            subtitle: "秋冬干燥润肺解燥 · 蒸熟果泥温和不寒凉",
            imageName: "r05",
            minMonth: 6,
            maxMonth: 18,
            category: .puree,
            mealTimeSuggestion: "下午水果加餐",
            prepMinutes: 20,
            textureDescription: "清润水感细腻果泥",
            nutritionHighlights: ["秋冬润燥", "温和熟水果", "零添加糖"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "新鲜雪花梨或皇冠梨", amount: "50克", prepNote: "去皮去核切薄片", isMain: true),
                IngredientItem(name: "鲜百合瓣（或泡发干百合）", amount: "10克", prepNote: "撕去表面透明薄膜与边缘褐色斑点", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "辅食机或研磨碗"],
            steps: [
                CookingStep(stepNumber: 1, title: "削皮去核与鲜百合洗净", detail: "雪梨去皮挖净果核切薄片；鲜百合剥瓣洗净撕去老膜，一起放入陶瓷蒸碗。", durationMinutes: 4, keyTip: "鲜百合粉糯回甘不发苦，若用干百合需提前泡发 2 小时。"),
                CookingStep(stepNumber: 2, title: "大火蒸15分钟趁温打泥", detail: "水开上锅大火蒸 15 分钟至雪梨透明软烂、百合绵粉，连碗底清甜梨汁一起倒入辅食机打成顺滑清润泥即可。", durationMinutes: 16, keyTip: "梨本身含水量高，无需额外加水。")
            ],
            ageAdaptationTip: "6-7月龄打成细腻果泥；10月龄以上蒸软后切小丁锻炼自主抓握。",
            storageAndSafetyTip: "生梨偏凉，给小月龄宝宝蒸熟后温和护胃，不建议额外加冰糖。",
            videoTutorial: nil
        ),

        // MARK: 36. 奶香玉米糊（过筛去衣版）(6m+)
        Recipe(
            id: "r36",
            title: "丝滑甜玉米浓香米糊",
            subtitle: "双重过筛彻底去玉米衣 · 金黄香甜富含叶黄素护眼",
            imageName: "r08",
            minMonth: 6,
            maxMonth: 14,
            category: .puree,
            mealTimeSuggestion: "早餐或午餐主食",
            prepMinutes: 20,
            textureDescription: "金黄丝滑无渣浓糊",
            nutritionHighlights: ["叶黄素护眼", "天然谷物香", "过筛好消化"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "新鲜甜玉米粒（水果玉米）", amount: "50克", prepNote: "剥粒洗净，选水分足的嫩甜玉米", isMain: true),
                IngredientItem(name: "温开水", amount: "40毫升", prepNote: "搅打并帮助过筛", isMain: false),
                IngredientItem(name: "婴儿高铁米粉（可选）", amount: "5克", prepNote: "增稠并强化补铁", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "辅食机", "超细目不锈钢滤网"],
            steps: [
                CookingStep(stepNumber: 1, title: "甜玉米蒸熟趁热高速搅打", detail: "嫩甜玉米粒大火蒸 15 分钟至熟透，趁热加 40 毫升温开水放入辅食机高速搅打 1 分钟。", durationMinutes: 16, keyTip: "玉米胚芽营养最丰富，剥粒时尽量贴近玉米芯切下完整胚芽。"),
                CookingStep(stepNumber: 2, title: "细网刮压过筛去除玉米外衣", detail: "将打好的玉米糊倒入细目滤网，用勺背反复按压刮出金黄细腻玉米浆，丢弃滤网内粗糙玉米皮，可拌入少许高铁米粉调至挂勺状。", durationMinutes: 4, keyTip: "玉米外皮宝宝完全消化不了，1岁内吃玉米糊务必过筛去皮！")
            ],
            ageAdaptationTip: "6-9月龄务必打浆过筛去皮；12月龄以上可切碎去衣嫩玉米粒煮粥煮焖饭。",
            storageAndSafetyTip: "纯玉米浆不含铁，搭配高铁米粉或红肉泥同餐营养更均衡。",
            videoTutorial: nil
        ),

        // MARK: 37. 丝滑嫩豆腐菜心泥 (6m+)
        Recipe(
            id: "r37",
            title: "嫩豆腐菜心高钙双滑泥",
            subtitle: "优质植物钙与大豆蛋白 · 入口即化零阻力",
            imageName: "r04",
            minMonth: 6,
            maxMonth: 12,
            category: .ironProtein,
            mealTimeSuggestion: "午餐配米粉或单吃",
            prepMinutes: 12,
            textureDescription: "豆花般嫩滑清香泥",
            nutritionHighlights: ["植物高钙", "大豆卵磷脂", "入口即化"],
            allergenTags: [.soy],
            ingredients: [
                IngredientItem(name: "南豆腐（石膏嫩豆腐）", amount: "35克", prepNote: "钙含量高于内酯豆腐，口感依然嫩滑", isMain: true),
                IngredientItem(name: "广东菜心嫩叶", amount: "15克", prepNote: "仅取嫩叶焯水切碎", isMain: true),
                IngredientItem(name: "核桃油", amount: "2滴", prepNote: "提香增顺滑", isMain: false)
            ],
            toolsNeeded: ["小煮锅", "研磨碗或辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "豆腐与菜心叶分别沸水焯熟", detail: "锅中水开，先下菜心嫩叶焯 1 分钟捞出；再放入嫩豆腐块小火煮 2 分钟去除豆腥味并杀菌。", durationMinutes: 5, keyTip: "盒装嫩豆腐虽已成型，给宝宝吃前仍需沸水煮 2 分钟确保卫生。"),
                CookingStep(stepNumber: 2, title: "碾压或闪打混合滴核桃油", detail: "菜心叶打成细腻绿泥，嫩豆腐用勺背压成雪白细茸，拌匀滴入 2 滴核桃油即可。", durationMinutes: 3, keyTip: "大豆属八大常见过敏原，初次吃豆腐需少量排敏观察3天。")
            ],
            ageAdaptationTip: "6-7月龄压成细腻泥；9月龄以上切 0.6cm 豆腐小丁与青菜碎同煮汤。",
            storageAndSafetyTip: "买豆腐认准大品牌冷藏盒装，拆封后未用完的豆腐浸清水冷藏并于 24 小时内吃完。",
            videoTutorial: nil
        ),

        // MARK: 38. 补铁红枣紫薯泥 (6m+)
        Recipe(
            id: "r38",
            title: "花青素红枣紫薯绵密泥",
            subtitle: "梦幻薰衣草紫色吸引宝宝 · 花青素配去皮红枣天然甜",
            imageName: "r07",
            minMonth: 6,
            maxMonth: 15,
            category: .puree,
            mealTimeSuggestion: "下午加餐点心",
            prepMinutes: 20,
            textureDescription: "绵柔紫泥糊状",
            nutritionHighlights: ["富含花青素", "天然红枣甜", "润肠膳食纤维"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "新鲜紫薯", amount: "40克", prepNote: "去皮切薄片易蒸软", isMain: true),
                IngredientItem(name: "大红枣", amount: "2颗", prepNote: "蒸熟后彻底剥皮去核只取枣肉", isMain: false),
                IngredientItem(name: "温开水（或温母乳）", amount: "25-35毫升", prepNote: "紫薯偏干粉，水量需给足", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "紫薯与红枣同锅蒸熟并剥枣皮", detail: "紫薯切薄片与洗净的红枣同蒸 15 分钟；放微温后仔细撕去红枣坚韧外皮、剔除枣核只留纯枣肉。", durationMinutes: 17, keyTip: "红枣外皮极易粘喉引起呛咳，做辅食必须去净枣皮！"),
                CookingStep(stepNumber: 2, title: "加足量温水打成柔滑紫泥", detail: "紫薯片、纯枣肉与 30 毫升温开水入辅食机打成顺滑酸奶状即可。", durationMinutes: 3, keyTip: "紫薯泥遇偏碱性食材（如蛋清）会自然变蓝绿色，属花青素正常酸碱显色，完全无毒。")
            ],
            ageAdaptationTip: "6-8月龄调稀成泥糊；10月龄以上可与铁棍山药做成双色紫薯山药蒸糕。",
            storageAndSafetyTip: "吃紫薯后宝宝大便可能带暗紫色，属天然花青素正常现象。",
            videoTutorial: nil
        ),

        // MARK: 39. 鲜甜小白菜土豆泥 (6m+)
        Recipe(
            id: "r39",
            title: "嫩小白菜奶油土豆泥",
            subtitle: "低敏零负担百搭蔬泥 · 土豆绵密中和绿叶菜清味",
            imageName: "r04",
            minMonth: 6,
            maxMonth: 12,
            category: .puree,
            mealTimeSuggestion: "午餐配高铁米粉或肉泥",
            prepMinutes: 18,
            textureDescription: "细腻奶香蔬泥状",
            nutritionHighlights: ["极低敏入门菜", "富含钾与维C", "绵密顺口"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "黄心土豆", amount: "40克", prepNote: "削皮挖净芽眼切薄片", isMain: true),
                IngredientItem(name: "小白菜嫩叶", amount: "15克", prepNote: "焯水45秒去草酸", isMain: true),
                IngredientItem(name: "温开水", amount: "20毫升", prepNote: "趁热调滑", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "小煮锅", "辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "土豆蒸熟与小白菜焯水", detail: "土豆片大火蒸 14 分钟至酥软；小白菜仅取嫩叶入沸水焯 45 秒捞出挤干。", durationMinutes: 15, keyTip: "发绿发芽的土豆含龙葵素，给宝宝吃务必选表皮光滑新鲜的黄心土豆。"),
                CookingStep(stepNumber: 2, title: "趁热加温水打匀成绿点土豆泥", detail: "土豆与小白菜叶加 20 毫升温水高速搅打 30 秒，呈顺滑绵密泥糊即可。", durationMinutes: 2, keyTip: "可作为万用基底泥，随时拌入猪肉泥、鸡肉泥或鱼泥。")
            ],
            ageAdaptationTip: "6-7月龄打成无颗粒糊；9月龄以上用叉子压粗泥拌肉末。",
            storageAndSafetyTip: "现做现吃最佳，土豆泥放凉冷藏容易变硬发黏。",
            videoTutorial: nil
        ),

        // MARK: 40. 润肠西梅苹果泥 (6m+)
        Recipe(
            id: "r40",
            title: "温和润肠西梅苹果果泥",
            subtitle: "宝宝攒肚排便小帮手 · 山梨糖醇配熟苹果果胶",
            imageName: "r02",
            minMonth: 6,
            maxMonth: 24,
            category: .puree,
            mealTimeSuggestion: "上午或下午水果加餐",
            prepMinutes: 15,
            textureDescription: "酸甜顺滑琥珀色果泥",
            nutritionHighlights: ["天然润肠通便", "丰富膳食纤维", "零添加糖"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "无添加纯西梅干（或新鲜熟西梅）", amount: "2颗（约15克）", prepNote: "认准配料表只有西梅、无防腐剂与糖浆", isMain: true),
                IngredientItem(name: "红富士苹果", amount: "45克", prepNote: "去皮去核切小薄片", isMain: true),
                IngredientItem(name: "温开水", amount: "15毫升", prepNote: "煮果或调稀", isMain: false)
            ],
            toolsNeeded: ["蒸锅或小煮锅", "辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "西梅去核与苹果切片同蒸", detail: "新鲜西梅去皮去核（或无添加西梅干温水泡软），与苹果片一同上锅蒸 12 分钟至软烂。", durationMinutes: 13, keyTip: "买西梅干一定看配料表，严禁选择含山梨酸钾或白砂糖的蜜饯类西梅！"),
                CookingStep(stepNumber: 2, title: "加少许温水搅打细腻", detail: "趁温热加 15 毫升温开水打成柔滑琥珀色果泥即可喂食。", durationMinutes: 2, keyTip: "排便偏干时每日吃 1 次（约 30-40g）即可见效，切勿一次喂太多防拉稀。")
            ],
            ageAdaptationTip: "6-8月龄打成细腻果泥；1岁以上可直接吃去皮切细丁的新鲜熟西梅。",
            storageAndSafetyTip: "西梅天然含山梨糖醇润肠效果明显，腹泻期间请暂停食用。",
            videoTutorial: nil
        ),

        // MARK: 41. 细腻鸡肝红薯泥 (6m+)
        Recipe(
            id: "r41",
            title: "香甜鸡肝蜜薯补铁泥",
            subtitle: "比猪肝更细腻零苦味 · 蜜薯甘甜让宝宝爱上补铁",
            imageName: "r07",
            minMonth: 6,
            maxMonth: 12,
            category: .ironProtein,
            mealTimeSuggestion: "午餐拌米粉（每周1-2次）",
            prepMinutes: 30,
            textureDescription: "细腻绵润双色泥糊",
            nutritionHighlights: ["血红素铁", "高维生素A", "腥味极轻"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "新鲜鸡肝", amount: "25克", prepNote: "剪去筋膜与胆囊痕迹，泡水25分钟换水3次", isMain: true),
                IngredientItem(name: "红心蜜薯", amount: "35克", prepNote: "去皮切片蒸软", isMain: true),
                IngredientItem(name: "生姜", amount: "1片", prepNote: "焯煮去腥", isMain: false),
                IngredientItem(name: "温开水", amount: "25毫升", prepNote: "调顺滑度", isMain: false)
            ],
            toolsNeeded: ["小煮锅", "蒸锅", "辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "鸡肝泡净血水焯煮全熟", detail: "鸡肝反复泡出血水后冷水加姜片煮沸撇沫，温水冲净后再蒸 10 分钟至掰开中心完全灰褐无血丝。", durationMinutes: 20, keyTip: "鸡肝质地比猪肝更粉糯、铁腥味轻一半，初添动物肝脏首选！"),
                CookingStep(stepNumber: 2, title: "与熟蜜薯合打成丝滑泥", detail: "取 15 克熟鸡肝与 35 克蒸熟红薯加 25 毫升温水高速打成细腻泥糊，拌米粉或直接喂食。", durationMinutes: 3, keyTip: "蜜薯天然甜香能把肝脏味道中和得非常讨喜。")
            ],
            ageAdaptationTip: "6-7月龄打成极细奶油泥；9月龄以上碾成鸡肝茸煮面条。",
            storageAndSafetyTip: "动物肝脏每周食用 1-2 次、每次 10-15 克即可满足补铁补维A需求。",
            videoTutorial: nil
        ),

        // MARK: 42. 鲜嫩银鳕鱼山药泥 (6m+)
        Recipe(
            id: "r42",
            title: "银鳕鱼铁棍山药细腻泥",
            subtitle: "深海DHA配健脾山药 · 洁白绵柔入口化开",
            imageName: "r05",
            minMonth: 6,
            maxMonth: 12,
            category: .ironProtein,
            mealTimeSuggestion: "午餐正餐主菜泥",
            prepMinutes: 20,
            textureDescription: "雪白绵密奶油泥",
            nutritionHighlights: ["深海DHA", "健脾养胃", "高蛋白易吸收"],
            allergenTags: [.fish, .yam],
            ingredients: [
                IngredientItem(name: "银鳕鱼或真鳕鱼肉", amount: "25克", prepNote: "去皮摸净鱼刺，贴柠檬片去腥5分钟", isMain: true),
                IngredientItem(name: "铁棍山药", amount: "35克", prepNote: "戴手套削皮切薄片", isMain: true),
                IngredientItem(name: "温开水", amount: "20毫升", prepNote: "调节细腻度", isMain: false)
            ],
            toolsNeeded: ["一次性手套", "蒸锅", "辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "山药先蒸与鳕鱼后放同蒸", detail: "铁棍山药片水开先蒸 8 分钟，再放入挑去柠檬片的鳕鱼块同蒸 7 分钟至全熟。", durationMinutes: 15, keyTip: "分时下锅保证山药粉糯、鳕鱼嫩滑不老。"),
                CookingStep(stepNumber: 2, title: "二次摸刺后加温水打成雪白泥", detail: "用手指把熟鳕鱼捻碎确认零鱼刺，与熟山药、20 毫升温水一起打成细腻顺滑鱼泥。", durationMinutes: 3, keyTip: "喂后及时用温湿毛巾轻擦宝宝嘴角。")
            ],
            ageAdaptationTip: "6-7月龄搅打成细腻泥；9月龄以上做成鳕鱼山药小丸子或软饼。",
            storageAndSafetyTip: "认准正规商超真鳕鱼/银鳕鱼，警惕廉价“油鱼”导致宝宝排油腹泻。",
            videoTutorial: nil
        ),

        // MARK: 43. 番茄牛肉补铁稠泥 (7m+, 含视频)
        Recipe(
            id: "r43",
            title: "去皮番茄牛里脊高铁泥",
            subtitle: "维C酸甜激发食欲 · 天然果酸嫩化牛肉高吸收铁",
            imageName: "r09",
            minMonth: 7,
            maxMonth: 12,
            category: .ironProtein,
            mealTimeSuggestion: "午餐拌米粉或白粥",
            prepMinutes: 30,
            textureDescription: "酸甜湿润细茸泥",
            nutritionHighlights: ["维C+红肉铁黄金配", "酸甜开胃", "补铁补锌"],
            allergenTags: [.beef, .tomato],
            ingredients: [
                IngredientItem(name: "新鲜牛里脊", amount: "25克", prepNote: "去筋膜逆纹切小丁泡去血水", isMain: true),
                IngredientItem(name: "自然红熟番茄", amount: "50克", prepNote: "划十字烫沸水剥净外皮切碎", isMain: true),
                IngredientItem(name: "生姜", amount: "1片", prepNote: "炖肉去腥", isMain: false),
                IngredientItem(name: "核桃油", amount: "2滴", prepNote: "促进番茄红素吸收", isMain: false)
            ],
            toolsNeeded: ["小炖锅", "辅食料理机"],
            steps: [
                CookingStep(stepNumber: 1, title: "牛里脊焯水后小火炖酥软", detail: "牛里脊冷水焯水温水洗净，加开水与 1 片姜小火慢炖 20 分钟至一掐即碎。", durationMinutes: 22, keyTip: "炖牛肉一定加开水，肉质才不紧缩。"),
                CookingStep(stepNumber: 2, title: "番茄去皮炒软出沙", detail: "番茄烫水剥皮切碎，滴 2 滴油小火压炒 2 分钟出浓红汤汁。", durationMinutes: 4, keyTip: "务必彻底剥除番茄皮，避免小月龄宝宝干呕。"),
                CookingStep(stepNumber: 3, title: "牛肉连汤与番茄合打成红亮稠泥", detail: "将炖烂牛肉、熟番茄与少许肉汤入辅食机打成细茸稠泥，拌米粉或稠粥超级开胃。", durationMinutes: 3, keyTip: "番茄维C可让牛肉里的铁吸收率大幅提升。")
            ],
            ageAdaptationTip: "7月龄打成细腻无渣泥；9月龄以上做成颗粒感番茄牛肉稠粥或碎面。",
            storageAndSafetyTip: "部分小月龄宝宝接触番茄汁嘴周可能轻微发红，喂前可先涂一层薄薄的婴儿润肤霜隔离。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r43",
                durationText: "00:15 分步演示",
                summaryTitle: "牛肉炖酥+番茄去皮炒沙：高吸收补铁泥做法",
                bilibiliSearchKeyword: "宝宝辅食 番茄牛肉泥",
                xiachufangSearchKeyword: "7个月宝宝番茄牛肉泥"
            )
        ),

        // MARK: 44. 蛋黄南瓜小米油糊 (7m+)
        Recipe(
            id: "r44",
            title: "蛋黄甜南瓜健脾小米糊",
            subtitle: "养胃浓稠小米油 · 融合甘甜南瓜与沙糯熟蛋黄",
            imageName: "r02",
            minMonth: 7,
            maxMonth: 13,
            category: .staple,
            mealTimeSuggestion: "早餐或晚餐养胃主食",
            prepMinutes: 28,
            textureDescription: "金黄细腻浓稠米糊",
            nutritionHighlights: ["健脾养胃", "卵磷脂益脑", "顺滑不噎口"],
            allergenTags: [.eggYolk],
            ingredients: [
                IngredientItem(name: "新鲜黄小米", amount: "20克", prepNote: "淘洗1遍浸泡15分钟", isMain: true),
                IngredientItem(name: "贝贝南瓜", amount: "30克", prepNote: "去皮切小丁", isMain: true),
                IngredientItem(name: "全熟鸡蛋黄", amount: "1/2 至 1 颗", prepNote: "煮熟趁热剥离蛋清，取熟蛋黄过筛压粉", isMain: true)
            ],
            toolsNeeded: ["小炖锅", "辅食机或细滤网"],
            steps: [
                CookingStep(stepNumber: 1, title: "小米与南瓜丁小火熬出浓米油", detail: "小米加 160 毫升清水大火煮开，倒入南瓜丁转最小火熬煮 20 分钟至米烂汤稠。", durationMinutes: 22, keyTip: "小米淘洗一次即可，过度搓洗会损失表层B族维生素。"),
                CookingStep(stepNumber: 2, title: "打泥并调入过筛蛋黄粉", detail: "7月龄将南瓜小米粥入辅食机稍打成细腻浓糊，拌入过筛的蓬松熟蛋黄粉搅匀即可。", durationMinutes: 3, keyTip: "8-9月龄可直接保留软烂小米粒锻炼吞咽与咀嚼。")
            ],
            ageAdaptationTip: "7月龄略打成浓糊；8-10月龄直接吃软烂南瓜蛋黄小米稠粥。",
            storageAndSafetyTip: "初次尝试蛋黄请从 1/4 颗循序渐进，确保与蛋清彻底剥离。",
            videoTutorial: nil
        ),

        // MARK: 45. 嫩滑龙利鱼胡萝卜泥 (7m+)
        Recipe(
            id: "r45",
            title: "无刺龙利鱼胡萝卜细腻泥",
            subtitle: "天生无刺雪白鱼柳 · 滑嫩易嚼配甜润胡萝卜",
            imageName: "r06",
            minMonth: 7,
            maxMonth: 13,
            category: .ironProtein,
            mealTimeSuggestion: "午餐正餐主菜泥",
            prepMinutes: 18,
            textureDescription: "细嫩粉橘鱼蔬泥",
            nutritionHighlights: ["天生无小刺", "高蛋白低脂", "β-胡萝卜素"],
            allergenTags: [.fish],
            ingredients: [
                IngredientItem(name: "真龙利鱼柳（或巴沙鱼柳需认准无保水剂）", amount: "30克", prepNote: "认准配料表仅“龙利鱼/鲽鱼”、无三聚磷酸钠", isMain: true),
                IngredientItem(name: "胡萝卜", amount: "25克", prepNote: "去皮切极薄片", isMain: true),
                IngredientItem(name: "柠檬片", amount: "2薄片", prepNote: "腌鱼5分钟去腥，蒸前取走", isMain: false),
                IngredientItem(name: "核桃油", amount: "2滴", prepNote: "出锅滴入助维A吸收", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "胡萝卜先蒸再放龙利鱼同蒸", detail: "胡萝卜薄片大火先蒸 8 分钟，再放入去腥后的龙利鱼块同蒸 7 分钟至鱼肉雪白全熟。", durationMinutes: 15, keyTip: "选购冷冻鱼柳务必看配料表，拒绝含磷酸盐水分保持剂的廉价冰衣鱼柳！"),
                CookingStep(stepNumber: 2, title: "打泥滴油顺滑出碗", detail: "鱼肉与胡萝卜加 15 毫升温开水打成细腻泥茸，滴 2 滴核桃油拌匀即可。", durationMinutes: 3, keyTip: "龙利鱼肉质极其嫩滑，拌入粥或米粉几乎零抵抗。")
            ],
            ageAdaptationTip: "7月龄打成细腻泥；9月龄以上切细小鱼丁做番茄龙利鱼豆腐羹。",
            storageAndSafetyTip: "鱼类属常见过敏原，若此前未吃过鱼类请连续观察 3 天排敏。",
            videoTutorial: nil
        ),

        // MARK: 46. 鲜虾仁冬瓜细腻泥 (7m+)
        Recipe(
            id: "r46",
            title: "鲜虾仁清润冬瓜细腻泥",
            subtitle: "清甜多汁冬瓜裹弹嫩虾泥 · 低脂高钙补锌清爽不腻",
            imageName: "r03",
            minMonth: 7,
            maxMonth: 13,
            category: .ironProtein,
            mealTimeSuggestion: "午餐配米粉或软粥",
            prepMinutes: 18,
            textureDescription: "清润水感细虾茸",
            nutritionHighlights: ["高钙高锌", "清热利水", "天然鲜甜"],
            allergenTags: [.shellfish],
            ingredients: [
                IngredientItem(name: "鲜活基围虾", amount: "3只（净虾仁约25克）", prepNote: "去头去壳挑净背腹双虾线", isMain: true),
                IngredientItem(name: "嫩冬瓜", amount: "40克", prepNote: "去厚绿皮与内瓤，切薄片", isMain: true),
                IngredientItem(name: "生姜", amount: "1薄片", prepNote: "腌虾去腥，蒸前挑去", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "虾仁挑双线去腥与冬瓜同蒸", detail: "虾仁挑净虾线贴姜片去腥 5 分钟；冬瓜薄片铺底、虾仁放上，水开大火蒸 10 分钟至冬瓜透明、虾仁卷曲全红。", durationMinutes: 12, keyTip: "冬瓜蒸出的清甜原汁能完美包裹虾泥，完全不用额外加水。"),
                CookingStep(stepNumber: 2, title: "连冬瓜汁打成细滑虾泥", detail: "挑去姜片，将冬瓜、熟虾仁连同碗底清汤倒入辅食机搅打 40 秒至细腻顺滑即可。", durationMinutes: 3, keyTip: "7月龄末尝试虾类请务必选上午，初次只给1-2小勺排敏观察3天。")
            ],
            ageAdaptationTip: "7月龄打成细腻泥；9月龄以上做成鲜虾冬瓜细软面或虾仁粥。",
            storageAndSafetyTip: "虾肉富含优质蛋白但极易变质，务必现剥鲜虾现蒸现吃。",
            videoTutorial: nil
        ),

        // MARK: 47. 菠菜猪肝高铁双泥 (7m+)
        Recipe(
            id: "r47",
            title: "嫩菠菜猪肝强效补铁双泥",
            subtitle: "叶酸+血红素铁双效协同 · 焯水去草酸丝滑不苦",
            imageName: "r10",
            minMonth: 7,
            maxMonth: 13,
            category: .ironProtein,
            mealTimeSuggestion: "午餐拌高铁米粉（每周1次）",
            prepMinutes: 32,
            textureDescription: "细腻双色泥糊",
            nutritionHighlights: ["血红素铁+叶酸", "去草酸工艺", "预防贫血"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "新鲜猪粉肝", amount: "25克", prepNote: "切薄片换水泡血30分钟", isMain: true),
                IngredientItem(name: "嫩菠菜叶", amount: "20克", prepNote: "沸水焯1分钟彻底去草酸", isMain: true),
                IngredientItem(name: "生姜", amount: "1片", prepNote: "焯蒸猪肝去腥", isMain: false),
                IngredientItem(name: "温开水", amount: "20毫升", prepNote: "打泥调节湿润度", isMain: false)
            ],
            toolsNeeded: ["小煮锅", "蒸锅", "辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "猪肝泡血焯洗后蒸透", detail: "猪肝薄片泡净血水，冷水姜片焯水温水洗净，再隔水蒸 10 分钟至全熟无血丝。", durationMinutes: 25, keyTip: "切勿省略温水冲净血沫这一步。"),
                CookingStep(stepNumber: 2, title: "菠菜焯水与猪肝分别或混合打泥", detail: "菠菜嫩叶沸水焯 1 分钟去草酸挤干，与熟猪肝加 20 毫升温水打成细腻顺滑双色泥，每餐取 15-20g 拌米粉。", durationMinutes: 4, keyTip: "菠菜一定要先沸水焯烫去草酸，否则会阻碍铁吸收。")
            ],
            ageAdaptationTip: "7月龄打成无颗粒细腻泥；9月龄以上切碎熬猪肝菠菜小米粥。",
            storageAndSafetyTip: "猪肝每周 1-2 次即可，菠菜泥建议当餐吃完不隔夜。",
            videoTutorial: nil
        ),

        // MARK: 48. 香甜蓝莓山药泥 (7m+)
        Recipe(
            id: "r48",
            title: "花青素蓝莓铁棍山药泥",
            subtitle: "甜品级高颜值护眼加餐 · 蓝莓酸甜点亮绵密山药",
            imageName: "r05",
            minMonth: 7,
            maxMonth: 24,
            category: .puree,
            mealTimeSuggestion: "下午茶高颜值点心",
            prepMinutes: 18,
            textureDescription: "冰激凌般绵密果蔬泥",
            nutritionHighlights: ["花青素护眼", "健脾养胃", "零糖甜品感"],
            allergenTags: [.yam],
            ingredients: [
                IngredientItem(name: "河南铁棍山药", amount: "45克", prepNote: "戴一次性手套去皮切薄片", isMain: true),
                IngredientItem(name: "新鲜甜蓝莓", amount: "20克（约12-15颗）", prepNote: "洗净保留表层天然果粉", isMain: true),
                IngredientItem(name: "温开水", amount: "15毫升", prepNote: "调滑山药泥", isMain: false)
            ],
            toolsNeeded: ["一次性手套", "蒸锅", "小奶锅", "研磨碗"],
            steps: [
                CookingStep(stepNumber: 1, title: "铁棍山药蒸熟压成雪白绵泥", detail: "戴手套将铁棍山药切片大火蒸 15 分钟，趁热加 15 毫升温开水压成细腻洁白山药泥装碗。", durationMinutes: 16, keyTip: "铁棍山药越蒸越粉糯，压泥时加少许温水口感如慕斯。"),
                CookingStep(stepNumber: 2, title: "蓝莓微煮压出紫红果酱淋面", detail: "洗净蓝莓放小锅加 1 勺清水小火煮 2 分钟至果粒爆开软化，用勺背压成细腻蓝莓果酱（7月龄可过筛去皮），淋在雪白山药泥表面拌匀即可。", durationMinutes: 3, keyTip: "无需一粒糖，就像宝宝专属的蓝莓慕斯杯！")
            ],
            ageAdaptationTip: "7-8月龄蓝莓压泥过筛；10月龄以上可将新鲜蓝莓对半切扁（严禁整颗防噎）佐山药泥吃。",
            storageAndSafetyTip: "蓝莓呈圆形光滑状，给 3 岁以下宝宝吃生蓝莓务必每颗竖切 2-4 瓣防呛咳。",
            videoTutorial: nil
        ),

        // MARK: 49. 猪瘦肉香菇嫩菜泥 (7m+)
        Recipe(
            id: "r49",
            title: "鲜香菇猪里脊时蔬浓泥",
            subtitle: "菌菇天然鲜味提香 · 告别寡淡肉泥宝宝大口吃",
            imageName: "r09",
            minMonth: 7,
            maxMonth: 13,
            category: .ironProtein,
            mealTimeSuggestion: "午餐拌米粉或稠粥",
            prepMinutes: 25,
            textureDescription: "浓香湿润细茸泥",
            nutritionHighlights: ["血红素铁", "香菇多糖", "天然鲜香"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "新鲜猪里脊瘦肉", amount: "25克", prepNote: "去白筋膜逆纹切小丁", isMain: true),
                IngredientItem(name: "鲜香菇（仅取伞盖）", amount: "15克（约1-2朵）", prepNote: "剪掉较硬香菇蒂，沸水焯1分钟", isMain: true),
                IngredientItem(name: "油菜嫩叶", amount: "10克", prepNote: "焯水切碎", isMain: false),
                IngredientItem(name: "温开水", amount: "25毫升", prepNote: "搅打顺滑用", isMain: false)
            ],
            toolsNeeded: ["小煮锅", "蒸锅", "辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "猪里脊与香菇盖分别焯水再同蒸", detail: "猪里脊丁冷水焯水洗净；鲜香菇去硬柄焯水 1 分钟。两者同放蒸碗大火蒸 12 分钟至熟软。", durationMinutes: 18, keyTip: "香菇柄纤维太粗不易打碎，1岁内只取肥厚鲜嫩的香菇伞盖！"),
                CookingStep(stepNumber: 2, title: "加入焯熟油菜叶高速打泥", detail: "将熟猪肉、熟香菇、油菜叶加 25 毫升温开水打成细腻鲜香肉菜泥即可。", durationMinutes: 3, keyTip: "香菇自带天然鲜味，能大大提高宝宝对肉泥的接受度。")
            ],
            ageAdaptationTip: "7月龄打成细腻泥；9-11月龄剁碎末做成香菇瘦肉软焖饭。",
            storageAndSafetyTip: "菌菇类初次添加同样建议少量试吃观察 3 天。",
            videoTutorial: nil
        ),

        // MARK: 50. 奶香燕麦香蕉泥 (7m+)
        Recipe(
            id: "r50",
            title: "温润熟燕麦香蕉绵密糊",
            subtitle: "全谷物粗粮启蒙 · 富含水溶性膳食纤维呵护肠道",
            imageName: "r01",
            minMonth: 7,
            maxMonth: 18,
            category: .staple,
            mealTimeSuggestion: "早餐能量主食或加餐",
            prepMinutes: 12,
            textureDescription: "软糯稠滑燕麦糊",
            nutritionHighlights: ["全谷物粗粮", "β-葡聚糖护肠", "天然蕉香"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "纯天然即食燕麦片（无糖无添加）", amount: "20克", prepNote: "认准配料表仅“100%燕麦”", isMain: true),
                IngredientItem(name: "自然熟透香蕉", amount: "35克（约1/3根）", prepNote: "压成细腻蕉泥", isMain: true),
                IngredientItem(name: "清水（或冲好配方奶/母乳）", amount: "120毫升", prepNote: "牛奶过敏宝宝全程用清水熬煮", isMain: false)
            ],
            toolsNeeded: ["小奶锅", "研磨碗或辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "小火将纯燕麦熬煮至黏稠软烂", detail: "20 克纯燕麦片加 120 毫升清水小火边搅边煮 6-8 分钟，直至麦片完全开花呈米油般黏稠糊状。", durationMinutes: 8, keyTip: "即使用即食燕麦，给小宝宝吃也建议小火多煮 5 分钟彻底煮烂糊。"),
                CookingStep(stepNumber: 2, title: "拌入熟香蕉泥（7月龄略打细）", detail: "熟香蕉用叉子压成细泥拌入温热燕麦糊中（7月龄初可入辅食机闪打 10 秒更顺滑），手背试温即可喂食。", durationMinutes: 3, keyTip: "可滴 1 滴核桃油或撒少许熟蛋黄碎升级营养。")
            ],
            ageAdaptationTip: "7月龄闪打成细腻燕麦泥；9月龄以上直接保留软烂燕麦片颗粒锻炼吞咽。",
            storageAndSafetyTip: "燕麦本身天然不含小麦麸质，但若宝宝严重麸质过敏需选包装标明“无麸质（Gluten-Free）”的燕麦。",
            videoTutorial: nil
        ),

        // MARK: 51. 丝瓜嫩鸡蛋黄糊 (7m+)
        Recipe(
            id: "r51",
            title: "清甜丝瓜熟蛋黄滑糊",
            subtitle: "夏日清润瓜蔬 · 丝瓜汁水包裹蛋黄完全不干噎",
            imageName: "r08",
            minMonth: 7,
            maxMonth: 13,
            category: .puree,
            mealTimeSuggestion: "午餐配米粉或单吃",
            prepMinutes: 16,
            textureDescription: "水润嫩绿鹅黄泥糊",
            nutritionHighlights: ["清润补水", "卵磷脂益脑", "顺滑不噎嗓"],
            allergenTags: [.eggYolk],
            ingredients: [
                IngredientItem(name: "嫩绿丝瓜", amount: "45克", prepNote: "削去厚绿皮，若籽偏老需挖去中心籽瓤", isMain: true),
                IngredientItem(name: "全熟鸡蛋黄", amount: "1/2 至 1 颗", prepNote: "煮熟剥离蛋清，取熟蛋黄压粉", isMain: true),
                IngredientItem(name: "温开水", amount: "10毫升", prepNote: "视丝瓜出水量按需增减", isMain: false)
            ],
            toolsNeeded: ["小煮锅", "蒸锅", "辅食机或细滤网"],
            steps: [
                CookingStep(stepNumber: 1, title: "丝瓜去皮切片蒸软", detail: "嫩丝瓜刮皮切薄片大火蒸 8-10 分钟至透亮软烂，保留盘底清甜瓜汁。", durationMinutes: 10, keyTip: "丝瓜现削现蒸不发黑，蒸熟自带清甜水感。"),
                CookingStep(stepNumber: 2, title: "与过筛熟蛋黄混合打滑", detail: "将蒸软丝瓜连汁和过筛后的熟蛋黄粉放入辅食机打匀成湿润淡绿鹅黄泥即可。", durationMinutes: 3, keyTip: "蛋黄配高水分丝瓜，比单吃蛋黄顺滑十倍！")
            ],
            ageAdaptationTip: "7月龄打成细滑糊；9月龄以上切细丝瓜丁煮丝瓜蛋黄软面。",
            storageAndSafetyTip: "丝瓜务必选鲜嫩不发苦的品种（若尝着发苦含葫芦素请立刻丢弃勿食用）。",
            videoTutorial: nil
        ),

        // MARK: 52. 补锌鲜贝嫩豆腐泥 (7m+)
        Recipe(
            id: "r52",
            title: "高锌鲜扇贝丁嫩豆腐泥",
            subtitle: "天然海洋补锌能手 · 助力宝宝味蕾发育提升食欲",
            imageName: "r34",
            minMonth: 7,
            maxMonth: 14,
            category: .ironProtein,
            mealTimeSuggestion: "午餐拌粥或米粉（每周1次）",
            prepMinutes: 18,
            textureDescription: "雪白嫩滑鲜甜泥",
            nutritionHighlights: ["天然高锌", "鲜甜零加盐", "嫩滑高钙"],
            allergenTags: [.shellfish, .soy],
            ingredients: [
                IngredientItem(name: "鲜活扇贝柱（瑶柱肉）", amount: "20克（约2-3颗）", prepNote: "去除黑色内脏沙囊与裙边，只留洁白干贝柱肉", isMain: true),
                IngredientItem(name: "南豆腐（嫩豆腐）", amount: "35克", prepNote: "沸水焯1分钟去豆腥", isMain: true),
                IngredientItem(name: "柠檬或生姜", amount: "1薄片", prepNote: "腌制鲜贝柱5分钟去腥", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "只取雪白贝柱去腥与嫩豆腐同蒸", detail: "彻底清理净扇贝内脏与裙边只留纯白柱肉，贴姜片去腥 5 分钟后挑去姜片，与嫩豆腐同放蒸碗大火蒸 8 分钟全熟。", durationMinutes: 12, keyTip: "贝类内脏容易富集重金属，给宝宝吃务必只取雪白肌肉柱！"),
                CookingStep(stepNumber: 2, title: "连鲜汤打成丝滑嫩白泥", detail: "将熟贝柱、嫩豆腐与碗底鲜汤一起入辅食机打成细腻泥茸，拌入白粥鲜掉眉毛。", durationMinutes: 3, keyTip: "贝类属于甲壳软体高敏海鲜，首次尝试请上午少量试吃排敏3天。")
            ],
            ageAdaptationTip: "7-8月龄打成细滑泥；10月龄以上将贝柱撕成极细鲜贝丝煮冬瓜粥。",
            storageAndSafetyTip: "必须选购正规鲜活贝类且彻底蒸透，严禁半生食用。",
            videoTutorial: nil
        ),

        // MARK: 53. 紫甘蓝雪梨鸡肉泥 (7m+)
        Recipe(
            id: "r53",
            title: "紫甘蓝甜梨嫩鸡肉泥",
            subtitle: "梦幻淡紫花青素肉泥 · 清甜雪梨让鸡肉滑嫩多汁",
            imageName: "r03",
            minMonth: 7,
            maxMonth: 13,
            category: .ironProtein,
            mealTimeSuggestion: "午餐正餐泥",
            prepMinutes: 22,
            textureDescription: "淡紫绵滑肉果蔬泥",
            nutritionHighlights: ["花青素+维C", "低敏白肉蛋白", "酸甜清爽"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "鸡小胸肉", amount: "25克", prepNote: "抽筋切小丁冷水焯水洗净", isMain: true),
                IngredientItem(name: "紫甘蓝嫩叶", amount: "15克", prepNote: "去掉中间白色硬梗，只取紫叶", isMain: true),
                IngredientItem(name: "雪梨", amount: "25克", prepNote: "去皮去核切薄片", isMain: false),
                IngredientItem(name: "温开水", amount: "15毫升", prepNote: "调节稠度", isMain: false)
            ],
            toolsNeeded: ["小煮锅", "蒸锅", "辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "鸡肉焯水后与紫甘蓝、梨片同蒸", detail: "焯洗干净的鸡小胸丁、撕碎的紫甘蓝嫩叶和雪梨薄片同放蒸碗，水开大火蒸 12 分钟全熟。", durationMinutes: 16, keyTip: "雪梨的水分与天然果糖完美解决鸡肉泥偏干的痛点。"),
                CookingStep(stepNumber: 2, title: "高速搅打成梦幻淡紫细腻泥", detail: "加入 15 毫升温开水高速搅打 45 秒至完全无渣，装碗即可喂食。", durationMinutes: 3, keyTip: "色彩丰富有助于激发宝宝对辅食的好奇心。")
            ],
            ageAdaptationTip: "7月龄打成细腻泥；10月龄以上将紫甘蓝焯水切碎拌入软面或做蔬菜饼。",
            storageAndSafetyTip: "紫甘蓝属十字花科，单次用量 15 克即可避免胀气。",
            videoTutorial: nil
        ),

        // MARK: 54. 栗子南瓜绵密米糊 (7m+)
        Recipe(
            id: "r54",
            title: "秋日板栗金瓜绵密米糊",
            subtitle: "健脾补肾秋日滋养 · 粉糯迁西板栗配清甜南瓜",
            imageName: "r02",
            minMonth: 7,
            maxMonth: 16,
            category: .puree,
            mealTimeSuggestion: "上午或下午能量辅食",
            prepMinutes: 22,
            textureDescription: "香浓顺滑栗子南瓜糊",
            nutritionHighlights: ["健脾补能量", "B族维生素", "香浓粉糯"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "去壳生板栗仁（或原味无糖熟栗仁）", amount: "25克（约3颗）", prepNote: "彻底剥净外层褐色绒毛内衣", isMain: true),
                IngredientItem(name: "老南瓜或贝贝南瓜", amount: "35克", prepNote: "去皮切薄片", isMain: true),
                IngredientItem(name: "温开水", amount: "45毫升", prepNote: "板栗淀粉高需充足温水调滑", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "辅食机"],
            steps: [
                CookingStep(stepNumber: 1, title: "生板栗去内衣与南瓜同蒸酥烂", detail: "生板栗开水烫 2 分钟剥净棕色内皮，切小块与南瓜片一同大火蒸 18 分钟至一压即粉。", durationMinutes: 19, keyTip: "千万别买街边加了麦芽糖与石蜡的糖炒栗子给小宝宝，用生栗仁自蒸最干净！"),
                CookingStep(stepNumber: 2, title: "加足量温水打成浓香栗子糊", detail: "趁热加入 45 毫升温开水高速打 45 秒至顺滑无颗粒，可单吃或拌入高铁米粉。", durationMinutes: 3, keyTip: "板栗淀粉扎实，每次 2-3 颗即可避免积食胀肚。")
            ],
            ageAdaptationTip: "7-8月龄打成稀滑糊；12月龄以上可切碎栗子粒与鸡腿肉同焖电饭煲饭。",
            storageAndSafetyTip: "板栗虽属坚果科但致敏率较低，不过给 3 岁内宝宝绝不能整颗喂食防呛咳。",
            videoTutorial: nil
        )
    ]
}
