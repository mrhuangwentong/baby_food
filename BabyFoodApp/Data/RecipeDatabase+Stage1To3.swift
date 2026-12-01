import Foundation

extension RecipeDatabase {
    static let stage1To3Recipes: [Recipe] = [
        // MARK: 1. 经典高铁米粉糊 (6m+, 含视频)
        Recipe(
            id: "r01",
            title: "经典高铁婴儿米粉糊",
            subtitle: "宝宝第一口辅食黄金标准 · 顺滑挂勺好吞咽",
            imageName: "r01",
            minMonth: 6,
            maxMonth: 10,
            category: .puree,
            mealTimeSuggestion: "上午第一餐（便于全天观察排敏）",
            prepMinutes: 5,
            textureDescription: "细腻顺滑稀糊状（勺舀倾斜缓流）",
            nutritionHighlights: ["强化二价铁", "第一口辅食", "温和低敏"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "婴儿原味强化铁大米粉", amount: "10克（约2平勺）", prepNote: "认准执行国标 GB 10769 婴幼儿谷类辅助食品", isMain: true),
                IngredientItem(name: "温开水（或温母乳/配方奶）", amount: "45-55毫升", prepNote: "水温严格控制在 45℃-55℃ 避免营养流失与结块", isMain: false)
            ],
            toolsNeeded: ["婴儿辅食碗", "软头硅胶辅食勺", "测温水壶"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "精准准备温水",
                    detail: "先在干净无油的宝宝辅食碗中倒入 45-50℃ 的温开水（也可使用 40℃ 左右的母乳或冲调好的配方奶，宝宝接受度更高）。切忌使用刚烧开的沸水，以免破坏米粉中的强化维生素与益生菌并导致淀粉抱团结块。",
                    durationMinutes: 1,
                    keyTip: "刚添加前3天可按 1:5 粉水比调稀一点，适应后调至 1:4。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "撒粉静置吸水",
                    detail: "将 10 克强化铁婴儿米粉均匀撒在水面上，不要立刻猛烈搅动，先自然静置 30-45 秒，让每一粒米粉片充分吸收水分自然软化。",
                    durationMinutes: 1,
                    keyTip: "“先水后粉、静置半分钟”是冲出零疙瘩丝滑米糊的关键诀窍。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "单向搅拌至挂勺态",
                    detail: "用软头硅胶勺沿顺时针同一方向轻柔搅拌约 30 秒，直至米糊呈现均匀光泽、细腻无颗粒的酸奶状。舀起一勺微微倾斜，米糊能缓慢成片滑落而不像水一样滴落即可。",
                    durationMinutes: 1,
                    keyTip: "手背试温不烫（约 37-40℃）即可喂食，初尝从每日 1-2 小勺开始。"
                )
            ],
            ageAdaptationTip: "6月龄初尝保持酸奶般顺滑稀糊状；7月龄起减少水量调成稠糊状，并可混入1小勺猪肉泥、南瓜泥或猪肝泥升级营养。",
            storageAndSafetyTip: "米粉糊必须现冲现吃，宝宝吃剩接触过唾液的米糊含淀粉酶易滋生细菌，请直接丢弃勿留到下一顿。开封后的米粉密封避光置于阴凉干燥处（勿放冰箱防受潮），建议 30 天内吃完。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r01",
                durationText: "00:15 分步演示",
                summaryTitle: "零结块高铁米粉冲调水温与挂勺标准演示",
                bilibiliSearchKeyword: "宝宝辅食 第一口高铁米粉怎么冲",
                xiachufangSearchKeyword: "宝宝第一口高铁米粉"
            )
        ),

        // MARK: 2. 胡萝卜金瓜细腻泥 (6m+)
        Recipe(
            id: "r02",
            title: "胡萝卜金瓜细腻双蔬泥",
            subtitle: "天然甘甜绵密 · 富含β-胡萝卜素护眼润肠",
            imageName: "r02",
            minMonth: 6,
            maxMonth: 11,
            category: .puree,
            mealTimeSuggestion: "午餐辅食 / 拌入高铁米粉",
            prepMinutes: 18,
            textureDescription: "无纤维细腻泥糊状",
            nutritionHighlights: ["β-胡萝卜素", "膳食纤维", "清甜开胃"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "贝贝南瓜（或老南瓜）", amount: "25克", prepNote: "去皮去瓤切 0.5cm 薄片", isMain: true),
                IngredientItem(name: "新鲜嫩胡萝卜", amount: "20克", prepNote: "削去厚外皮，切薄片易蒸透", isMain: true),
                IngredientItem(name: "温开水", amount: "10-15毫升", prepNote: "视贝贝南瓜干粉程度灵活增减", isMain: false),
                IngredientItem(name: "核桃油（或牛油果油）", amount: "2滴", prepNote: "促进脂溶性维生素A吸收", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "辅食料理机（或细目滤网+研磨碗）"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "削皮去瓤切薄片",
                    detail: "将南瓜挖净内部瓜瓤与籽并削皮，胡萝卜削去表层硬皮（胡萝卜皮纤维较粗小月龄不易消化），分别切成约 0.5 厘米厚的均匀薄片。",
                    durationMinutes: 3,
                    keyTip: "若宝宝尚未单独尝试过南瓜或胡萝卜，请先只选其中一种单做排敏3天。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "大火隔水蒸至酥烂",
                    detail: "将胡萝卜片铺在耐高温蒸碗下层、南瓜片铺在上层，蒸锅水开后上锅大火蒸 15 分钟，直到用筷子轻轻一碰就能碎开的程度。",
                    durationMinutes: 15,
                    keyTip: "盘底蒸出的少量清甜蔬菜水可保留少许用于搅打。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "搅打成丝滑细腻泥",
                    detail: "将蒸透的南瓜和胡萝卜放入辅食机，加入 10-15 毫升温开水，高速搅打 40 秒至完全无颗粒。出杯后滴入 2 滴核桃油拌匀即可直接喂食或拌入米粉。",
                    durationMinutes: 2,
                    keyTip: "贝贝南瓜淀粉含量高偏干，务必加少量温水调至顺滑不噎口。"
                )
            ],
            ageAdaptationTip: "6月龄需用料理机打成完全顺滑的泥糊；7-8月龄可直接用研磨棒或叉子压成带微细颗粒的蓉状锻炼舌头碾压能力。",
            storageAndSafetyTip: "吃不完的纯菜泥可趁洁净未沾口水分装入硅胶辅食格，密封冷冻可保存 7 天；食用前取出彻底上锅蒸透（中心温度达75℃以上）搅拌均匀再喂。短期大量吃胡萝卜或南瓜可能使鼻尖手心暂时轻微泛黄，停食几天即自然消退无需紧张。",
            videoTutorial: nil
        ),

        // MARK: 3. 猪里脊补铁红肉泥 (6m+, 含视频)
        Recipe(
            id: "r03",
            title: "零腥味猪里脊补铁红肉泥",
            subtitle: "血红素铁高吸收 · 酸奶般丝滑不柴不腥秘诀",
            imageName: "r03",
            minMonth: 6,
            maxMonth: 11,
            category: .ironProtein,
            mealTimeSuggestion: "午餐拌入米粉或菜泥食用",
            prepMinutes: 25,
            textureDescription: "细腻无渣肉泥状",
            nutritionHighlights: ["高吸收血红素铁", "优质动物蛋白", "预防贫血"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "新鲜猪里脊瘦肉", amount: "30克", prepNote: "彻底剔除表面白色筋膜与油脂", isMain: true),
                IngredientItem(name: "生姜", amount: "1薄片", prepNote: "仅焯水去腥用，打泥前挑出", isMain: false),
                IngredientItem(name: "温开水（或温米汤/蒸山药泥）", amount: "25-35毫升", prepNote: "水量充足才能打出顺滑不柴的口感", isMain: false)
            ],
            toolsNeeded: ["小奶锅", "蒸锅", "辅食料理机", "细目滤网（6月龄推荐）"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "剔除筋膜切小丁浸泡",
                    detail: "选用猪身上最嫩的里脊肉，顺着纹理剔净表面所有白色筋膜（筋膜打不碎容易卡喉），逆着肉丝纹理切成 1 厘米见方的小肉丁，用清水抓洗浸泡 10 分钟去血水。",
                    durationMinutes: 10,
                    keyTip: "逆着纹理切段能切断粗长肌纤维，打出来的肉泥细腻度翻倍。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "冷水姜片焯水去浮沫",
                    detail: "小锅加冷水，放入猪肉丁和 1 片生姜，开中小火慢慢加热至沸腾。撇去表面浮沫后立即捞出猪肉丁，用温水冲洗干净（切忌用冷水激，否则肉质骤缩变柴），挑去姜片。",
                    durationMinutes: 5,
                    keyTip: "一定要冷水下锅才能把肉芯里的血沫逼出来；冲洗一定要用温水！"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "隔水蒸熟锁住鲜嫩",
                    detail: "把洗净的猪肉丁放入小瓷碗，加入刚刚没过肉底的一点点温水，盖上盘子防止水汽大量涌入，水开后蒸 12 分钟至彻底熟透但不过老。",
                    durationMinutes: 12,
                    keyTip: "隔水蒸比长时间水煮更能锁住肉纤维内部水分，避免口感发木发柴。"
                ),
                CookingStep(
                    stepNumber: 4,
                    title: "连汤带温水高速打泥过筛",
                    detail: "将蒸熟的猪肉连同碗底少量原汁一起倒入辅食机，再分次加入 20-30 毫升温开水，点动高速搅打 1 分钟至细腻奶油状。6月龄初次吃建议再用细滤网刮压过筛一遍。",
                    durationMinutes: 3,
                    keyTip: "可取 10-15 克肉泥与冲好的高铁米粉或南瓜泥 1:3 混合喂食，清甜无肉腥。"
                )
            ],
            ageAdaptationTip: "6月龄必须多加温水打成稀奶油状并过筛；7-8月龄减少加水保留细茸感；9月龄以上可不打泥直接手剁成细肉末煮粥煮面。",
            storageAndSafetyTip: "《中国7~24月龄婴幼儿喂养指南》强烈建议满6月龄尽早引入红肉泥补铁！一次可做 80-100 克分装入 15g/格的冷冻辅食格，密封冷冻保存 5-7 天，每餐取 1 块蒸透拌米粉超省心。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r03",
                durationText: "00:15 分步演示",
                summaryTitle: "猪肉泥不腥不柴、顺滑如酸奶4步实操法",
                bilibiliSearchKeyword: "宝宝辅食 猪肉泥怎么做细腻不柴",
                xiachufangSearchKeyword: "6个月宝宝猪肉泥"
            )
        ),

        // MARK: 4. 牛油果香蕉奶香泥 (6m+)
        Recipe(
            id: "r04",
            title: "牛油果香蕉绵密果泥",
            subtitle: "免开火5分钟快手加餐 · 森林奶油润肠补充好脂肪",
            imageName: "r04",
            minMonth: 6,
            maxMonth: 24,
            category: .puree,
            mealTimeSuggestion: "下午点心加餐",
            prepMinutes: 5,
            textureDescription: "天然冰淇淋般绵密泥状",
            nutritionHighlights: ["不饱和脂肪酸", "免煮快手", "润肠通便"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "熟透牛油果", amount: "25克（约1/4个）", prepNote: "选表皮深褐绿、轻捏微软的熟果", isMain: true),
                IngredientItem(name: "自然熟透香蕉", amount: "30克（约1/3根）", prepNote: "选表皮带少量芝麻斑的熟香蕉，切勿用生涩青香蕉", isMain: true),
                IngredientItem(name: "温开水（或母乳）", amount: "5-10毫升", prepNote: "可选，用于调节浓稠度", isMain: false)
            ],
            toolsNeeded: ["研磨碗与研磨棒（或不锈钢餐叉）"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "挑选并挖取成熟牛油果",
                    detail: "将熟透的牛油果洗净外皮后纵向环切一圈扭开，去核，用勺子挖取中心黄绿色软糯果肉 25 克（避开紧贴果皮发黑或带纤维的部分）。",
                    durationMinutes: 2,
                    keyTip: "未熟发硬的牛油果涩口难压泥，可与苹果或香蕉同放密封袋催熟1-2天。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "剥取熟香蕉中心段",
                    detail: "取自然熟透的香蕉剥皮，切取中间 30 克小段（未熟透的生香蕉含鞣酸反而容易引起便秘，一定要用熟透香甜的香蕉）。",
                    durationMinutes: 1,
                    keyTip: "香蕉自带浓郁甜香，能完美中和牛油果淡淡的青草味。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "研磨压泥混合顺滑",
                    detail: "将牛油果与香蕉一同放入研磨碗中，用研磨棒或叉子背反复碾压搅拌 1-2 分钟，若偏稠可调入 5-10 毫升温水或母乳，直至呈细腻柔滑的浅绿奶油糊状即可。",
                    durationMinutes: 2,
                    keyTip: "6月龄初次吃建议分别单独试吃排敏后再二合一搭配。"
                )
            ],
            ageAdaptationTip: "6-7月龄彻底碾压成无颗粒糊状；9月龄以上可将香蕉与牛油果切成 0.8cm 小方丁作为手指食物锻炼捏取。",
            storageAndSafetyTip: "牛油果和香蕉极易接触空气氧化变褐，不支持冷冻保存，务必现做现吃！剩下的半颗牛油果可保留果核、表面刷薄薄一层柠檬汁裹紧保鲜膜冷藏，大人当天食用完毕。",
            videoTutorial: nil
        ),

        // MARK: 5. 苹果铁棍山药泥 (6m+)
        Recipe(
            id: "r05",
            title: "蒸苹果铁棍山药健脾泥",
            subtitle: "温和护肠胃 · 蒸熟果胶配绵密铁棍山药",
            imageName: "r05",
            minMonth: 6,
            maxMonth: 14,
            category: .puree,
            mealTimeSuggestion: "上午或下午辅食",
            prepMinutes: 20,
            textureDescription: "细腻绵柔泥糊状",
            nutritionHighlights: ["健脾养胃", "熟果胶护肠", "温和清甜"],
            allergenTags: [.yam],
            ingredients: [
                IngredientItem(name: "河南铁棍山药", amount: "35克", prepNote: "务必戴一次性手套削皮防黏液手痒", isMain: true),
                IngredientItem(name: "红富士或嘎啦苹果", amount: "35克", prepNote: "去皮去核切薄片", isMain: true),
                IngredientItem(name: "温开水", amount: "15-20毫升", prepNote: "调节铁棍山药的绵干质地", isMain: false)
            ],
            toolsNeeded: ["一次性手套", "蒸锅", "辅食料理机"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "戴手套处理铁棍山药与苹果",
                    detail: "戴好一次性手套将铁棍山药冲洗削皮，切成 0.4 厘米薄片；苹果洗净削皮、挖净果核与硬籽膜，同样切成薄片。",
                    durationMinutes: 3,
                    keyTip: "铁棍山药比普通粗菜山药更粉糯香甜；皮肤若沾到生山药黏液发痒，可用温水冲后抹少许白醋或吹风机热风吹一下缓解。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "同锅大火蒸熟",
                    detail: "将山药片和苹果片平铺在蒸碗内，蒸锅水沸后上锅大火蒸 15 分钟，直至筷子轻轻一夹山药即粉化成泥。",
                    durationMinutes: 15,
                    keyTip: "蒸熟后的生山药皂角素已被高温彻底破坏，温和不刺激。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "加温水搅打细腻",
                    detail: "趁温热倒入辅食机，加入 15-20 毫升温开水高速搅打 40 秒成细腻洁白的果蔬泥，装碗放至温热即可喂给宝宝。",
                    durationMinutes: 2,
                    keyTip: "喂完后注意观察宝宝嘴角周围有无泛红，确认对山药耐受良好。"
                )
            ],
            ageAdaptationTip: "6-7月龄打成顺滑细腻泥；8-9月龄可用勺压成略带细软颗粒的薯蓉状；10月龄起可直接蒸熟山药条抓握。",
            storageAndSafetyTip: "首次吃山药请先从 1-2 小勺试起，喂食后及时用温湿柔巾轻轻擦净宝宝嘴周残留，避免娇嫩皮肤接触残留物泛红。",
            videoTutorial: nil
        ),

        // MARK: 6. 土豆柠檬三文鱼泥 (7m+, 含视频)
        Recipe(
            id: "r06",
            title: "清香土豆三文鱼细腻泥",
            subtitle: "深海脑黄金 DHA + 绵密土豆 · 鲜甜无鱼腥",
            imageName: "r06",
            minMonth: 7,
            maxMonth: 12,
            category: .ironProtein,
            mealTimeSuggestion: "午餐正餐辅食",
            prepMinutes: 20,
            textureDescription: "绵密顺滑微茸状",
            nutritionHighlights: ["深海DHA", "优质高蛋白", "脑眼发育"],
            allergenTags: [.fish],
            ingredients: [
                IngredientItem(name: "新鲜大西洋三文鱼中段", amount: "25克", prepNote: "去皮并仔细摸查剔除所有肌间刺", isMain: true),
                IngredientItem(name: "黄心土豆", amount: "35克", prepNote: "去皮切薄片浸泡去多余浮淀粉", isMain: true),
                IngredientItem(name: "新鲜柠檬", amount: "2薄片", prepNote: "去籽，贴放鱼肉表面去腥，蒸前取走", isMain: false),
                IngredientItem(name: "温开水", amount: "15-20毫升", prepNote: "调节泥糊干湿度", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "辅食料理机（或研磨碗）"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "三文鱼摸刺与柠檬去腥",
                    detail: "取新鲜三文鱼肉去皮，用干净手指顺着肉纹仔细按压检查，拔除可能残留的细刺后切小块。上下夹上 2 片去籽新鲜柠檬片静置腌制 5-8 分钟去腥（不要挤太多酸汁以免过酸）。",
                    durationMinutes: 6,
                    keyTip: "柠檬片腌制后蒸之前务必拿掉，避免柠檬皮苦味渗入鱼肉！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "土豆切片与鱼肉分层蒸熟",
                    detail: "黄心土豆削皮切薄片先上沸水蒸锅蒸 7 分钟，再放入挑去柠檬片的三文鱼块继续大火同蒸 8 分钟至鱼肉呈粉橘白色彻底全熟。",
                    durationMinutes: 15,
                    keyTip: "三文鱼蒸 8 分钟刚好鲜嫩多汁，蒸太久油脂流失肉质会变柴。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "混合研磨或搅打成泥",
                    detail: "再次捏碎鱼肉确认零鱼刺后，与蒸软的土豆片一同放入辅食机或研磨碗，加 15-20 毫升温开水打成细腻粉橘色土豆鱼泥（7月龄末可保留极细微绵软感）。",
                    durationMinutes: 2,
                    keyTip: "黄心土豆自带奶香绵软感，包裹三文鱼后口感顺滑完全不干涩。"
                )
            ],
            ageAdaptationTip: "7月龄用辅食机打成顺滑泥糊；8-9月龄用叉子将土豆压泥、鱼肉捻成细茸拌匀；10月龄以上可做成三文鱼土豆小软饼。",
            storageAndSafetyTip: "给婴幼儿选购三文鱼必须选择正规商超冷链可溯源产品，且必须 100% 彻底蒸熟煮透，严禁生食或半熟！鱼类属八大常见过敏原，初次尝试请少量喂食并连续观察3天。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r06",
                durationText: "00:15 分步演示",
                summaryTitle: "三文鱼柠檬去腥摸刺与绵密土豆泥做法",
                bilibiliSearchKeyword: "宝宝辅食 土豆三文鱼泥",
                xiachufangSearchKeyword: "宝宝辅食土豆三文鱼泥"
            )
        ),

        // MARK: 7. 姜香补铁猪肝泥 (7m+, 含视频)
        Recipe(
            id: "r07",
            title: "高吸收补铁细腻猪肝泥",
            subtitle: "天然补铁冠军 · 换水泡血+姜片焯蒸去尽腥苦",
            imageName: "r07",
            minMonth: 7,
            maxMonth: 14,
            category: .ironProtein,
            mealTimeSuggestion: "每周1-2次，取10-15g拌米粉或白粥",
            prepMinutes: 35,
            textureDescription: "丝滑细腻肝泥状",
            nutritionHighlights: ["超高血红素铁", "丰富维生素A", "每周1-2次"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "新鲜猪肝（粉肝/猪前肝）", amount: "40克", prepNote: "选颜色紫红均匀、无白点结节的鲜粉肝", isMain: true),
                IngredientItem(name: "生姜", amount: "2片", prepNote: "焯水与蒸制时去腥，打泥前取出", isMain: false),
                IngredientItem(name: "柠檬", amount: "1薄片", prepNote: "浸泡时协同去腥，没有可只用姜片", isMain: false),
                IngredientItem(name: "温开水", amount: "25-30毫升", prepNote: "打泥稀释用", isMain: false)
            ],
            toolsNeeded: ["小汤锅", "蒸锅", "辅食料理机", "冷冻辅食格"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "去筋膜切薄片反复泡血水",
                    detail: "将新鲜猪肝表面的白色筋膜和血管彻底剪除，切成 0.3 厘米薄片。放入清水中加 1 片柠檬浸泡 30 分钟，期间换水 3 次并轻轻抓洗，直到水变清澈、猪肝发白。",
                    durationMinutes: 25,
                    keyTip: "彻底泡出内部残余血水是猪肝泥不腥不苦的第一核心步骤！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "冷水姜片焯水洗净浮沫",
                    detail: "猪肝薄片冷水入锅，放入 1 片生姜，中火煮沸后继续滚煮 1 分钟逼出灰褐色浮沫。捞出猪肝，用温水逐片冲洗干净表面血沫。",
                    durationMinutes: 4,
                    keyTip: "用温水冲洗干净血沫，千万别偷懒省略冲洗步骤。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "二次隔水蒸透确保全熟",
                    detail: "将洗净的猪肝片放入蒸碗，表面放 1 片新切生姜，水开后大火蒸 10-12 分钟，掰开最厚一片中心呈均匀灰褐色无任何血丝即熟透，挑走姜片。",
                    durationMinutes: 11,
                    keyTip: "先焯后蒸既能去腥又能保证猪肝中心百分百熟透安全。"
                ),
                CookingStep(
                    stepNumber: 4,
                    title: "趁温热加温水高速打成细腻泥",
                    detail: "将熟猪肝倒入辅食机，加入 25-30 毫升温开水高速搅打 1 分钟至丝滑细腻无颗粒。当餐取 10-15 克（约1小勺）拌入高铁米粉、番茄汤面或菜粥中喂食。",
                    durationMinutes: 2,
                    keyTip: "搭配富含维C的西红柿、西兰花或橙色蔬菜同餐食用，铁吸收率更佳！"
                )
            ],
            ageAdaptationTip: "7-8月龄加温水打成湿润细腻肝泥拌米粉；9-12月龄也可蒸熟后放凉用擦板擦成猪肝绒粉撒在粥面上提鲜补铁。",
            storageAndSafetyTip: "猪肝铁与维生素A含量极高，每周食用 1-2 次、每次 10-20 克即可，切勿天天过量食用以免维A蓄积。剩余肝泥分装进 10g/格辅食盒冷冻可存 5 天。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r07",
                durationText: "00:15 分步演示",
                summaryTitle: "零腥苦猪肝泥：泡血、焯洗、蒸打全流程",
                bilibiliSearchKeyword: "宝宝辅食 猪肝泥去腥做法",
                xiachufangSearchKeyword: "宝宝补铁猪肝泥"
            )
        ),

        // MARK: 8. 蛋黄土豆奶香泥 (7m+)
        Recipe(
            id: "r08",
            title: "绵密蛋黄土豆温润泥",
            subtitle: "科学1/4蛋黄排敏起步法 · 润泽顺口不噎嗓子",
            imageName: "r08",
            minMonth: 7,
            maxMonth: 11,
            category: .puree,
            mealTimeSuggestion: "上午餐食（首次加蛋黄必选上午观察）",
            prepMinutes: 18,
            textureDescription: "细腻绵滑泥茸状",
            nutritionHighlights: ["卵磷脂益脑", "科学排敏", "顺滑不干噎"],
            allergenTags: [.eggYolk],
            ingredients: [
                IngredientItem(name: "新鲜鸡蛋（仅取熟蛋黄）", amount: "1/4 至 1/2 颗", prepNote: "初次排敏取1/4颗，耐受后渐增至半颗或整颗", isMain: true),
                IngredientItem(name: "黄心土豆", amount: "35克", prepNote: "去皮切薄片蒸软", isMain: true),
                IngredientItem(name: "温开水（或母乳/配方奶）", amount: "20-25毫升", prepNote: "牛奶过敏宝宝请直接用温开水或母乳调匀", isMain: false)
            ],
            toolsNeeded: ["小煮锅", "蒸锅", "细滤网或研磨碗"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "冷水煮全熟鸡蛋并趁热剥离蛋清",
                    detail: "鸡蛋洗净外壳冷水入锅，水开后计时煮足 8-10 分钟确保蛋黄彻底凝固全熟。捞出立刻剥壳，趁热将蛋白（蛋清）完整剥除干净，仅取所需分量的熟蛋黄。",
                    durationMinutes: 10,
                    keyTip: "煮熟后立刻分离蛋清与蛋黄，能减少蛋清致敏蛋白向蛋黄渗透，且不超过10分钟蛋黄不会发黑产生硫化铁。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "土豆蒸熟压成细蓉",
                    detail: "黄心土豆去皮切片蒸 12-15 分钟至软糯，趁热用研磨棒或细筛背压成绵密土豆泥。",
                    durationMinutes: 13,
                    keyTip: "趁热压土豆泥最细腻，放凉后淀粉回生容易出硬粒。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "蛋黄过筛融合温水调滑",
                    detail: "将熟蛋黄放在细筛网上用勺背碾压成蓬松蛋黄粉，混入土豆泥中，分次加入 20-25 毫升温开水（或母乳）充分搅拌成湿润顺滑的鹅黄色泥糊。",
                    durationMinutes: 2,
                    keyTip: "千万不要直接给宝宝干吃纯蛋黄块，混入温润土豆泥后滑溜好吞咽不呛咳。"
                )
            ],
            ageAdaptationTip: "7月龄按 1/4颗（吃3天）→ 1/3颗 → 1/2颗 循序渐进排敏；8-9月龄适应整颗蛋黄后可搭配青菜碎做成青菜蛋黄稠粥。",
            storageAndSafetyTip: "本方严格剥离了蛋清，若宝宝仅对蛋清敏感仍需谨慎观察口周皮疹与排便；若已明确对蛋黄过敏请在设置中勾选“鸡蛋（蛋黄）”自动屏蔽。",
            videoTutorial: nil
        ),

        // MARK: 9. 牛肉南瓜双色泥 (7m+)
        Recipe(
            id: "r09",
            title: "牛里脊甜南瓜双色泥",
            subtitle: "补铁补锌强免疫 · 南瓜清甜包裹细嫩牛肉",
            imageName: "r09",
            minMonth: 7,
            maxMonth: 12,
            category: .ironProtein,
            mealTimeSuggestion: "午餐正餐主菜泥",
            prepMinutes: 30,
            textureDescription: "细腻微颗粒泥茸状",
            nutritionHighlights: ["高铁高锌", "增强体质", "清甜不涩"],
            allergenTags: [.beef],
            ingredients: [
                IngredientItem(name: "新鲜牛里脊（牛柳）", amount: "25克", prepNote: "选脂肪与筋膜最少的小黄牛里脊", isMain: true),
                IngredientItem(name: "老南瓜或贝贝南瓜", amount: "40克", prepNote: "去皮去籽切块", isMain: true),
                IngredientItem(name: "生姜", amount: "1薄片", prepNote: "炖煮去腥，打泥前挑出", isMain: false),
                IngredientItem(name: "温肉汤或温开水", amount: "20毫升", prepNote: "保持牛肉泥湿润度", isMain: false)
            ],
            toolsNeeded: ["小炖锅", "蒸锅", "辅食料理机"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "牛里脊逆纹切丁泡去血水",
                    detail: "牛里脊剔净表面白膜，逆着纤维纹路切成 1 厘米小块，放入清水中浸泡 15 分钟并换水抓洗一次去除血水。",
                    durationMinutes: 15,
                    keyTip: "牛肉纤维比猪肉粗，逆纹切小块是做嫩牛肉辅食的核心。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "焯水后小火慢煮至软烂",
                    detail: "牛肉冷水下锅焯水撇去浮沫，用温水洗净后重新放入小锅，加足量开水和 1 片姜，盖盖小火慢煮 20 分钟至牛肉酥软。",
                    durationMinutes: 20,
                    keyTip: "重新下锅时务必加开水而非冷水，牛肉才不会缩紧咬不动。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "蒸熟南瓜并与牛肉合打或双拼",
                    detail: "煮牛肉的同时将南瓜块蒸 12 分钟压成泥。将煮软的牛肉加 20 毫升温肉汤放入辅食机打成细腻肉茸，与金黄南瓜泥双色盛碗或搅拌融合即可。",
                    durationMinutes: 5,
                    keyTip: "把南瓜块和牛肉放一起同打，南瓜的果胶能让牛肉泥变得像慕斯一样滑嫩！"
                )
            ],
            ageAdaptationTip: "7月龄将南瓜与牛肉合打成顺滑泥；8-9月龄牛肉打成细碎末拌入稠白粥做成南瓜牛肉粥。",
            storageAndSafetyTip: "牛肉富含血红素铁与锌元素，有利于味蕾发育提升食欲；若宝宝有牛奶蛋白过敏（CMPA），部分宝宝可能对牛肉存在交叉反应，初次吃请少量观察3天。",
            videoTutorial: nil
        ),

        // MARK: 10. 菠菜猪血补铁泥 (8m+)
        Recipe(
            id: "r10",
            title: "嫩菠菜猪血双重补铁泥",
            subtitle: "豆腐般滑嫩高血红素铁 · 焯水去草酸好吸收",
            imageName: "r10",
            minMonth: 8,
            maxMonth: 15,
            category: .ironProtein,
            mealTimeSuggestion: "午餐配粥或拌软面（每周1次）",
            prepMinutes: 20,
            textureDescription: "嫩滑细碎泥蓉状",
            nutritionHighlights: ["高生物利用铁", "去草酸工艺", "滑嫩易咽"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "盒装巴氏杀菌鲜猪血（或鸭血）", amount: "30克", prepNote: "务必选购正规商超品牌盒装纯血豆腐", isMain: true),
                IngredientItem(name: "新鲜菠菜嫩叶", amount: "20克", prepNote: "仅取顶端柔嫩叶片，去掉粗梗", isMain: true),
                IngredientItem(name: "生姜", amount: "1片", prepNote: "煮血豆腐去腥用", isMain: false),
                IngredientItem(name: "核桃油", amount: "2滴", prepNote: "出锅提香润滑", isMain: false)
            ],
            toolsNeeded: ["小煮锅", "菜刀与辅食专用熟食砧板（或辅食机）"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "菠菜嫩叶沸水焯烫去草酸",
                    detail: "菠菜摘取嫩叶洗净。锅中水烧开滴 1 滴食用油，下入菠菜叶焯烫 45-60 秒去除绝大部分草酸（避免影响铁钙吸收且不涩口），捞出过温凉水挤干，细细剁成碎菜蓉。",
                    durationMinutes: 4,
                    keyTip: "绿叶菜给宝宝做辅食前焯水 1 分钟可去除约 70% 草酸与亚硝酸盐。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "猪血切小丁焯水后再慢煮熟透",
                    detail: "盒装猪血冲洗后切成 1 厘米小方块，冷水加 1 片姜下锅煮沸 1 分钟捞出温水冲净；再换一小碗清水小火煮 5 分钟至猪血内部气孔饱满、彻底熟透。",
                    durationMinutes: 8,
                    keyTip: "动物血制品必须中心完全煮沸熟透方可给宝宝食用。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "碾压成细滑泥碎混合",
                    detail: "用勺背或叉子将嫩滑的猪血碾压成细腻小碎蓉（8月龄初也可与菠菜一起入辅食机闪打 5 秒），拌入翠绿菠菜蓉，滴 2 滴核桃油拌匀，直接吃或浇在白粥上皆可。",
                    durationMinutes: 2,
                    keyTip: "吃完猪血或猪肝后次日宝宝便便颜色偏深绿或偏黑属正常铁代谢现象，无需担心。"
                )
            ],
            ageAdaptationTip: "8月龄压成细蓉状；10月龄以上可将猪血切成 0.5cm 嫩滑小丁配碎面条做成猪血菠菜汤面。",
            storageAndSafetyTip: "请勿在菜市场购买散装无包装血块，务必认准大型商超冷藏柜配料表干净（仅水、猪血/鸭血、极微量凝固剂）的盒装血制品，开盒后当餐现做现吃不隔夜。",
            videoTutorial: nil
        ),

        // MARK: 11. 胡萝卜鸡肝软烂碎碎面 (8m+, 含视频)
        Recipe(
            id: "r11",
            title: "胡萝卜鸡肝营养碎碎面",
            subtitle: "0.8cm短碎面锻炼吞咽 · 维A护眼配嫩滑鸡肝",
            imageName: "r11",
            minMonth: 8,
            maxMonth: 15,
            category: .staple,
            mealTimeSuggestion: "午餐或晚餐主食",
            prepMinutes: 22,
            textureDescription: "软烂无硬芯细碎面条",
            nutritionHighlights: ["铁+维A双补", "锻炼乳嚼", "暖胃汤面"],
            allergenTags: [.wheat],
            ingredients: [
                IngredientItem(name: "婴幼儿无盐强化铁碎碎面（或细面）", amount: "20克", prepNote: "若为长细面需提前装保鲜袋捏碎成 0.8cm 小段", isMain: true),
                IngredientItem(name: "熟鸡肝泥（或鲜鸡肝）", amount: "15克", prepNote: "鸡肝比猪肝质地更细腻腥味更轻", isMain: true),
                IngredientItem(name: "胡萝卜", amount: "15克", prepNote: "去皮擦细丝再剁成极细碎末", isMain: false),
                IngredientItem(name: "小白菜嫩叶", amount: "10克", prepNote: "焯水后切极细碎末", isMain: false),
                IngredientItem(name: "亚麻籽油或核桃油", amount: "2-3滴", prepNote: "关火后滴入保留营养", isMain: false)
            ],
            toolsNeeded: ["小奶锅", "擦丝器", "辅食剪或熟食刀"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "鸡肝预处理成细肝末",
                    detail: "鲜鸡肝泡净血水后冷水加姜片煮熟（约8分钟），捞出温水洗净，用勺背或刀背碾压成细腻的鸡肝泥末备用（也可直接取冷冻室提前备好的熟肝泥块蒸化）。",
                    durationMinutes: 10,
                    keyTip: "鸡肝口感比猪肝更绵软微甜，非常适合抗拒猪肝味道的宝宝。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "胡萝卜碎煮出清甜汤底",
                    detail: "小奶锅中加 250 毫升清水，冷水放入极细的胡萝卜碎末，大火煮开后小火先煮 3 分钟让胡萝卜变软并释出甜味。",
                    durationMinutes: 4,
                    keyTip: "胡萝卜切得越细碎，煮出的面汤越金黄甘甜。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "下入宝宝碎碎面煮至软烂",
                    detail: "保持微沸状态撒入折短的宝宝无盐碎碎面，边下边用筷子搅散防粘锅底，中小火慢煮 5-6 分钟直至面条透明无白芯、用手指一捻即断。",
                    durationMinutes: 6,
                    keyTip: "8月龄面条长度以 0.5-1cm 为宜，既不费力吞咽又能引导牙龈轻嚼。"
                ),
                CookingStep(
                    stepNumber: 4,
                    title: "合入鸡肝泥与青菜碎出锅",
                    detail: "倒入熟鸡肝泥和焯过水的小白菜极细末，搅拌均匀再滚煮 1 分钟至汤汁微稠，关火盛碗温凉后滴入 2 滴核桃油即可。",
                    durationMinutes: 2,
                    keyTip: "亚麻籽油与核桃油不耐高温，关火微温时滴入营养保留最完整。"
                )
            ],
            ageAdaptationTip: "8月龄面条捏成 0.5-0.8cm 煮得软烂微稠；10-12月龄面条可留 2-3cm 长度锻炼宝宝吸溜和咀嚼能力。",
            storageAndSafetyTip: "选购宝宝面条时请仔细查看配料表与营养成分表，1岁内优选钠含量极低（无额外添加食用盐）、符合 GB 10769 婴幼儿标准的专品面条。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r11",
                durationText: "00:15 分步演示",
                summaryTitle: "8月龄宝宝软烂不坨胡萝卜鸡肝碎碎面做法",
                bilibiliSearchKeyword: "宝宝辅食 胡萝卜鸡肝面",
                xiachufangSearchKeyword: "宝宝辅食鸡肝面条"
            )
        ),

        // MARK: 12. 深海鳕鱼西兰花稠粥 (8m+)
        Recipe(
            id: "r12",
            title: "银鳕鱼西兰花鲜香稠粥",
            subtitle: "七倍米水软糯粥底 · 雪白无刺鳕鱼配嫩绿花蕾",
            imageName: "r12",
            minMonth: 8,
            maxMonth: 16,
            category: .staple,
            mealTimeSuggestion: "午餐或晚餐正餐",
            prepMinutes: 30,
            textureDescription: "软糯颗粒稠粥（米粒开花黏稠）",
            nutritionHighlights: ["深海DHA", "高维C花蕾", "养胃稠粥"],
            allergenTags: [.fish],
            ingredients: [
                IngredientItem(name: "东北大米（或胚芽米）", amount: "25克", prepNote: "洗净提前清水浸泡20分钟易熬开花", isMain: true),
                IngredientItem(name: "真鳕鱼或银鳕鱼肉", amount: "25克", prepNote: "自然解冻，仔细摸查去皮去刺", isMain: true),
                IngredientItem(name: "西兰花嫩花蕾", amount: "15克", prepNote: "仅削取顶端绿色小花珠，舍去硬茎", isMain: false),
                IngredientItem(name: "柠檬或生姜", amount: "1片", prepNote: "鱼肉腌制去腥", isMain: false)
            ],
            toolsNeeded: ["砂锅或厚底小奶锅", "蒸碗"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "浸泡胚芽米熬煮七倍稠粥",
                    detail: "将浸泡好的 25 克大米放入小砂锅，加入约 180-200 毫升清水（约 1:7 至 1:8 米水比），大火煮沸后转最小火虚掩锅盖慢熬 20 分钟，期间搅拌几次防粘底，熬至米粒完全开花、米汤浓稠。",
                    durationMinutes: 20,
                    keyTip: "小月龄辅食不能喝稀汤寡水的米汤（占胃容量却低热量），必须是勺舀稠厚的软糯稠粥！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "鳕鱼蒸熟捻碎彻底查刺",
                    detail: "煮粥期间，鳕鱼贴柠檬片去腥 5 分钟后挑去柠檬，上锅蒸 7 分钟至熟透，用干净手指仔细将鱼肉捻成细软鱼茸，顺便确保没有任何细小鱼刺残留。",
                    durationMinutes: 8,
                    keyTip: "选购鳕鱼时认准扁雪白鳞片细密的银鳕鱼或大西洋真鳕鱼，切忌误买油脂难消化的“油鱼（异鳞蛇鲭）”导致宝宝腹泻排油！"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "西兰花焯水削取翠绿花蕾",
                    detail: "西兰花小朵放入沸水中焯烫 1 分钟捞出，用小刀轻轻削下顶端最嫩的绿色花蕾颗粒（天然的细小颗粒非常适合8月龄）。",
                    durationMinutes: 2,
                    keyTip: "只削顶部花珠完全没有粗硬纤维，宝宝舌头一抿即化。"
                ),
                CookingStep(
                    stepNumber: 4,
                    title: "合入稠粥微煮融合",
                    detail: "将鳕鱼茸和西兰花蕾碎倒入熬好的浓稠白粥中，小火边搅边煮 2 分钟，让鱼肉鲜甜充分融入粥底即可关火。",
                    durationMinutes: 2,
                    keyTip: "银鳕鱼自带淡淡奶香与微咸海味，无需任何调味宝宝也超爱吃。"
                )
            ],
            ageAdaptationTip: "8月龄按 1:7 熬稠粥并将鱼肉捻成细茸；10-12月龄按 1:5 熬成软烂厚粥/软饭，鱼肉保留小瓣状。",
            storageAndSafetyTip: "再次提醒中国宝妈辨别真假鳕鱼：真鳕鱼/银鳕鱼肉质洁白细腻易分层，价格较高；超市十几元一斤切片粗硬的多为油鱼，含蜡酯婴幼儿无法消化，千万别买错。",
            videoTutorial: nil
        ),

        // MARK: 13. 嫩滑鳕鱼水蒸蛋 (8m+, 含视频)
        Recipe(
            id: "r13",
            title: "镜面嫩滑鳕鱼水蒸蛋",
            subtitle: "布丁般入口即化 · 1:1.5温水过筛零蜂窝秘籍",
            imageName: "r13",
            minMonth: 8,
            maxMonth: 36,
            category: .ironProtein,
            mealTimeSuggestion: "午餐或早餐高蛋白配菜",
            prepMinutes: 18,
            textureDescription: "布丁冻状嫩滑细腻",
            nutritionHighlights: ["双重优质蛋白", "入口即化", "补脑高钙"],
            allergenTags: [.eggYolk, .eggWhite, .fish],
            ingredients: [
                IngredientItem(name: "新鲜鸡蛋", amount: "1个（去壳约50克）", prepNote: "若1岁内尚未排敏蛋清，可改用2颗生蛋黄替代全蛋", isMain: true),
                IngredientItem(name: "无刺银鳕鱼（或真鳕鱼）", amount: "25克", prepNote: "柠檬片去腥蒸熟捻碎", isMain: true),
                IngredientItem(name: "40℃温开水", amount: "75毫升（蛋液的1.5倍）", prepNote: "温水比例精准是水蒸蛋嫩而不散的黄金公式", isMain: false),
                IngredientItem(name: "核桃油或熟亚麻籽油", amount: "2滴", prepNote: "蒸好后滴在镜面增香", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "超细目不锈钢滤网", "耐高温陶瓷蒸碗", "盘子或耐高温保鲜膜"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "鳕鱼提前蒸至八分熟捻碎",
                    detail: "鳕鱼块贴柠檬片腌 5 分钟去腥，上锅蒸 5 分钟定型熟化，取出用手指仔细捏成细碎鱼茸并确认无任何小刺（倒掉碗底腥水）。",
                    durationMinutes: 6,
                    keyTip: "先把鳕鱼蒸一下去腥水再入蛋羹，蒸出的蛋羹清香甘甜绝无鱼腥味！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "黄金1:1.5温水搅匀并过筛",
                    detail: "鸡蛋打入碗中轻柔打散，倒入 1.5 倍体积（约 75 毫升）的温开水搅匀。将蛋液通过细滤网过滤到陶瓷蒸碗中，滤除气泡与未散蛋筋。",
                    durationMinutes: 3,
                    keyTip: "过筛后表面若还有零星小泡用勺尖撇净，这是蒸出平滑“镜面”的关键。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "扣盘中小火蒸8分钟再铺鱼茸焖熟",
                    detail: "蒸碗上倒扣一个平盘（或覆耐高温保鲜膜扎几个小孔防冷凝水滴落）。水烧开后放入蒸碗，转中小火蒸 8 分钟至表面刚凝固，揭盖撒上熟鳕鱼茸，再盖上蒸 2 分钟，关火焖 3 分钟即可。",
                    durationMinutes: 13,
                    keyTip: "切忌全程猛火大沸，否则内部水沸腾会把蒸蛋冲成老硬蜂窝状！"
                )
            ],
            ageAdaptationTip: "8-11月龄若未试过蛋清，可用 2 颗生蛋黄 + 60ml 温水同样做出纯蛋黄鳕鱼羹；1岁以上已适应全蛋可直接加 2 滴低钠宝宝酱油提鲜。",
            storageAndSafetyTip: "水蒸蛋同时含有鸡蛋与鱼类两种常见高敏食材，请确保宝宝此前已分别单独吃过鸡蛋和鳕鱼且无过敏反应后再组合制作。现蒸现吃口感最滑嫩。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r13",
                durationText: "00:15 分步演示",
                summaryTitle: "零气孔镜面鳕鱼水蒸蛋 1:1.5 黄金比例法",
                bilibiliSearchKeyword: "宝宝辅食 鳕鱼蒸蛋怎么蒸嫩滑",
                xiachufangSearchKeyword: "宝宝辅食鳕鱼水蒸蛋"
            )
        ),

        // MARK: 14. 鸡胸肉青菜细软面 (8m+)
        Recipe(
            id: "r14",
            title: "嫩滑鸡胸肉小油菜细软面",
            subtitle: "温和低脂白肉 · 鸡肉滑嫩不柴配翠绿青菜汤面",
            imageName: "r14",
            minMonth: 8,
            maxMonth: 18,
            category: .staple,
            mealTimeSuggestion: "早午餐或晚餐易消化主食",
            prepMinutes: 18,
            textureDescription: "软滑短面配细腻肉绒",
            nutritionHighlights: ["低脂高蛋白", "温和好消化", "清甜暖胃"],
            allergenTags: [.wheat],
            ingredients: [
                IngredientItem(name: "婴幼儿无盐细面条", amount: "20克", prepNote: "折成 1cm 左右短段", isMain: true),
                IngredientItem(name: "新鲜鸡胸肉（或去皮鸡小胸）", amount: "20克", prepNote: "鸡小胸肉质比大鸡胸更细嫩", isMain: true),
                IngredientItem(name: "上海青（小油菜）嫩叶", amount: "15克", prepNote: "仅取嫩叶焯水切碎", isMain: false),
                IngredientItem(name: "淀粉（玉米淀粉）", amount: "1克（极少许）", prepNote: "锁住生鸡肉末水分防煮柴", isMain: false),
                IngredientItem(name: "核桃油", amount: "2滴", prepNote: "出锅提香", isMain: false)
            ],
            toolsNeeded: ["小奶锅", "熟食砧板与刀具"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "生鸡胸肉剁绒加少许水淀粉抓嫩",
                    detail: "鸡小胸去筋洗净，直接生剁成细腻肉绒，放入小碗加 1 小勺清水和一丁点玉米淀粉（约 1 克）及 1 滴食用油顺时针搅匀浆嫩。",
                    durationMinutes: 4,
                    keyTip: "鸡胸肉煮熟再剁容易发干塞牙；生肉绒裹薄薄水淀粉滑入汤中，嫩得像豆腐脑！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "小油菜焯水切极碎",
                    detail: "小油菜嫩叶入沸水焯烫 30 秒去草酸，捞出切得细碎备用。",
                    durationMinutes: 2,
                    keyTip: "青菜最后出锅前再放，颜色碧绿、维生素C损失最少。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "煮软面条后滑散鸡肉绒",
                    detail: "锅中烧开 250 毫升清水，下入折短的宝宝细面条中小火煮 4-5 分钟至八分软烂；转微火将浆好的鸡肉绒倒入，迅速用筷子划散成雪白细腻肉花，再煮 2 分钟至全熟，撒入青菜碎滚 30 秒即可出锅。",
                    durationMinutes: 8,
                    keyTip: "下鸡肉绒时一定要转小火迅速用筷子搅散，就不会结成大硬团。"
                )
            ],
            ageAdaptationTip: "8-9月龄面条折成 1cm 并将鸡肉剁成极细肉绒；12月龄以上可将鸡肉切成细丝做成青菜鸡丝面。",
            storageAndSafetyTip: "在肠胃轻微不适或刚恢复食欲的日子，清淡温和的鸡肉青菜细软面是非常理想的过渡主食。",
            videoTutorial: nil
        )
    ]
}
