import Foundation

extension RecipeDatabase {
    static let extra8To10mRecipes: [Recipe] = [
        // MARK: 55. 番茄蛋黄碎碎面 (8m+, 含视频)
        Recipe(
            id: "r55",
            title: "酸甜番茄蛋黄软烂碎碎面",
            subtitle: "8月龄开胃面条首选 · 浓郁去皮红汤配滑嫩蛋黄花",
            imageName: "r55",
            minMonth: 8,
            maxMonth: 15,
            category: .staple,
            mealTimeSuggestion: "午餐或晚餐开胃主食",
            prepMinutes: 15,
            textureDescription: "软烂0.8cm短面配嫩蛋黄花",
            nutritionHighlights: ["酸甜开胃", "卵磷脂益脑", "锻炼吞咽"],
            allergenTags: [.wheat, .eggYolk, .tomato],
            ingredients: [
                IngredientItem(name: "婴幼儿无盐碎碎面", amount: "20克", prepNote: "折成 0.8cm 短段", isMain: true),
                IngredientItem(name: "自然红熟番茄", amount: "50克", prepNote: "烫水剥净外皮切极细丁", isMain: true),
                IngredientItem(name: "新鲜生鸡蛋黄", amount: "1颗", prepNote: "1岁内分离掉蛋清仅留蛋黄打散", isMain: true),
                IngredientItem(name: "核桃油", amount: "2滴", prepNote: "炒出番茄红素", isMain: false)
            ],
            toolsNeeded: ["小不粘奶锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "番茄去皮炒出浓郁红沙汁", detail: "番茄烫皮切碎，小锅滴 2 滴油小火压炒 2 分钟出红汁，倒入 220 毫升清水大火煮沸。", durationMinutes: 5, keyTip: "炒出红汤再加水，面汤酸甜浓郁宝宝最爱喝。"),
                CookingStep(stepNumber: 2, title: "下入碎碎面煮至无硬芯", detail: "撒入宝宝碎碎面中小火煮 5 分钟至软烂易断。", durationMinutes: 5, keyTip: "期间轻轻搅动防粘锅底。"),
                CookingStep(stepNumber: 3, title: "画圈淋入蛋黄液成细嫩蛋花", detail: "转微火，将打散的纯蛋黄液细细画圈淋入锅中，静置 5 秒再轻推成细腻蛋黄花，煮 1 分钟全熟出锅。", durationMinutes: 3, keyTip: "纯蛋黄煮出的蛋花金黄香滑且避开了蛋清致敏风险。")
            ],
            ageAdaptationTip: "8-9月龄只用蛋黄、面条捏短；12月龄以上可直接用全蛋做成番茄鸡蛋面。",
            storageAndSafetyTip: "番茄皮务必去净，防止小宝宝贴咽喉干呕。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r55",
                durationText: "00:15 分步演示",
                summaryTitle: "番茄去皮炒沙+纯蛋黄滑嫩蛋花碎碎面做法",
                bilibiliSearchKeyword: "宝宝辅食 番茄蛋黄碎碎面",
                xiachufangSearchKeyword: "8个月宝宝番茄蛋黄面"
            )
        ),

        // MARK: 56. 猪肝菠菜软烂小米粥 (8m+)
        Recipe(
            id: "r56",
            title: "补铁猪肝菠菜浓稠小米粥",
            subtitle: "健脾小米油配血红素铁 · 暖胃高效防贫血",
            imageName: "r56",
            minMonth: 8,
            maxMonth: 18,
            category: .staple,
            mealTimeSuggestion: "午餐或晚餐补铁主食（每周1次）",
            prepMinutes: 30,
            textureDescription: "软烂稠小米粥配细碎肝菜末",
            nutritionHighlights: ["血红素铁", "健脾小米油", "高叶酸"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "黄小米", amount: "25克", prepNote: "洗1遍提前浸泡15分钟", isMain: true),
                IngredientItem(name: "熟猪肝泥（或鲜猪肝泡血焯熟剁碎）", amount: "15克", prepNote: "去尽血水无腥苦", isMain: true),
                IngredientItem(name: "菠菜嫩叶", amount: "15克", prepNote: "沸水焯1分钟去草酸剁极碎", isMain: false),
                IngredientItem(name: "核桃油", amount: "2滴", prepNote: "出锅增香", isMain: false)
            ],
            toolsNeeded: ["小砂锅或奶锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "小火慢熬浓稠小米粥", detail: "25 克小米加 180 毫升清水大火煮沸，转最小火虚掩锅盖慢熬 22 分钟至米粒开花黏稠。", durationMinutes: 22, keyTip: "滴 1 滴油同煮能防止小米粥扑锅。"),
                CookingStep(stepNumber: 2, title: "拌入熟猪肝碎与焯水菠菜末", detail: "倒入熟猪肝碎和焯水切碎的菠菜嫩叶，搅匀小火再煮 2 分钟至彻底滚透，关火滴核桃油即可。", durationMinutes: 3, keyTip: "菠菜焯水去草酸后口感清甜且不影响猪肝铁质吸收。")
            ],
            ageAdaptationTip: "8月龄用细腻猪肝泥；10月龄以上用细碎猪肝末锻炼咀嚼。",
            storageAndSafetyTip: "猪肝每周 1-2 次即可，切勿天天过量。",
            videoTutorial: nil
        ),

        // MARK: 57. 鲜嫩鲈鱼豆腐稠粥 (8m+)
        Recipe(
            id: "r57",
            title: "海鲈鱼嫩豆腐鲜香稠粥",
            subtitle: "鲜活海鲈鱼刺少肉蒜瓣嫩 · 配南豆腐双重补钙补脑",
            imageName: "r57",
            minMonth: 8,
            maxMonth: 20,
            category: .staple,
            mealTimeSuggestion: "午餐正餐主食",
            prepMinutes: 30,
            textureDescription: "软糯稠粥配细嫩鱼茸豆腐丁",
            nutritionHighlights: ["优质DHA", "双重高钙", "刺少肉嫩"],
            allergenTags: [.fish, .soy],
            ingredients: [
                IngredientItem(name: "东北大米或胚芽米", amount: "25克", prepNote: "提前浸泡20分钟", isMain: true),
                IngredientItem(name: "新鲜海鲈鱼背肉", amount: "25克", prepNote: "仅取鱼背厚肉，蒸熟仔细捻碎摸刺", isMain: true),
                IngredientItem(name: "南豆腐（嫩豆腐）", amount: "25克", prepNote: "焯水后切 0.4cm 细丁", isMain: false),
                IngredientItem(name: "生姜", amount: "1片", prepNote: "蒸鱼去腥", isMain: false)
            ],
            toolsNeeded: ["砂锅", "蒸锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "熬制软烂七倍白粥", detail: "浸泡好的大米加 180 毫升清水小火熬 22 分钟至浓稠绵软。", durationMinutes: 22, keyTip: "粥要熬得浓稠挂勺才能提供足够热量。"),
                CookingStep(stepNumber: 2, title: "鲈鱼蒸熟二次摸刺与豆腐入粥", detail: "海鲈鱼背肉贴姜片蒸 7 分钟全熟，用手指反复捻碎确认零鱼刺；与焯过水的嫩豆腐小丁一同倒入白粥小火煮 2 分钟融合即可。", durationMinutes: 8, keyTip: "海鲈鱼比淡水鲈鱼刺更少、泥腥味更轻，是宝宝鱼粥性价比之选。")
            ],
            ageAdaptationTip: "8月龄将豆腐压成细蓉、鱼肉捻成细丝；12月龄以上保留 0.6cm 豆腐丁和鱼小块。",
            storageAndSafetyTip: "给婴幼儿吃任何鱼肉，都必须在蒸熟后用指腹逐粒按压检查，确保 100% 无暗刺。",
            videoTutorial: nil
        ),

        // MARK: 58. 山药红枣健脾小米粥 (8m+)
        Recipe(
            id: "r58",
            title: "铁棍山药红枣健脾小米粥",
            subtitle: "中式传统养胃金粥 · 绵糯山药丁配去皮香甜红枣",
            imageName: "r58",
            minMonth: 8,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "早餐或晚餐养胃主食",
            prepMinutes: 28,
            textureDescription: "金黄黏稠软烂颗粒粥",
            nutritionHighlights: ["健脾养胃", "天然枣香", "无蛋奶低敏"],
            allergenTags: [.yam],
            ingredients: [
                IngredientItem(name: "黄小米", amount: "25克", prepNote: "洗净浸泡15分钟", isMain: true),
                IngredientItem(name: "铁棍山药", amount: "35克", prepNote: "戴手套去皮切 0.4cm 小丁", isMain: true),
                IngredientItem(name: "大红枣", amount: "2颗", prepNote: "煮软后去皮去核剁成细枣肉末", isMain: false)
            ],
            toolsNeeded: ["一次性手套", "小砂锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "小米与山药细丁同锅小火慢熬", detail: "小米加 190 毫升清水烧开，下入铁棍山药小丁转最小火熬煮 20 分钟至小米开花、山药入口即化。", durationMinutes: 22, keyTip: "铁棍山药煮入粥中会释出黏液多糖，让粥格外浓滑香甜。"),
                CookingStep(stepNumber: 2, title: "加入去皮去核红枣细肉末", detail: "红枣另煮 5 分钟剥净外皮剔核剁碎，拌入山药小米粥中再滚 2 分钟即可关火。", durationMinutes: 4, keyTip: "务必剥除红枣外皮，防止粘住宝宝嗓子。")
            ],
            ageAdaptationTip: "8-9月龄山药切 0.3cm 细末；1岁以上切 0.6cm 软糯小丁。",
            storageAndSafetyTip: "宝宝轻微积食、换季胃口偏弱时，一碗温热山药小米粥温和又好消化。",
            videoTutorial: nil
        ),

        // MARK: 59. 鸡肉玉米软烂面 (8m+)
        Recipe(
            id: "r59",
            title: "清甜玉米汁嫩鸡肉细软面",
            subtitle: "金黄甜玉米汁当面汤 · 鸡胸肉绒滑嫩不塞牙",
            imageName: "r14",
            minMonth: 8,
            maxMonth: 18,
            category: .staple,
            mealTimeSuggestion: "午餐正餐主食",
            prepMinutes: 20,
            textureDescription: "金黄浓汤软烂碎面",
            nutritionHighlights: ["叶黄素护眼", "低脂高蛋白", "香甜浓汤"],
            allergenTags: [.wheat],
            ingredients: [
                IngredientItem(name: "婴幼儿无盐细面条", amount: "20克", prepNote: "折成 1cm 短段", isMain: true),
                IngredientItem(name: "鸡小胸肉", amount: "20克", prepNote: "生剁细肉绒加1小勺水淀粉抓嫩", isMain: true),
                IngredientItem(name: "鲜甜玉米粒", amount: "35克", prepNote: "加150ml清水打浆过筛去皮得金黄玉米汤", isMain: true),
                IngredientItem(name: "青菜碎（可选）", amount: "10克", prepNote: "焯水切碎点缀", isMain: false)
            ],
            toolsNeeded: ["辅食机", "细目滤网", "小奶锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "打鲜玉米浆过筛熬金黄汤底", detail: "甜玉米粒加 180 毫升清水打碎并用细滤网滤去玉米皮，把金黄玉米汁倒入奶锅小火煮沸（边煮边搅防糊底）。", durationMinutes: 6, keyTip: "用过滤甜玉米汁直接煮面，免高汤免盐巴都自带奶甜香！"),
                CookingStep(stepNumber: 2, title: "煮软面条并滑散嫩鸡肉绒", detail: "下入短面条小火煮 5 分钟至软烂，转微火倒入浆嫩的鸡肉绒迅速划散煮 2 分钟至全熟，撒青菜碎即成。", durationMinutes: 8, keyTip: "生鸡肉绒裹薄淀粉下锅最滑嫩，绝不塞牙。")
            ],
            ageAdaptationTip: "8-10月龄过滤玉米汁煮短碎面；14月龄以上可留少许去衣嫩玉米碎增加嚼感。",
            storageAndSafetyTip: "玉米汁富含淀粉容易沉底粘锅，熬煮时保持中小火勤搅拌。",
            videoTutorial: nil
        ),

        // MARK: 60. 西兰花土豆蛋黄软饼 (8m+)
        Recipe(
            id: "r60",
            title: "西兰花土豆蛋黄手抓软饼",
            subtitle: "8月龄手指食物入门饼 · 绵软不硬无面粉麸质",
            imageName: "r21",
            minMonth: 8,
            maxMonth: 24,
            category: .fingerFood,
            mealTimeSuggestion: "自主进食练习或下午点心",
            prepMinutes: 20,
            textureDescription: "外微金黄内里绵软小圆饼",
            nutritionHighlights: ["无小麦麸质", "锻炼手抓", "高维C+卵磷脂"],
            allergenTags: [.eggYolk],
            ingredients: [
                IngredientItem(name: "黄心土豆", amount: "60克", prepNote: "去皮切片蒸熟压成细腻泥", isMain: true),
                IngredientItem(name: "西兰花顶端花蕾", amount: "20克", prepNote: "焯水1分钟剁极细碎", isMain: true),
                IngredientItem(name: "生鸡蛋黄", amount: "1颗", prepNote: "1岁内仅用蛋黄增香黏合", isMain: true),
                IngredientItem(name: "玉米淀粉", amount: "8克", prepNote: "帮助定型不散，对小麦过敏友好", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "平底不粘锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "土豆蒸熟压泥拌入蛋黄与西兰花", detail: "蒸软的土豆压成泥，趁微温加入 1 颗生蛋黄、焯水剁碎的西兰花蕾和 8 克玉米淀粉充分拌匀成绵软泥团。", durationMinutes: 15, keyTip: "土豆泥别太烫时加蛋黄，免得提前烫熟结块。"),
                CookingStep(stepNumber: 2, title: "平底锅薄油小火水煎焖熟", detail: "手上蘸水团成硬币厚小圆饼，不粘锅薄刷油小火煎 2 分钟翻面，锅边淋一勺清水盖盖焖 2 分钟至熟透即软嫩出锅。", durationMinutes: 5, keyTip: "用牙龈一抿就能化开，非常适合8-9月龄刚练手抓的宝宝。")
            ],
            ageAdaptationTip: "8-9月龄摊成直径 4cm 薄软饼切条抓握；12月龄以上可用全蛋制作更蓬松。",
            storageAndSafetyTip: "全程最小火慢煎避免焦黑。",
            videoTutorial: nil
        ),

        // MARK: 61. 牛肉洋葱胡萝卜稠粥 (8m+)
        Recipe(
            id: "r61",
            title: "甜洋葱牛肉胡萝卜高铁稠粥",
            subtitle: "紫皮洋葱慢炖出焦糖甜香 · 红肉补铁香浓不腥",
            imageName: "r19",
            minMonth: 8,
            maxMonth: 20,
            category: .staple,
            mealTimeSuggestion: "午餐正餐主食",
            prepMinutes: 30,
            textureDescription: "软糯颗粒稠粥配细牛肉末",
            nutritionHighlights: ["血红素铁+锌", "洋葱天然甜", "能量充足"],
            allergenTags: [.beef],
            ingredients: [
                IngredientItem(name: "大米", amount: "25克", prepNote: "淘洗浸泡20分钟", isMain: true),
                IngredientItem(name: "牛里脊肉", amount: "25克", prepNote: "逆纹剁极细肉末加1勺清水抓匀", isMain: true),
                IngredientItem(name: "胡萝卜", amount: "15克", prepNote: "擦细丝切极细碎", isMain: false),
                IngredientItem(name: "洋葱", amount: "10克", prepNote: "切极细末，煮熟后无辛辣只剩清甜", isMain: false),
                IngredientItem(name: "牛油果油", amount: "2滴", prepNote: "小火煸炒胡萝卜洋葱增香", isMain: false)
            ],
            toolsNeeded: ["小不粘炖锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "微油煸软洋葱胡萝卜激出甜香", detail: "小锅滴 2 滴油最小火将洋葱碎和胡萝卜碎煸炒 2 分钟至洋葱透明变甜，倒入抓了水的牛肉末划散变色。", durationMinutes: 5, keyTip: "洋葱受热后辛辣挥发，变成天然的甜味剂和去腥神器！"),
                CookingStep(stepNumber: 2, title: "倒入泡好大米加水小火熬稠粥", detail: "倒入浸泡好的大米和 180 毫升开水，煮沸后转最小火慢熬 22 分钟至米粒软烂、牛肉酥嫩即可。", durationMinutes: 24, keyTip: "加开水直接熬煮能让牛肉保持松嫩不发紧。")
            ],
            ageAdaptationTip: "8月龄肉末打成细茸；10-12月龄保留细小肉粒锻炼咀嚼。",
            storageAndSafetyTip: "洋葱少量提味（10g以内）即可，不会刺激宝宝肠胃。",
            videoTutorial: nil
        ),

        // MARK: 62. 鲜虾冬瓜细软面 (8m+)
        Recipe(
            id: "r62",
            title: "鲜虾仁冬瓜清润细软面",
            subtitle: "夏秋清淡爽口海鲜汤面 · 鲜虾提鲜零盐巴也光盘",
            imageName: "r11",
            minMonth: 8,
            maxMonth: 20,
            category: .staple,
            mealTimeSuggestion: "午餐或晚餐汤面",
            prepMinutes: 18,
            textureDescription: "软烂细面配透亮冬瓜碎与粉嫩虾末",
            nutritionHighlights: ["高钙高蛋白", "清润补水", "天然鲜味"],
            allergenTags: [.wheat, .shellfish],
            ingredients: [
                IngredientItem(name: "婴幼儿无盐细面条", amount: "20克", prepNote: "折成 1cm 短段", isMain: true),
                IngredientItem(name: "鲜虾仁", amount: "25克（约3只大虾）", prepNote: "挑净双虾线贴姜片去腥，剁成细虾碎", isMain: true),
                IngredientItem(name: "嫩冬瓜", amount: "30克", prepNote: "去皮去瓤切极薄小碎丁", isMain: true),
                IngredientItem(name: "核桃油", amount: "2滴", prepNote: "出锅滴入", isMain: false)
            ],
            toolsNeeded: ["小奶锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "冬瓜丁煮软出清甜汤底后下面条", detail: "240 毫升清水煮开先下冬瓜细丁煮 3 分钟至半透明，接着撒入短面条中小火煮 5 分钟至软烂。", durationMinutes: 8, keyTip: "冬瓜先煮透明宝宝才咬得动。"),
                CookingStep(stepNumber: 2, title: "最后滑入鲜虾碎变粉即关火", detail: "倒入剁好的鲜虾仁碎迅速划散，煮 2 分钟至全部变粉红熟透即可关火滴核桃油。", durationMinutes: 3, keyTip: "虾仁最后下锅保持鲜嫩弹滑不缩硬。")
            ],
            ageAdaptationTip: "8-9月龄虾仁剁成极细虾蓉；12月龄以上切 0.6cm 小虾段。",
            storageAndSafetyTip: "确认宝宝对虾蟹类已排敏无异常再食用。",
            videoTutorial: nil
        ),

        // MARK: 63. 奶香红薯鸡蛋黄蒸布丁 (8m+)
        Recipe(
            id: "r63",
            title: "焦糖色红薯蛋黄嫩蒸布丁",
            subtitle: "入口即化免烤箱甜品 · 红薯自带蜜甜零蔗糖",
            imageName: "r63",
            minMonth: 8,
            maxMonth: 24,
            category: .fingerFood,
            mealTimeSuggestion: "下午茶加餐点心",
            prepMinutes: 25,
            textureDescription: "双皮奶般嫩滑布丁状",
            nutritionHighlights: ["零糖健康甜品", "卵磷脂+胡萝卜素", "免烤箱蒸制"],
            allergenTags: [.eggYolk, .dairy],
            ingredients: [
                IngredientItem(name: "熟红薯泥", amount: "40克", prepNote: "红心蜜薯蒸熟压泥", isMain: true),
                IngredientItem(name: "新鲜生鸡蛋黄", amount: "1颗", prepNote: "1岁内仅取蛋黄避开蛋清", isMain: true),
                IngredientItem(name: "配方奶（1岁+可用纯牛奶）", amount: "70毫升", prepNote: "温热奶液更容易融合顺滑", isMain: true)
            ],
            toolsNeeded: ["蒸锅", "细滤网", "陶瓷布丁碗"],
            steps: [
                CookingStep(stepNumber: 1, title: "红薯泥、蛋黄与奶液搅匀过筛", detail: "熟红薯泥加入 1 颗生蛋黄和 70 毫升配方奶充分搅匀，用细滤网过滤 2 遍倒入陶瓷小碗，撇净表面浮泡。", durationMinutes: 6, keyTip: "过筛 2 遍是布丁嫩如双皮奶的秘密！"),
                CookingStep(stepNumber: 2, title: "扣盘中小火蒸12分钟焖3分钟", detail: "碗口倒扣小盘防滴水，水开后转中小火蒸 12 分钟，关火虚焖 3 分钟即可勺舀食用。", durationMinutes: 15, keyTip: "温热吃奶香扑鼻，宝宝接受度极高。")
            ],
            ageAdaptationTip: "8-11月龄用配方奶+纯蛋黄；12月龄以上可用全蛋+纯牛奶。",
            storageAndSafetyTip: "若宝宝对牛奶蛋白过敏请在设置中勾选“牛奶/乳制品”，本方将自动屏蔽。",
            videoTutorial: nil
        ),

        // MARK: 64. 黑芝麻核桃补脑米糊 (8m+)
        Recipe(
            id: "r64",
            title: "现磨熟黑芝麻核桃浓香米糊",
            subtitle: "补钙黑芝麻配补脑核桃 · 浓香丝滑润肠乌发",
            imageName: "r64",
            minMonth: 8,
            maxMonth: 36,
            category: .puree,
            mealTimeSuggestion: "早餐或下午加餐拌米糊/白粥",
            prepMinutes: 10,
            textureDescription: "细腻浓郁坚果米糊",
            nutritionHighlights: ["超高植物钙", "Omega-3益脑", "香浓润肠"],
            allergenTags: [.sesame, .treeNut],
            ingredients: [
                IngredientItem(name: "婴儿高铁米粉（或浓白粥）", amount: "15克", prepNote: "45℃温水冲调顺滑", isMain: true),
                IngredientItem(name: "纯熟黑芝麻酱（无糖无盐）", amount: "3克（约半小勺）", prepNote: "认准配料表仅“100%黑芝麻”，切忌整粒喂防不消化", isMain: true),
                IngredientItem(name: "熟核桃仁粉（去涩皮细磨）", amount: "3克（约半小勺）", prepNote: "开水烫去褐色核桃衣烘熟磨极细粉", isMain: false)
            ],
            toolsNeeded: ["辅食碗", "研磨机（若自磨核桃粉）"],
            steps: [
                CookingStep(stepNumber: 1, title: "冲调顺滑温热高铁米糊底", detail: "用 65 毫升 45℃ 温开水将 15 克高铁米粉调匀至酸奶状。", durationMinutes: 3, keyTip: "也可直接拌入熬好的热白粥或燕麦糊中。"),
                CookingStep(stepNumber: 2, title: "淋入纯黑芝麻酱与极细核桃粉搅匀", detail: "加入半小勺无糖黑芝麻酱和极细熟核桃粉顺时针拌匀即可喂食。", durationMinutes: 2, keyTip: "坚果与芝麻油脂高，每次总共半勺到一小勺即可，避免消化不良。")
            ],
            ageAdaptationTip: "8-12月龄务必磨成极细粉或用纯芝麻酱；3岁以内绝不喂整颗或大碎块坚果防气管呛咳！",
            storageAndSafetyTip: "芝麻和树坚果均为常见高敏食材，初次尝试请分开单独少量排敏 3 天。",
            videoTutorial: nil
        ),

        // MARK: 65. 猪肉白菜豆腐末稠粥 (8m+)
        Recipe(
            id: "r65",
            title: "家常猪肉大白菜嫩豆腐稠粥",
            subtitle: "中式经典暖胃三宝粥 · 菜甜肉香豆腐滑，百吃不腻",
            imageName: "r65",
            minMonth: 8,
            maxMonth: 24,
            category: .staple,
            mealTimeSuggestion: "午晚餐皆宜家常正餐",
            prepMinutes: 28,
            textureDescription: "绵软颗粒稠粥配细末",
            nutritionHighlights: ["钙铁均衡", "秋冬润燥白菜", "温和家常味"],
            allergenTags: [.soy],
            ingredients: [
                IngredientItem(name: "大米", amount: "25克", prepNote: "淘洗浸泡20分钟", isMain: true),
                IngredientItem(name: "猪里脊瘦肉", amount: "20克", prepNote: "剁细肉末加少许清水抓散", isMain: true),
                IngredientItem(name: "大白菜嫩菜叶", amount: "20克", prepNote: "焯水30秒切极细碎", isMain: false),
                IngredientItem(name: "南豆腐", amount: "25克", prepNote: "焯水后切极细小丁", isMain: false)
            ],
            toolsNeeded: ["小砂锅或厚底奶锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "慢熬软糯七倍白粥", detail: "大米加 180 毫升清水小火熬煮 20 分钟至米粒开花黏稠。", durationMinutes: 20, keyTip: "大米提前浸泡20分钟能省一半熬粥时间。"),
                CookingStep(stepNumber: 2, title: "依次滑散猪肉末、豆腐丁与白菜碎", detail: "先倒入抓了水的猪肉末迅速搅散煮 3 分钟全熟，再加嫩豆腐丁和大白菜细碎同煮 2 分钟至软烂融合即可。", durationMinutes: 6, keyTip: "大白菜煮软后自带清甜鲜味，无需加盐。")
            ],
            ageAdaptationTip: "8-9月龄剁成细末；12月龄以上升级为猪肉白菜豆腐软饭。",
            storageAndSafetyTip: "豆腐与肉类搭配实现动植物蛋白互补，营养吸收更全面。",
            videoTutorial: nil
        ),

        // MARK: 66. 苹果燕麦无糖手指条 (8m+)
        Recipe(
            id: "r66",
            title: "烤苹果纯燕麦无糖磨牙软条",
            subtitle: "无蛋无奶无面粉手指点心 · 缓解出牙期牙龈痒",
            imageName: "r66",
            minMonth: 8,
            maxMonth: 24,
            category: .fingerFood,
            mealTimeSuggestion: "下午磨牙加餐或外出零食",
            prepMinutes: 25,
            textureDescription: "外微韧内湿软长条（不易掉渣）",
            nutritionHighlights: ["无蛋无奶无麸质", "缓解出牙不适", "零糖纯果甜"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "甜苹果", amount: "80克", prepNote: "去皮去核擦成细果泥（保留果汁）", isMain: true),
                IngredientItem(name: "纯即食燕麦片", amount: "45克", prepNote: "用料理机稍微打碎成粗燕麦粉更细腻", isMain: true),
                IngredientItem(name: "熟香蕉（可选）", amount: "20克", prepNote: "增加软糯黏合度", isMain: false)
            ],
            toolsNeeded: ["擦丝器", "烤箱或空气炸锅（无烤箱可用平底锅小火烙）"],
            steps: [
                CookingStep(stepNumber: 1, title: "苹果泥与燕麦碎拌匀静置吸水", detail: "苹果擦泥（带汁）与打碎的燕麦片充分拌匀，静置 8 分钟让燕麦充分吸饱苹果汁变成不粘手的软团。", durationMinutes: 10, keyTip: "无需加一滴油和一粒糖，靠果胶自然成团！"),
                CookingStep(stepNumber: 2, title: "整形成手指条低温烤熟或平底锅烙熟", detail: "铺硅油纸将燕麦团压成 1cm 厚长方形并切成长约 6cm 的手指条；烤箱 165℃ 烤 15 分钟（或平底锅无油最小火两面各烙 4 分钟）至表面微黄内里湿软即可。", durationMinutes: 15, keyTip: "烤好微温给宝宝攥在手里啃咬，香甜不粘手还帮磨牙！")
            ],
            ageAdaptationTip: "8-10月龄烤得偏湿软易于牙龈抿碎；12月龄以上可多烤3分钟略带嚼劲。",
            storageAndSafetyTip: "全程无蛋、无奶、无小麦、无坚果，多敏宝宝也能开心享受自主抓握点心。",
            videoTutorial: nil
        ),

        // MARK: 67. 紫薯铁棍山药无糖小蒸糕 (9m+, 含视频)
        Recipe(
            id: "r67",
            title: "双色紫薯铁棍山药无糖蒸糕",
            subtitle: "零面粉高颜值紫白分层 · 花青素配健脾山药蓬松软糯",
            imageName: "r16",
            minMonth: 9,
            maxMonth: 30,
            category: .fingerFood,
            mealTimeSuggestion: "早餐手指主食或下午茶",
            prepMinutes: 28,
            textureDescription: "云朵般蓬松双色方块",
            nutritionHighlights: ["无小麦麸质", "花青素+健脾", "零糖零油"],
            allergenTags: [.yam, .eggYolk],
            ingredients: [
                IngredientItem(name: "生铁棍山药", amount: "70克", prepNote: "戴手套去皮切小段", isMain: true),
                IngredientItem(name: "熟紫薯泥", amount: "30克", prepNote: "紫薯提前蒸熟压泥", isMain: true),
                IngredientItem(name: "生鸡蛋黄", amount: "2颗", prepNote: "1岁以上可用1个全蛋替代", isMain: true),
                IngredientItem(name: "配方奶或温开水", amount: "15毫升", prepNote: "调节紫薯层湿度", isMain: false)
            ],
            toolsNeeded: ["辅食机", "耐高温蒸碗", "蒸锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "生山药加蛋黄高速搅打3分钟充气", detail: "生铁棍山药段加 2 颗生蛋黄和 15 毫升温水入辅食机高速连续搅打 3 分钟，至蓬松发白布满细密气泡。", durationMinutes: 4, keyTip: "打发充分才能零面粉零泡打粉蒸出蓬松感！"),
                CookingStep(stepNumber: 2, title: "分出一半拌入紫薯泥双色入模", detail: "取一半山药蛋糊拌匀熟紫薯泥。模具刷薄油铺油纸，先倒白色山药糊再轻铺紫色糊，覆耐高温保鲜膜扎小孔。", durationMinutes: 3, keyTip: "分层铺入出锅切开超漂亮，宝宝一眼就被吸引。"),
                CookingStep(stepNumber: 3, title: "冷水上锅大火蒸18分钟虚焖3分钟", detail: "水开后中大火蒸 18 分钟，关火焖 3 分钟防回缩，温凉脱模切成一口小方块即可。", durationMinutes: 21, keyTip: "切块大小约 1.8cm 见方，方便9-10月龄宝宝练习抓握。")
            ],
            ageAdaptationTip: "9-11月龄用 2 颗纯蛋黄制作；12月龄以上用 1 个全蛋更蓬松Q弹。",
            storageAndSafetyTip: "当天吃完最松软，冷藏后复蒸 3 分钟即恢复宣软。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r67",
                durationText: "00:15 分步演示",
                summaryTitle: "零面粉高颜值紫白双色山药蒸糕打发与蒸制法",
                bilibiliSearchKeyword: "宝宝辅食 紫薯山药蒸糕",
                xiachufangSearchKeyword: "无面粉紫薯山药蒸糕"
            )
        ),

        // MARK: 68. 鲜嫩鸡肉胡萝卜自制软香肠 (9m+, 含视频)
        Recipe(
            id: "r68",
            title: "零添加鸡肉胡萝卜蒸小香肠",
            subtitle: "完胜市售高钠淀粉肠 · 95%纯肉蒸制软嫩好抓握",
            imageName: "r18",
            minMonth: 9,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "手抓肉类主菜或外出便携餐",
            prepMinutes: 28,
            textureDescription: "Q弹柔嫩手指粗细蒸肉肠",
            nutritionHighlights: ["零亚硝酸盐零钠", "95%高蛋白纯肉", "外出便携"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "新鲜鸡胸肉（或去皮鸡腿肉）", amount: "100克", prepNote: "鸡腿肉更嫩多汁，去筋切小块", isMain: true),
                IngredientItem(name: "胡萝卜", amount: "20克", prepNote: "焯软切极细小碎丁", isMain: false),
                IngredientItem(name: "玉米淀粉", amount: "8克", prepNote: "锁汁赋弹，无麸质", isMain: false),
                IngredientItem(name: "温葱姜水", amount: "20毫升", prepNote: "去腥让肉肠多汁不干", isMain: false),
                IngredientItem(name: "核桃油", amount: "3滴", prepNote: "顺滑提香", isMain: false)
            ],
            toolsNeeded: ["辅食料理机", "裱花袋（或保鲜袋剪口）", "硅胶香肠模具（或硅油纸糖果卷）", "蒸锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "鸡肉加葱姜水打成极细黏稠肉泥", detail: "鸡肉块与 20 毫升葱姜水、8 克玉米淀粉和 3 滴核桃油一起入料理机高速搅打 1.5 分钟至呈黏弹粉白肉糜，拌入熟胡萝卜极细碎。", durationMinutes: 5, keyTip: "打得越细腻有黏性，蒸出的肉肠越光滑不散渣。"),
                CookingStep(stepNumber: 2, title: "挤入香肠模具或锡纸卷成手指粗细", detail: "肉泥装入裱花袋剪小口，均匀挤入刷薄油的硅胶香肠模具（若无模具，挤在硅油纸上卷成糖果状拧紧两头）。", durationMinutes: 4, keyTip: "轻轻震两下排出内部气泡，肉肠切面才平整紧实。"),
                CookingStep(stepNumber: 3, title: "冷水上锅大火蒸18分钟放温切段", detail: "水开后大火蒸 16-18 分钟至中心全熟，脱模晾温。9-12月龄务必纵向剖开成半圆柱条再切段防圆截面呛噎！", durationMinutes: 18, keyTip: "香肠类圆柱食物给小宝宝吃务必“竖切一刀”变半圆形，防噎安全第一！")
            ],
            ageAdaptationTip: "9-12月龄竖剖切条手抓；1岁半以上可切片煎至两面微金黄配炒饭。",
            storageAndSafetyTip: "一次做 6-8 根密封冷冻可存 2 周，零盐零添加剂比超市儿童肠健康百倍。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r68",
                durationText: "00:15 分步演示",
                summaryTitle: "零添加纯肉自制宝宝鸡肉胡萝卜蒸香肠全流程",
                bilibiliSearchKeyword: "宝宝辅食 自制鸡肉香肠",
                xiachufangSearchKeyword: "宝宝无添加鸡肉香肠"
            )
        ),

        // MARK: 69. 番茄鳕鱼豆腐羹配软饭 (9m+)
        Recipe(
            id: "r69",
            title: "浓汤番茄银鳕鱼嫩豆腐烩软饭",
            subtitle: "酸甜滑嫩一碗全营养 · 汤汁裹饭不卡喉宝宝大口吃",
            imageName: "r24",
            minMonth: 9,
            maxMonth: 24,
            category: .staple,
            mealTimeSuggestion: "午餐或晚餐主力正餐",
            prepMinutes: 22,
            textureDescription: "湿润酸甜浓汁裹软饭与鱼茸豆腐",
            nutritionHighlights: ["深海DHA+高钙", "酸甜开胃", "滑润好吞咽"],
            allergenTags: [.fish, .soy, .tomato],
            ingredients: [
                IngredientItem(name: "银鳕鱼或真鳕鱼肉", amount: "30克", prepNote: "柠檬去腥切小丁并仔细查刺", isMain: true),
                IngredientItem(name: "自然红熟番茄", amount: "60克", prepNote: "烫水剥皮切细丁", isMain: true),
                IngredientItem(name: "南豆腐", amount: "30克", prepNote: "焯水切 0.5cm 小丁", isMain: false),
                IngredientItem(name: "熟软米饭", amount: "60克", prepNote: "温热软饭", isMain: true),
                IngredientItem(name: "水淀粉", amount: "2克淀粉+15ml水", prepNote: "薄芡让汤汁挂住米饭与鱼肉", isMain: false)
            ],
            toolsNeeded: ["小不粘炖锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "番茄去皮炒红汁加水煮沸", detail: "锅刷薄油小火将去皮番茄丁炒化出浓红汁，加 150 毫升清水烧开。", durationMinutes: 5, keyTip: "炒到番茄完全化沙汤汁才浓醇。"),
                CookingStep(stepNumber: 2, title: "下鳕鱼与豆腐煮熟勾薄芡浇软饭", detail: "放入嫩豆腐丁和鳕鱼小块中火煮 4 分钟至鱼肉雪白熟透，淋入薄水淀粉搅匀收浓，直接浇拌在温热软米饭上即可。", durationMinutes: 7, keyTip: "勾一点点薄芡后豆腐和鱼肉滑溜溜的，宝宝一勺接一勺。")
            ],
            ageAdaptationTip: "9-10月龄将鱼肉压成小瓣配软烂稠饭；12月龄以上留小块鱼丁。",
            storageAndSafetyTip: "再次确保鳕鱼无刺、番茄已去皮。",
            videoTutorial: nil
        ),

        // MARK: 70. 猪肝时蔬芝麻拌软面 (9m+)
        Recipe(
            id: "r70",
            title: "香浓黑芝麻猪肝时蔬拌软面",
            subtitle: "补铁猪肝配高钙熟芝麻 · 干拌软面锻炼自主手抓与咀嚼",
            imageName: "r11",
            minMonth: 9,
            maxMonth: 24,
            category: .staple,
            mealTimeSuggestion: "午餐干拌主食面",
            prepMinutes: 18,
            textureDescription: "微润不坨软烂短面条",
            nutritionHighlights: ["铁钙双补", "锻炼自主进食", "喷香不寡淡"],
            allergenTags: [.wheat, .sesame],
            ingredients: [
                IngredientItem(name: "婴幼儿无盐细面条", amount: "25克", prepNote: "折成 2-3cm 段", isMain: true),
                IngredientItem(name: "熟猪肝泥（或自制猪肝绒粉）", amount: "12克", prepNote: "提前去腥蒸熟", isMain: true),
                IngredientItem(name: "油菜或西兰花碎", amount: "20克", prepNote: "焯水切碎", isMain: false),
                IngredientItem(name: "熟黑芝麻酱（无糖无盐）", amount: "3克", prepNote: "加1勺热面汤澥开成浓香拌面酱", isMain: false)
            ],
            toolsNeeded: ["小煮锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "煮软面条并留两勺原面汤", detail: "宽水将短面条煮至软烂无硬芯捞出控水，碗底留 2 勺温热面汤。", durationMinutes: 7, keyTip: "用热面汤把纯黑芝麻酱澥成酸奶状，拌面顺滑不粘嘴。"),
                CookingStep(stepNumber: 2, title: "拌入芝麻酱、猪肝绒与翠绿青菜碎", detail: "趁热将澥开的黑芝麻酱、熟猪肝绒和焯熟青菜碎与软面条充分翻拌均匀即可。", durationMinutes: 3, keyTip: "干拌面条比汤面更适合 9-12 月龄宝宝自己用手抓或学用叉子吃！")
            ],
            ageAdaptationTip: "9-10月龄面条折 2cm；12月龄以上可留 4cm 锻炼吸溜。",
            storageAndSafetyTip: "黑芝麻酱务必选配料表纯 100% 芝麻的零糖零盐款。",
            videoTutorial: nil
        ),

        // MARK: 71. 南瓜芝士土豆小圆球 (9m+)
        Recipe(
            id: "r71",
            title: "低钠芝士南瓜土豆绵软球",
            subtitle: "补钙原制奶酪拉丝小惊喜 · 一口绵密宝宝抢着抓",
            imageName: "r27",
            minMonth: 9,
            maxMonth: 30,
            category: .fingerFood,
            mealTimeSuggestion: "下午补钙点心或早餐配菜",
            prepMinutes: 22,
            textureDescription: "外软内润绵密小圆球",
            nutritionHighlights: ["原制奶酪高钙", "天然南瓜甜", "手眼协调训练"],
            allergenTags: [.dairy],
            ingredients: [
                IngredientItem(name: "黄心土豆", amount: "50克", prepNote: "去皮切片蒸熟压泥", isMain: true),
                IngredientItem(name: "贝贝南瓜", amount: "40克", prepNote: "去皮蒸熟压泥", isMain: true),
                IngredientItem(name: "低钠原制马苏里拉奶酪碎", amount: "8克", prepNote: "认准配料表首位生牛乳、无磷酸盐再制奶酪", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "烤箱或微波炉/平底锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "土豆南瓜蒸熟混合压成干湿适中薯泥", detail: "贝贝南瓜与土豆切片蒸 15 分钟，倒净碗底水汽趁热压成细腻金黄双薯泥。", durationMinutes: 16, keyTip: "贝贝南瓜水分少、粉糯易成团，做小圆球最佳。"),
                CookingStep(stepNumber: 2, title: "包入少许低钠原制奶酪碎微热融化", detail: "戴手套取 15 克薯泥压扁，中心放一小撮低钠原制奶酪碎收口团成圆球（约2.5cm），上蒸锅复蒸 3 分钟（或 170℃ 烤 6 分钟）至奶酪融化即可，吃前压微扁防整颗吞咽。", durationMinutes: 6, keyTip: "给宝宝买奶酪一定要区分“原制奶酪”与高钠“再制干酪”，选钙钠比高的原制款！")
            ],
            ageAdaptationTip: "9-11月龄捏成扁圆小饼状更安全；12月龄以上团成小圆球。",
            storageAndSafetyTip: "奶酪本身含天然钠，1岁内每次用量控制在 5-10 克以内即可。",
            videoTutorial: nil
        ),

        // MARK: 72. 鲜虾西兰花山药小软饼 (9m+)
        Recipe(
            id: "r72",
            title: "鲜虾西兰花铁棍山药小软饼",
            subtitle: "免蛋免小麦海鲜手指饼 · 山药黏液天然成型嫩滑弹牙",
            imageName: "r25",
            minMonth: 9,
            maxMonth: 30,
            category: .fingerFood,
            mealTimeSuggestion: "正餐手指主食或加餐",
            prepMinutes: 22,
            textureDescription: "外微金黄内里弹嫩软饼",
            nutritionHighlights: ["无蛋无小麦", "高钙高蛋白", "健脾助消化"],
            allergenTags: [.shellfish, .yam],
            ingredients: [
                IngredientItem(name: "鲜虾仁", amount: "45克（约5只大虾）", prepNote: "去壳挑双虾线，柠檬去腥", isMain: true),
                IngredientItem(name: "生铁棍山药", amount: "50克", prepNote: "戴手套去皮切小块", isMain: true),
                IngredientItem(name: "西兰花花蕾", amount: "20克", prepNote: "焯水1分钟剁碎", isMain: false),
                IngredientItem(name: "玉米淀粉", amount: "6克", prepNote: "略增稠防散", isMain: false)
            ],
            toolsNeeded: ["辅食料理机", "平底不粘锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "虾仁与生山药同打成细腻鲜糊", detail: "虾仁与生铁棍山药块入辅食机搅打 1 分钟至细腻顺滑，拌入焯水西兰花碎和 6 克玉米淀粉。", durationMinutes: 6, keyTip: "生山药自带黏性，完全不用加鸡蛋和小麦面粉也能煎出松软不散的小饼！"),
                CookingStep(stepNumber: 2, title: "平底锅薄油小火水煎焖熟", detail: "不粘锅薄刷油小火舀成小圆饼，盖盖煎 2 分钟翻面，沿锅边滴一勺水再焖煎 3 分钟至熟透弹软即可。", durationMinutes: 8, keyTip: "鸡蛋与小麦双敏宝宝的手指食物救星！")
            ],
            ageAdaptationTip: "9-10月龄摊得小巧薄软；12月龄以上可留少许虾仁小丁增加弹牙口感。",
            storageAndSafetyTip: "山药彻底煎焖熟透后无致痒黏液，请放心食用。",
            videoTutorial: nil
        ),

        // MARK: 73. 瘦肉香菇青菜软烂焖饭 (9m+)
        Recipe(
            id: "r73",
            title: "鲜香菇瘦肉小油菜软烂焖饭",
            subtitle: "零敏经典中式一锅软饭 · 鲜菇肉汁浸润每颗软米",
            imageName: "r30",
            minMonth: 9,
            maxMonth: 24,
            category: .staple,
            mealTimeSuggestion: "午餐或晚餐主力正餐",
            prepMinutes: 25,
            textureDescription: "湿润松软三倍水软饭",
            nutritionHighlights: ["零八大高敏原", "血红素铁+菌菇鲜", "营养均衡"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "熟软米饭", amount: "65克", prepNote: "偏湿软米饭", isMain: true),
                IngredientItem(name: "猪里脊肉末", amount: "25克", prepNote: "加1勺清水抓散防结团", isMain: true),
                IngredientItem(name: "鲜香菇伞盖", amount: "15克", prepNote: "焯水1分钟切极细碎", isMain: true),
                IngredientItem(name: "小油菜嫩叶", amount: "15克", prepNote: "焯水切碎", isMain: false),
                IngredientItem(name: "核桃油", amount: "3滴", prepNote: "轻煸香菇出鲜", isMain: false)
            ],
            toolsNeeded: ["小不粘奶锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "煸香香菇碎滑散瘦肉末加水炖软", detail: "不粘锅滴油小火煸香香菇碎 1 分钟，下猪肉末迅速划散变白，加 110 毫升清水小火煮 5 分钟出鲜汤。", durationMinutes: 7, keyTip: "鲜香菇微微煸一下香味立刻翻倍。"),
                CookingStep(stepNumber: 2, title: "拌入软米饭焖收汤汁撒青菜碎", detail: "倒入熟软米饭翻拌均匀，盖盖最小火焖 4 分钟吸饱鲜汁，撒入油菜碎拌匀出锅。", durationMinutes: 5, keyTip: "完全不含蛋奶麦鱼虾等常见过敏原，多敏宝宝也能大口干饭！")
            ],
            ageAdaptationTip: "9-10月龄焖得更湿糯；12月龄以上保留颗粒感练勺食。",
            storageAndSafetyTip: "1岁内零盐调味，靠香菇和鲜猪肉本身提鲜。",
            videoTutorial: nil
        ),

        // MARK: 74. 菠菜蛋黄松软小圆饼 (9m+)
        Recipe(
            id: "r74",
            title: "翠绿菠菜蛋黄云朵小软饼",
            subtitle: "解决宝宝挑食不爱吃绿叶菜 · 翠绿高颜值软乎乎",
            imageName: "r23",
            minMonth: 9,
            maxMonth: 24,
            category: .fingerFood,
            mealTimeSuggestion: "早餐或下午手指点心",
            prepMinutes: 16,
            textureDescription: "翠绿蓬松薄软小饼",
            nutritionHighlights: ["巧吃绿叶菜", "叶酸+卵磷脂", "软嫩好嚼"],
            allergenTags: [.eggYolk],
            ingredients: [
                IngredientItem(name: "嫩菠菜叶", amount: "25克", prepNote: "沸水焯1分钟彻底去草酸", isMain: true),
                IngredientItem(name: "新鲜生鸡蛋黄", amount: "2颗", prepNote: "1岁内避开蛋清仅用蛋黄", isMain: true),
                IngredientItem(name: "婴儿高铁米粉（或玉米淀粉）", amount: "15克", prepNote: "用高铁米粉替代面粉既补铁又无麸质", isMain: true),
                IngredientItem(name: "温开水", amount: "20毫升", prepNote: "打菠菜汁用", isMain: false)
            ],
            toolsNeeded: ["辅食机", "平底不粘锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "菠菜焯水与蛋黄米粉同打成翠绿稀糊", detail: "焯水挤干的菠菜叶加 20 毫升温水、2 颗生蛋黄和 15 克高铁米粉一起打成细腻流动的翠绿面糊。", durationMinutes: 5, keyTip: "高铁米粉自带细腻米香，烙出的小饼软糯不硬且无小麦麸质！"),
                CookingStep(stepNumber: 2, title: "不粘锅免油最小火烙成迷你圆饼", detail: "不粘锅开最小火，用小勺滴成直径 4cm 迷你圆饼，表面凝固起小孔后翻面再烙 1 分钟全熟即成。", durationMinutes: 6, keyTip: "不爱吃蔬菜碎的宝宝，看到绿油油的迷你小饼往往会抢着自己抓！")
            ],
            ageAdaptationTip: "9-11月龄用高铁米粉烙得软乎乎；12月龄以上可换低筋面粉配全蛋。",
            storageAndSafetyTip: "菠菜务必先沸水焯 1 分钟去草酸。",
            videoTutorial: nil
        ),

        // MARK: 75. 牛肉番茄土豆浓汤软面 (9m+)
        Recipe(
            id: "r75",
            title: "罗宋风味番茄土豆牛肉软面",
            subtitle: "中式宝宝版酸甜罗宋面 · 绵软土豆汤底浓郁超开胃",
            imageName: "r55",
            minMonth: 9,
            maxMonth: 30,
            category: .staple,
            mealTimeSuggestion: "午餐或晚餐主力正餐",
            prepMinutes: 25,
            textureDescription: "浓稠酸甜汤底配软烂短面与牛肉末",
            nutritionHighlights: ["血红素铁+维C", "高能量碳水", "浓汤开胃"],
            allergenTags: [.beef, .wheat, .tomato],
            ingredients: [
                IngredientItem(name: "婴幼儿无盐细面条", amount: "25克", prepNote: "折成 1.5cm 短段", isMain: true),
                IngredientItem(name: "牛里脊末", amount: "25克", prepNote: "抓1勺清水与少许淀粉嫩化", isMain: true),
                IngredientItem(name: "去皮红熟番茄", amount: "60克", prepNote: "烫水剥皮切细丁", isMain: true),
                IngredientItem(name: "黄心土豆", amount: "30克", prepNote: "切 0.4cm 小薄丁煮化增稠汤底", isMain: false)
            ],
            toolsNeeded: ["小不粘炖锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "番茄炒红汤与土豆丁牛肉末同炖", detail: "薄油小火将去皮番茄丁炒化出红汁，倒入土豆小丁和牛肉末翻炒变色，加 260 毫升开水小火炖 8 分钟至土豆软糯牛肉酥嫩。", durationMinutes: 12, keyTip: "土豆淀粉煮化进番茄红汤里，自然形成罗宋汤般的丝滑浓稠度！"),
                CookingStep(stepNumber: 2, title: "下入宝宝软面条煮透出锅", detail: "下入短面条中小火煮 5-6 分钟至面条吸饱浓汤软烂无硬芯即可关火。", durationMinutes: 6, keyTip: "一碗包含谷物、红肉、薯类、蔬菜四大类营养。")
            ],
            ageAdaptationTip: "9-11月龄牛肉剁细末、面条折短；14月龄以上可留小肉丁和软长面。",
            storageAndSafetyTip: "番茄务必彻底剥皮。",
            videoTutorial: nil
        ),

        // MARK: 76. 丝滑玉米汁鸡肉豆腐羹 (9m+)
        Recipe(
            id: "r76",
            title: "金黄甜玉米鸡肉嫩豆腐羹",
            subtitle: "酒店级宝宝版中式浓羹 · 鲜甜丝滑配软饭绝绝子",
            imageName: "r13",
            minMonth: 9,
            maxMonth: 36,
            category: .ironProtein,
            mealTimeSuggestion: "午餐配软饭或晚餐暖胃汤羹",
            prepMinutes: 20,
            textureDescription: "丝滑金黄浓羹配细腻肉花豆腐丁",
            nutritionHighlights: ["叶黄素+高钙", "双蛋白滋养", "香甜顺滑"],
            allergenTags: [.soy],
            ingredients: [
                IngredientItem(name: "鲜甜玉米粒", amount: "50克", prepNote: "加180ml水打浆过细筛去衣", isMain: true),
                IngredientItem(name: "鸡小胸肉", amount: "25克", prepNote: "生剁细绒加少许水淀粉浆嫩", isMain: true),
                IngredientItem(name: "南豆腐", amount: "35克", prepNote: "焯水切 0.5cm 嫩小丁", isMain: true),
                IngredientItem(name: "胡萝卜极细碎（可选）", amount: "10克", prepNote: "增添色彩", isMain: false)
            ],
            toolsNeeded: ["辅食机", "细目滤网", "小奶锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "过筛鲜玉米浆小火煮沸成浓汤", detail: "甜玉米粒加 180 毫升水打碎过筛滤净玉米皮，倒入奶锅加胡萝卜碎中小火边搅边煮沸 3 分钟。", durationMinutes: 8, keyTip: "过筛后的玉米浆天生自带微稠度，几乎不用额外勾芡。"),
                CookingStep(stepNumber: 2, title: "滑散嫩鸡肉绒与嫩豆腐丁", detail: "转小火倒入浆嫩鸡肉绒快速划散，再轻放入焯过水的豆腐小丁微沸煮 3 分钟全熟即可。", durationMinutes: 5, keyTip: "不爱喝白开水或干饭的宝宝，浇两勺玉米鸡肉豆腐羹瞬间光盘！")
            ],
            ageAdaptationTip: "9-11月龄直接勺喂配手指食物；12月龄以上浇在软米饭上当烩饭。",
            storageAndSafetyTip: "玉米浓羹升温极快且保温时间长，喂给宝宝前务必搅拌均匀仔细试温防烫嘴。",
            videoTutorial: nil
        ),

        // MARK: 77. 蓝莓无糖酸奶山药松饼 (10m+)
        Recipe(
            id: "r77",
            title: "无糖酸奶蓝莓山药小松饼",
            subtitle: "10月龄可尝无糖原味酸奶 · 松软奶香配爆汁熟蓝莓",
            imageName: "r21",
            minMonth: 10,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "早餐或周末亲子下午茶",
            prepMinutes: 18,
            textureDescription: "绵软酸甜美式迷你小松饼",
            nutritionHighlights: ["益生菌钙质", "无蔗糖配方", "花青素护眼"],
            allergenTags: [.dairy, .yam, .wheat],
            ingredients: [
                IngredientItem(name: "原味无糖低温酸奶", amount: "45克", prepNote: "认准配料表仅“生牛乳+发酵菌”、零蔗糖零明胶", isMain: true),
                IngredientItem(name: "铁棍山药泥（熟）", amount: "35克", prepNote: "蒸熟压泥增加软糯感", isMain: true),
                IngredientItem(name: "低筋面粉", amount: "35克", prepNote: "过筛拌匀无疙瘩", isMain: true),
                IngredientItem(name: "新鲜蓝莓", amount: "10颗", prepNote: "每颗切碎成四瓣防整颗呛噎", isMain: false)
            ],
            toolsNeeded: ["平底不粘锅"],
            steps: [
                CookingStep(stepNumber: 1, title: "无糖酸奶、山药泥与面粉调稠糊", detail: "将无糖酸奶、熟山药泥、低筋面粉混合搅匀至酸奶般浓稠挂勺状（偏干可加10ml温水），拌入切碎的蓝莓丁。", durationMinutes: 6, keyTip: "无鸡蛋配方，依靠酸奶与山药也能烙出柔嫩不干硬的松饼！"),
                CookingStep(stepNumber: 2, title: "不粘锅免油最小火烙至两面金黄", detail: "平底不粘锅不开油最小火，舀小勺面糊摊成直径 5cm 小圆饼，表面起密泡翻面再烙 1.5 分钟全熟即可。", durationMinutes: 7, keyTip: "切碎的蓝莓受热爆出天然果甜，无需加糖宝宝就超爱吃。")
            ],
            ageAdaptationTip: "10-12月龄撕成小块手抓；1岁以上整片松饼配温牛奶当早餐。",
            storageAndSafetyTip: "满 8-10 月龄后可少量引入配料干净的纯无糖原味酸奶（但1岁内不直接饮用鲜牛奶替代配方奶/母乳）。",
            videoTutorial: nil
        ),

        // MARK: 78. 鳕鱼海苔土豆手指酥条 (10m+)
        Recipe(
            id: "r78",
            title: "银鳕鱼无盐海苔土豆手指条",
            subtitle: "宝宝版健康“无炸薯条” · 外微酥内绵糯补脑DHA",
            imageName: "r18",
            minMonth: 10,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "手抓主食或外出磨牙点心",
            prepMinutes: 25,
            textureDescription: "外层干爽微韧、内里绵软长条",
            nutritionHighlights: ["深海DHA", "健康非油炸", "海苔富碘提鲜"],
            allergenTags: [.fish],
            ingredients: [
                IngredientItem(name: "黄心土豆", amount: "70克", prepNote: "去皮蒸熟压成干爽细腻泥", isMain: true),
                IngredientItem(name: "无刺银鳕鱼肉", amount: "30克", prepNote: "去腥蒸熟捻成细茸查刺", isMain: true),
                IngredientItem(name: "无盐原味纯海苔碎", amount: "2克", prepNote: "天然海洋鲜味", isMain: false),
                IngredientItem(name: "玉米淀粉", amount: "10克", prepNote: "帮助塑形不粘手", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "烤箱或空气炸锅（或平底锅）"],
            steps: [
                CookingStep(stepNumber: 1, title: "熟土豆泥与鳕鱼茸海苔揉成软团", detail: "熟土豆泥、无刺鳕鱼茸、无盐海苔碎和 10 克玉米淀粉抓匀揉成不粘手软团，擀成 1cm 厚片切成长条。", durationMinutes: 10, keyTip: "若土豆偏湿可多加 3 克玉米淀粉。"),
                CookingStep(stepNumber: 2, title: "低温烘烤或平底锅四面轻煎定型", detail: "表面轻刷极薄一层牛油果油，烤箱 175℃ 烤 14 分钟（或平底锅最小火四面轻煎至微金黄）即可出锅。", durationMinutes: 14, keyTip: "拿在手里干爽不脏手，外微香里绵软，像宝宝专属的营养小薯条！")
            ],
            ageAdaptationTip: "10-12月龄烤得偏绵软；1岁半以上烤出微微酥香边更受喜爱。",
            storageAndSafetyTip: "无蛋、无奶、无小麦面粉配方，认准真鳕鱼与无盐海苔。",
            videoTutorial: nil
        )
    ]
}
