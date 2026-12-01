import Foundation

extension RecipeDatabase {
    static let stage4To6Recipes: [Recipe] = [
        // MARK: 15. 鲜虾仁小油菜软粥 (9m+, 含视频)
        Recipe(
            id: "r15",
            title: "鲜甜大虾仁小油菜稠粥",
            subtitle: "天然海味提鲜零加盐 · 弹嫩虾碎锻炼牙床咀嚼",
            imageName: "r15",
            minMonth: 9,
            maxMonth: 20,
            category: .staple,
            mealTimeSuggestion: "午餐或晚餐正餐",
            prepMinutes: 30,
            textureDescription: "软糯颗粒稠粥配细嫩虾末",
            nutritionHighlights: ["高钙高蛋白", "富含锌硒", "天然鲜甜"],
            allergenTags: [.shellfish],
            ingredients: [
                IngredientItem(name: "大米（或胚芽米）", amount: "30克", prepNote: "淘洗后浸泡20分钟", isMain: true),
                IngredientItem(name: "鲜活基围虾或大青虾", amount: "4只（净虾仁约30克）", prepNote: "去头去壳，挑净背部与腹部两条虾线", isMain: true),
                IngredientItem(name: "小油菜嫩叶", amount: "20克", prepNote: "焯水后切碎", isMain: false),
                IngredientItem(name: "生姜或柠檬", amount: "1薄片", prepNote: "腌虾去腥用", isMain: false),
                IngredientItem(name: "核桃油", amount: "2滴", prepNote: "煮粥或出锅滴入", isMain: false)
            ],
            toolsNeeded: ["砂锅或小炖锅", "牙签（挑虾线）", "刀具"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "熬制六倍浓稠白粥底",
                    detail: "浸泡好的 30 克大米加约 180 毫升清水入锅，大火烧开转小火慢熬 20 分钟至米粒饱满软烂、粥汁浓稠。",
                    durationMinutes: 20,
                    keyTip: "熬粥时滴 1 滴核桃油不仅米香更浓，还能有效防止扑锅溢水。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "鲜虾挑双线去腥剁成小颗粒",
                    detail: "鲜虾剥壳，用牙签在虾背第2节挑出黑虾线，再翻面挑净腹部细黑筋。贴姜片或柠檬片腌 5 分钟去腥，随后用刀剁成约 0.2-0.3 厘米的粉嫩虾仁碎。",
                    durationMinutes: 6,
                    keyTip: "若鲜虾难剥壳，可提前放冷冻室冻 15 分钟定型，剥壳又快又完整！"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "先下虾碎变红再入青菜即刻关火",
                    detail: "白粥熬好后倒入虾仁碎迅速搅散，中火煮 2 分钟至虾仁完全变粉红熟透，再撒入焯水切碎的小油菜叶搅匀煮 30 秒即关火，虾肉最鲜嫩不老。",
                    durationMinutes: 3,
                    keyTip: "虾仁极易熟，千万不要一开始就和生米同熬20分钟，否则虾肉缩水变硬难嚼。"
                )
            ],
            ageAdaptationTip: "9-10月龄将虾仁剁成米粒大小的碎末；12月龄以上可切成 0.5-0.8cm 小虾段锻炼牙齿咀嚼。",
            storageAndSafetyTip: "虾蟹甲壳类属于典型高敏海鲜，初次给宝宝添加鲜虾务必上午少量尝试，连续观察3天皮肤及排便无异常后再常规食用。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r15",
                durationText: "00:15 分步演示",
                summaryTitle: "鲜虾去双虾线、鲜嫩不老小油菜虾仁粥做法",
                bilibiliSearchKeyword: "宝宝辅食 青菜虾仁粥做法",
                xiachufangSearchKeyword: "宝宝青菜虾仁粥"
            )
        ),

        // MARK: 16. 香蕉铁棍山药无糖蒸糕 (9m+, 含视频)
        Recipe(
            id: "r16",
            title: "香蕉铁棍山药无面粉蒸糕",
            subtitle: "不加糖不加面粉也蓬松 · 绵软香甜手指食物首选",
            imageName: "r16",
            minMonth: 9,
            maxMonth: 30,
            category: .fingerFood,
            mealTimeSuggestion: "上午加餐或早餐主食（BLW自主进食）",
            prepMinutes: 25,
            textureDescription: "松软绵润小方块（一抿即化不掉渣）",
            nutritionHighlights: ["无小麦麸质", "零糖天然甜", "锻炼手抓"],
            allergenTags: [.yam, .eggYolk],
            ingredients: [
                IngredientItem(name: "去皮铁棍山药", amount: "70克", prepNote: "戴手套去皮切小段，无需提前蒸", isMain: true),
                IngredientItem(name: "熟透香蕉", amount: "50克（约半根）", prepNote: "提供天然甜味与湿润蓬松感", isMain: true),
                IngredientItem(name: "鸡蛋黄（1岁+可用全蛋1个）", amount: "2颗生蛋黄", prepNote: "9-11月龄仅用生蛋黄避开蛋清过敏", isMain: true),
                IngredientItem(name: "植物油（刷模具防粘）", amount: "几滴", prepNote: "内壁底部铺硅油纸更易脱模", isMain: false)
            ],
            toolsNeeded: ["辅食料理机（高速搅打充气）", "耐高温玻璃蒸碗", "耐高温保鲜膜"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "生山药与香蕉蛋黄一同入机",
                    detail: "戴一次性手套将生铁棍山药去皮切小块，连同切片熟香蕉、2颗生蛋黄（1岁以上无过敏可直接打入1个全蛋）全部放入辅食料理机杯中。",
                    durationMinutes: 3,
                    keyTip: "生铁棍山药富含天然黏液蛋白，无需加一克面粉就能起到打发支撑作用，小麦过敏宝宝也能安心吃！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "持续高速搅打3分钟充入绵密气泡",
                    detail: "启动料理机高速连续搅打 2.5-3 分钟（中途可停顿10秒防电机过热），直到山药蛋糊体积明显膨胀变白、表面布满细腻小气泡呈浓稠缎带状。",
                    durationMinutes: 3,
                    keyTip: "蒸糕松软不发死的核心秘诀就是“打够3分钟充入空气”！"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "入模覆膜扎孔大火蒸18分钟",
                    detail: "耐高温小方碗底部垫硅油纸、四周刷薄油，倒入打发好的山药香蕉糊轻震两下排去大气泡。覆盖耐高温保鲜膜并用牙签扎6个小透气孔，冷水上锅，水开后中大火蒸 18 分钟，关火虚焖 3 分钟再开盖。",
                    durationMinutes: 21,
                    keyTip: "关火后一定要焖 3 分钟让温度平缓下降，蒸糕才不会骤冷回缩塌腰。"
                ),
                CookingStep(
                    stepNumber: 4,
                    title: "温凉脱模切成宝宝一口小方块",
                    detail: "微温后倒扣轻松脱模，切成 1.5-2 厘米见方的小块摆在吸盘餐盘里，让宝宝自己小手抓着吃。",
                    durationMinutes: 2,
                    keyTip: "也可在入锅蒸前表面撒几粒无盐黑芝麻或蔓越莓碎点缀。"
                )
            ],
            ageAdaptationTip: "9-11月龄用 2 颗生蛋黄制作避免蛋清致敏，切成条状方便整把抓握；12月龄以上用 1 个全蛋制作更加蓬松Q弹，切成小方丁锻炼拇指食指精细对捏。",
            storageAndSafetyTip: "无面粉无添加剂的纯天然蒸糕当天室温吃口感最松软；若冷藏次日变硬，只需上蒸锅水开复蒸 3 分钟即刻恢复刚出锅时的绵软度。",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r16",
                durationText: "00:15 分步演示",
                summaryTitle: "不加面粉不塌腰！蓬松香蕉山药蒸糕打发秘诀",
                bilibiliSearchKeyword: "宝宝辅食 香蕉山药蒸糕",
                xiachufangSearchKeyword: "无面粉香蕉山药蒸糕"
            )
        ),

        // MARK: 17. 虾皮嫩豆腐滑蒸蛋 (9m+)
        Recipe(
            id: "r17",
            title: "无盐虾皮嫩豆腐滑蒸蛋",
            subtitle: "三重补钙黄金组合 · 嫩豆腐配淡干虾皮鲜掉眉毛",
            imageName: "r17",
            minMonth: 9,
            maxMonth: 36,
            category: .ironProtein,
            mealTimeSuggestion: "午餐配软饭或晚餐配菜",
            prepMinutes: 18,
            textureDescription: "滑嫩豆腐丁嵌软滑蛋羹",
            nutritionHighlights: ["三重高钙", "天然提鲜", "顺滑好嚼"],
            allergenTags: [.eggYolk, .eggWhite, .soy, .shellfish],
            ingredients: [
                IngredientItem(name: "嫩豆腐（内酯豆腐或南豆腐）", amount: "40克", prepNote: "沸水轻焯1分钟去豆腥味后切 0.6cm 小丁", isMain: true),
                IngredientItem(name: "鸡蛋", amount: "1个", prepNote: "蛋清未排敏可用2颗蛋黄替代", isMain: true),
                IngredientItem(name: "婴幼儿淡干无盐头水虾皮", amount: "2克（一小撮）", prepNote: "温水淘洗浸泡15分钟进一步去盐分并剁极碎", isMain: false),
                IngredientItem(name: "温开水", amount: "65毫升", prepNote: "因豆腐本身含水，温水调为蛋液的1.3倍即可", isMain: false),
                IngredientItem(name: "核桃油或芝麻香油", amount: "2滴", prepNote: "出锅增香", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "细滤网", "陶瓷浅蒸碗"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "嫩豆腐焯水铺底与虾皮泡淡切碎",
                    detail: "无盐淡干虾皮用温水浸泡 15 分钟换水沥干，剁成细绒；嫩豆腐切 0.6 厘米小方丁，沸水烫 1 分钟去豆腥后沥干水分均匀铺在蒸碗底部。",
                    durationMinutes: 5,
                    keyTip: "买虾皮一定要选配料表只有“毛虾”、钠含量低的淡干无盐虾皮，泡水后更放心。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "过筛蛋液淋入豆腐碗",
                    detail: "鸡蛋打散兑入 65 毫升温开水搅匀，用细筛网过滤淋在豆腐丁上，最后把剁碎的虾皮绒撒在表面。",
                    durationMinutes: 2,
                    keyTip: "因为豆腐在蒸的过程中会渗出少许水，温水用 1.3 倍比平时 1.5 倍更易凝固不水塌。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "扣盘中小火蒸10分钟焖3分钟",
                    detail: "碗口扣上平盘防滴水，水开后转中小火蒸 10 分钟，关火焖 3 分钟端出，滴 2 滴香油或核桃油即可。",
                    durationMinutes: 13,
                    keyTip: "虾皮自带海洋鲜香，整道菜不放一粒盐也鲜美得让宝宝大口吃光。"
                )
            ],
            ageAdaptationTip: "9-10月龄豆腐切 0.5cm 细软小丁；1岁以上可加入少许焯熟的青豆仁或玉米碎丰富色彩与嚼感。",
            storageAndSafetyTip: "本菜含鸡蛋、大豆制品及甲壳类虾皮，请确认宝宝均已耐受后再制作。",
            videoTutorial: nil
        ),

        // MARK: 18. 红薯山药双色手指蒸条 (9m+)
        Recipe(
            id: "r18",
            title: "蜜薯铁棍山药双色手指条",
            subtitle: "自主进食 BLW 启蒙第一课 · 软糯甘甜好抓不粘手",
            imageName: "r18",
            minMonth: 8,
            maxMonth: 24,
            category: .fingerFood,
            mealTimeSuggestion: "正餐配手抓主食或下午点心",
            prepMinutes: 20,
            textureDescription: "外整内糯手指粗条状（牙龈一压即扁）",
            nutritionHighlights: ["自主进食训练", "无蛋无奶无麸质", "富含钾与膳食纤维"],
            allergenTags: [.yam],
            ingredients: [
                IngredientItem(name: "烟薯或红心蜜薯", amount: "50克", prepNote: "选少筋甜糯的品种，去皮切食指长短条", isMain: true),
                IngredientItem(name: "铁棍山药", amount: "50克", prepNote: "戴手套去皮，切约 1cm 见方、6cm 长短条", isMain: true)
            ],
            toolsNeeded: ["蒸锅", "一次性手套", "波浪切条刀（可选，增加防滑纹理）"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "切成大人食指粗细的防滑长条",
                    detail: "红薯洗净削去厚皮（贴皮一层白筋一并削净防塞牙），戴手套将铁棍山药削皮。两者均切成粗约 1-1.2 厘米、长约 6-7 厘米的长条（比宝宝小拳头略长出2厘米，方便攥住小拳头啃咬露出的顶端）。",
                    durationMinutes: 4,
                    keyTip: "如果有波浪纹切刀切成狼牙条纹状，宝宝湿漉漉的小手抓起来更防滑不易掉！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "垫蒸笼纸隔水蒸16分钟",
                    detail: "蒸屉铺硅胶蒸垫或硅油纸（避免盘底积水把红薯泡得湿烂抓不起来），间隔摆入红薯条和山药条，水开后中大火蒸 15-18 分钟。",
                    durationMinutes: 16,
                    keyTip: "理想状态是用大人拇指和食指轻捏一下就能轻松压扁，但拿在手里又不会直接断碎（模拟宝宝牙龈咀嚼力度）！"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "微晾表皮收干摆盘自主抓握",
                    detail: "出锅晾置 3-5 分钟至温热不烫手，表面水汽微收不粘手后放入吸盘碗，每次先给宝宝面前放 2-3 根鼓励自己抓握送入口中。",
                    durationMinutes: 3,
                    keyTip: "一次别堆满一整盘，放 2 根宝宝专注力更高、不容易全抓烂扔地上。"
                )
            ],
            ageAdaptationTip: "8-9月龄切 6cm 长条练整掌抓握（Palmar grasp）；10-12月龄可切成 1.2cm 小方丁练拇食指精细对捏（Pincer grasp）。",
            storageAndSafetyTip: "若是山药过敏宝宝，可直接用南瓜条、胡萝卜蒸条或土豆蒸条替代山药。宝宝手抓进食时务必端坐于宝宝餐椅内，大人全程在旁微笑看护，切忌边跑边喂。",
            videoTutorial: nil
        ),

        // MARK: 19. 牛里脊胡萝卜焖软饭 (9m+)
        Recipe(
            id: "r19",
            title: "香甜牛里脊胡萝卜焖软饭",
            subtitle: "从稠粥升级软饭关键过渡 · 粒粒吸饱高汤营养密",
            imageName: "r19",
            minMonth: 9,
            maxMonth: 24,
            category: .staple,
            mealTimeSuggestion: "午餐或晚餐正餐主食",
            prepMinutes: 28,
            textureDescription: "湿润软烂颗粒软饭（约3-4倍水米饭）",
            nutritionHighlights: ["高能量密度", "补铁补锌", "咀嚼进阶"],
            allergenTags: [.beef],
            ingredients: [
                IngredientItem(name: "熟软米饭（或生大米30克熬制）", amount: "70克", prepNote: "比大人米饭多加1.5倍水煮出的湿软饭", isMain: true),
                IngredientItem(name: "新鲜牛里脊肉", amount: "25克", prepNote: "逆纹剁成细小肉末", isMain: true),
                IngredientItem(name: "胡萝卜", amount: "20克", prepNote: "切成 0.3cm 极细小碎丁", isMain: false),
                IngredientItem(name: "西兰花或青菜碎", amount: "15克", prepNote: "焯水切碎出锅前拌入", isMain: false),
                IngredientItem(name: "牛油果油或核桃油", amount: "3滴", prepNote: "低温轻煸胡萝卜释放脂溶性胡萝卜素", isMain: false)
            ],
            toolsNeeded: ["小不粘奶锅"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "牛里脊肉末加温水抓匀防结团",
                    detail: "牛里脊去筋膜剁成细末，加 1 勺清水和 1 滴食用油顺时针搅匀（水油封肉法让瘦牛肉久焖依然松散软嫩不柴）。",
                    durationMinutes: 4,
                    keyTip: "生牛肉末提前兑一勺水搅散，下锅绝对不会炒成硬疙瘩！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "微油轻炒胡萝卜碎与牛肉末",
                    detail: "不粘锅刷薄油开最小火，先放入胡萝卜细丁翻炒 1 分钟至出金黄色香气，倒入牛肉末迅速划散至刚刚变色，立即冲入 120 毫升温开水小火炖煮 8 分钟把肉和胡萝卜煮酥软。",
                    durationMinutes: 10,
                    keyTip: "全程最小火慢煨，不做高温爆炒产生油烟。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "拌入软米饭小火焖至收汁绵软",
                    detail: "倒入熟软米饭用铲子压散拌匀，盖上锅盖最小火焖煮 4-5 分钟让米粒吸饱甜香肉汤变得软糯湿润，最后撒入焯熟的西兰花碎翻拌 30 秒关火。",
                    durationMinutes: 5,
                    keyTip: "汤汁收到湿润裹住饭粒（既不是汤泡饭也不干硬）宝宝最容易成团吞咽。"
                )
            ],
            ageAdaptationTip: "9-10月龄焖得更湿软（介于厚粥与软饭之间）；12月龄以上保留完整软米粒嚼感。",
            storageAndSafetyTip: "注意区分“软饭”与“汤泡饭”：汤泡饭米粒偏硬且宝宝容易连汤囫囵吞下不咀嚼伤胃；焖软饭是米粒本身吸透水分软化且汤汁收干，才能真正锻炼咀嚼！",
            videoTutorial: nil
        ),

        // MARK: 20. 无糖松软南瓜小发糕 (10m+, 含视频)
        Recipe(
            id: "r20",
            title: "无糖海绵松软南瓜小发糕",
            subtitle: "一次醒发零失败 · 满屋麦香南瓜甜，无蛋无奶超友好",
            imageName: "r20",
            minMonth: 10,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "早餐主食或外出便携点心",
            prepMinutes: 45,
            textureDescription: "蜂窝气孔海绵松软状",
            nutritionHighlights: ["无蛋无奶配方", "酵母发酵好消化", "松软不噎"],
            allergenTags: [.wheat],
            ingredients: [
                IngredientItem(name: "去皮老南瓜或贝贝南瓜", amount: "80克", prepNote: "蒸熟压泥后放温至35℃以下", isMain: true),
                IngredientItem(name: "普通中筋面粉", amount: "75克", prepNote: "家常包子馒头面粉即可", isMain: true),
                IngredientItem(name: "耐低糖高活性干酵母", amount: "1克", prepNote: "选无铝配料干净的纯干酵母", isMain: false),
                IngredientItem(name: "35℃温水", amount: "35-45毫升", prepNote: "视南瓜泥干湿程度少量多次加入", isMain: false),
                IngredientItem(name: "去核红枣碎（可选）", amount: "2颗", prepNote: "剪成极细小枣丁点缀增甜，不要大块枣皮", isMain: false)
            ],
            toolsNeeded: ["蒸锅", "6寸小碗或硅胶辅食模具", "保鲜膜"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "蒸南瓜压泥放至微温不烫手",
                    detail: "南瓜切片大火蒸 15 分钟至软烂，趁热压成细腻南瓜泥。务必等待南瓜泥降温至 35℃ 左右（手摸微温不烫），否则高温会直接烫死酵母导致发不起来！",
                    durationMinutes: 18,
                    keyTip: "手摸微温再放酵母，是新手做发糕 100% 成功的铁律。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "酵母温水化开调成浓稠挑起不落面糊",
                    detail: "将 1 克干酵母溶于 35 毫升温水中静置 2 分钟化开，倒入温南瓜泥与 75 克中筋面粉，用筷子充分搅拌成无干粉、粘稠有阻力的面糊（挑起一团缓慢下坠而非稀水状）。",
                    durationMinutes: 4,
                    keyTip: "发糕面糊比揉面团湿，但不能调太稀，呈浓稠缎带阻力感蒸出来气孔最漂亮。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "入模温暖处醒发至1.8倍大",
                    detail: "蒸碗刷薄薄一层植物油防粘，倒入南瓜面糊，手指沾水把表面轻轻抹平（可撒少许去皮红枣细碎）。盖保鲜膜置于蒸锅温水（约40℃不开火）上方温暖湿润处醒发 25-30 分钟至体积明显长高近两倍、侧面可见丰富蜂窝气孔。",
                    durationMinutes: 25,
                    keyTip: "看状态不死守时间：体积膨胀至 1.8 倍大即可开蒸，发过头会有酸味。"
                ),
                CookingStep(
                    stepNumber: 4,
                    title: "覆膜扎孔大火蒸22分钟焖5分钟",
                    detail: "保鲜膜扎几个小孔防滴水，直接开火，水沸后转中大火连续蒸 22 分钟，关火后不开盖焖 5 分钟定型，温凉脱模切小三角块即可。",
                    durationMinutes: 27,
                    keyTip: "无蛋无奶纯素配方，对鸡蛋过敏、牛奶蛋白过敏的宝宝是绝佳松软手指主食！"
                )
            ],
            ageAdaptationTip: "10-11月龄撕开外层略干表皮，给宝宝抓中心最松软的蜂窝芯；12月龄以上可直接切小三角块手抓配粥喝奶。",
            storageAndSafetyTip: "一次做一碗吃不完可切块密封冷冻保存 2 周，早上给宝宝做早餐时无需解冻直接水开蒸 5 分钟就像刚出锅一样宣软香甜！",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r20",
                durationText: "00:15 分步演示",
                summaryTitle: "无蛋无奶无糖！零失败海绵南瓜小发糕面糊状态",
                bilibiliSearchKeyword: "宝宝辅食 无糖南瓜发糕",
                xiachufangSearchKeyword: "宝宝无糖南瓜发糕"
            )
        ),

        // MARK: 21. 三文鱼西葫芦鸡蛋小软饼 (11m+)
        Recipe(
            id: "r21",
            title: "三文鱼西葫芦鲜嫩小软饼",
            subtitle: "一口一个手指能量饼 · 有鱼有菜有主食营养一步到位",
            imageName: "r21",
            minMonth: 11,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "早餐主食或正餐手抓饼",
            prepMinutes: 20,
            textureDescription: "两面微黄内里湿润柔嫩小圆饼",
            nutritionHighlights: ["深海DHA", "菜肉主食三合一", "软嫩不硬"],
            allergenTags: [.fish, .wheat, .eggYolk, .eggWhite],
            ingredients: [
                IngredientItem(name: "新鲜无刺三文鱼肉", amount: "30克", prepNote: "柠檬片去腥5分钟后切极细小碎丁", isMain: true),
                IngredientItem(name: "嫩西葫芦", amount: "40克", prepNote: "去皮擦细丝再切几刀变短", isMain: true),
                IngredientItem(name: "鸡蛋", amount: "1个", prepNote: "全蛋打散，使小饼松软柔嫩", isMain: true),
                IngredientItem(name: "低筋或中筋面粉", amount: "25克", prepNote: "面粉宁少勿多，饼才软嫩不硬", isMain: false),
                IngredientItem(name: "清水", amount: "15毫升", prepNote: "调成可缓慢流动的稀稠面糊", isMain: false),
                IngredientItem(name: "牛油果油（刷锅用）", amount: "几滴", prepNote: "硅胶刷薄薄刷一层即可", isMain: false)
            ],
            toolsNeeded: ["平底不粘锅", "擦丝器", "硅胶油刷"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "三文鱼去腥切碎与西葫芦擦短丝",
                    detail: "三文鱼用柠檬片去腥后仔细检查无刺，剁成细碎鱼蓉；嫩西葫芦洗净削薄皮，擦成细丝后用刀切短成 0.5-1 厘米小段方便宝宝咬断。",
                    durationMinutes: 5,
                    keyTip: "西葫芦含水量高且自带清甜，煎出来的小饼内部特别湿润不会干硬！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "混合鸡蛋与少量面粉调成流动面糊",
                    detail: "大碗中放入西葫芦丝、三文鱼碎，打入1个鸡蛋，筛入25克面粉和15毫升清水，搅匀成勺子舀起能顺畅滑落的稀稠糊状。",
                    durationMinutes: 3,
                    keyTip: "小软饼不硬的秘诀是“蛋菜多、面粉少”，面粉加多了就会变成嚼不动的死面饼。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "平底锅薄油小火慢烙焖熟",
                    detail: "平底不粘锅薄刷一层牛油果油开最小火预热，每勺舀 15 克面糊摊成直径 4 厘米的小圆饼。盖上锅盖小火焖煎 2 分钟定型翻面，锅边淋一小勺清水再盖盖焖煎 2 分钟，按压回弹即彻底熟透。",
                    durationMinutes: 8,
                    keyTip: "锅边淋几滴水盖盖“水煎焖熟”，不仅内部三文鱼百分百熟透，饼皮还格外柔软不上火！"
                )
            ],
            ageAdaptationTip: "11-12月龄摊得薄软一些切半喂食；1岁半以上可做成可爱卡通模具圆饼让宝宝独立拿着配小米粥。",
            storageAndSafetyTip: "煎制全程使用最小火避免焦糊产生丙烯酰胺。本食谱含鱼、蛋、小麦，适合已逐一排敏的较大月龄宝宝。",
            videoTutorial: nil
        ),

        // MARK: 22. 猪肉小白菜一口小馄饨 (11m+, 含视频)
        Recipe(
            id: "r22",
            title: "鲜猪肉小白菜薄皮小馄饨",
            subtitle: "一口一个金鱼小元宝 · 葱姜水打馅鲜嫩多汁零加盐",
            imageName: "r22",
            minMonth: 11,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "早中晚餐皆宜暖心主食",
            prepMinutes: 25,
            textureDescription: "薄滑面皮包鲜嫩细肉馅（一口大小）",
            nutritionHighlights: ["皮薄馅嫩", "锻炼整口咀嚼", "可批量冷冻备餐"],
            allergenTags: [.wheat],
            ingredients: [
                IngredientItem(name: "猪前腿瘦肉或猪里脊", amount: "50克", prepNote: "前腿夹心肉带1分细脂比纯里脊做馅更嫩滑不柴", isMain: true),
                IngredientItem(name: "小白菜或上海青嫩叶", amount: "30克", prepNote: "焯水挤干水分切极碎", isMain: true),
                IngredientItem(name: "宝宝薄馄饨皮（或普通馄饨皮一裁四）", amount: "12-15小张", prepNote: "将普通方形馄饨皮田字格切成4张4cm小方片", isMain: true),
                IngredientItem(name: "自制温葱姜水", amount: "15毫升", prepNote: "葱段姜片泡温水10分钟取净水打肉馅", isMain: false),
                IngredientItem(name: "无盐虾皮粉或香菇粉（可选）", amount: "1克", prepNote: "天然提鲜，海鲜过敏则只加香菇粉或不加", isMain: false),
                IngredientItem(name: "核桃油或芝麻油", amount: "5滴", prepNote: "锁住菜肉水分提香", isMain: false)
            ],
            toolsNeeded: ["辅食料理机", "汤锅", "分格保鲜盒"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "分次打入葱姜水搅出嫩滑多汁肉泥",
                    detail: "猪肉切块入辅食机打成细腻肉糜盛入碗中，分 2 次加入 15 毫升葱姜水，用筷子始终顺时针搅打上劲，直到水分完全被肉纤维吃进去呈水润粉嫩状。",
                    durationMinutes: 5,
                    keyTip: "肉馅不干柴的灵魂在于“打葱姜水”，煮熟后一口咬开自带清甜汤汁！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "拌入焯水青菜碎与几滴核桃油",
                    detail: "小白菜焯水30秒冲凉挤去多余水分剁成细末，拌入猪肉泥中，滴入 4 滴核桃油（或芝麻香油）顺时针拌匀锁水。",
                    durationMinutes: 4,
                    keyTip: "1岁内完全无需放盐；1岁以上可滴 3 滴低钠宝宝酱油。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "一裁四超薄皮包成迷你金鱼小馄饨",
                    detail: "将市售薄馄饨皮用刀十字对切成 4 张迷你小方皮（边长约4厘米）。每张中心只放花生米大小一点点肉馅，对角一折或掌心轻轻一拢捏紧中心，留出飘逸薄尾巴易煮烂好吞咽。",
                    durationMinutes: 8,
                    keyTip: "切忌贪多塞大团肉馅，小宝宝吃馄饨讲究“皮薄馅少一口一个”防噎呛！"
                ),
                CookingStep(
                    stepNumber: 4,
                    title: "宽水微沸煮至浮起透明再滚2分钟",
                    detail: "锅中水烧开后下入 8-10 颗迷你小馄饨，用勺背轻推防粘底，中火煮至小馄饨全部浮起、面皮半透明且肉芯全熟（约 3-4 分钟），连少许清汤盛碗温凉喂食。",
                    durationMinutes: 5,
                    keyTip: "汤底可丢两朵紫菜碎（1岁+）或番茄碎，鲜美度瞬间拉满。"
                )
            ],
            ageAdaptationTip: "11-12月龄吃之前可用辅食剪将一颗小馄饨对半剪开检查烫度并方便咀嚼；1岁半以上让宝宝用小勺自己舀着吃。",
            storageAndSafetyTip: "强烈推荐周末一次包 50-60 颗排在分格冷冻盒里速冻，平时工作日赶时间烧水 4 分钟就能端出一碗热乎营养正餐，冷冻可存 2 周！",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r22",
                durationText: "00:15 分步演示",
                summaryTitle: "肉馅打水嫩多汁、一裁四迷你金鱼小馄饨包法",
                bilibiliSearchKeyword: "宝宝辅食 一口小馄饨包法",
                xiachufangSearchKeyword: "宝宝一口小馄饨"
            )
        ),

        // MARK: 23. 牛里脊西兰花高铁软饼 (11m+)
        Recipe(
            id: "r23",
            title: "牛里脊西兰花高铁手抓软饼",
            subtitle: "抓着吃的补铁能量站 · 山药蛋液赋能牛肉嫩滑不塞牙",
            imageName: "r23",
            minMonth: 11,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "午餐手抓主菜或早餐",
            prepMinutes: 22,
            textureDescription: "松软弹嫩肉菜小圆饼",
            nutritionHighlights: ["高效补铁补锌", "高维C促铁吸收", "不柴不塞牙"],
            allergenTags: [.beef, .wheat, .eggYolk, .eggWhite],
            ingredients: [
                IngredientItem(name: "新鲜牛里脊", amount: "45克", prepNote: "去筋膜切小块", isMain: true),
                IngredientItem(name: "西兰花嫩朵", amount: "25克", prepNote: "沸水焯烫1分钟切碎", isMain: true),
                IngredientItem(name: "鸡蛋", amount: "1个", prepNote: "与生牛肉同打让肉饼蓬松如蛋糕", isMain: true),
                IngredientItem(name: "低筋面粉（或玉米淀粉）", amount: "15克", prepNote: "小麦过敏宝宝可全换玉米淀粉做成纯肉饼", isMain: false),
                IngredientItem(name: "生姜水", amount: "5毫升", prepNote: "去腥增嫩", isMain: false),
                IngredientItem(name: "植物油", amount: "少许", prepNote: "平底锅薄刷", isMain: false)
            ],
            toolsNeeded: ["辅食料理机", "平底不粘锅"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "牛肉块与全蛋同入料理机搅打蓬松",
                    detail: "牛里脊泡去血水沥干，放入辅食料理机，直接打入 1 个鸡蛋和 5 毫升生姜水，高速搅打 1 分钟至牛肉泥吸收蛋液呈细腻蓬松的淡粉色慕斯状。",
                    durationMinutes: 5,
                    keyTip: "生牛肉和全蛋一起高速搅打充气，煎出的牛肉饼像舒芙蕾一样软嫩完全不塞牙！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "拌入焯熟西兰花碎与少量粉类",
                    detail: "将打好的鸡蛋牛肉糊倒出，加入焯水切碎的西兰花花蕾和 15 克低筋面粉，沿同一方向翻拌均匀。",
                    durationMinutes: 3,
                    keyTip: "西兰花富含维C，与牛肉同食能把铁吸收率再提高一截。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "小火加盖水煎焖熟两面微金黄",
                    detail: "平底不粘锅薄刷油小火预热，用勺子舀成硬币厚度的迷你圆饼，盖盖小火煎 2 分钟翻面，沿锅边滴一小勺清水再盖盖焖煎 2-3 分钟至中心全熟回弹即可。",
                    durationMinutes: 8,
                    keyTip: "每块大小控制在宝宝小手两口吃完的尺寸最受青睐。"
                )
            ],
            ageAdaptationTip: "11-12月龄打成细腻牛肉慕斯糊摊软饼；18月龄以上可手剁牛肉末增加咀嚼颗粒感。",
            storageAndSafetyTip: "起锅后用铲子轻按饼中心能立刻弹回且无粉红血水渗出即为彻底熟透。",
            videoTutorial: nil
        ),

        // MARK: 24. 开胃茄汁牛肉烩软饭 (12m+, 含视频)
        Recipe(
            id: "r24",
            title: "酸甜开胃茄汁牛里脊烩软饭",
            subtitle: "专治出牙期厌食不爱吃饭 · 浓郁去皮番茄红汤裹满软米",
            imageName: "r24",
            minMonth: 12,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "午餐或晚餐主力正餐",
            prepMinutes: 25,
            textureDescription: "浓稠酸甜红汁裹软烂米饭与嫩肉丁",
            nutritionHighlights: ["开胃促食欲", "维C促红肉铁吸收", "光盘神器"],
            allergenTags: [.beef, .tomato],
            ingredients: [
                IngredientItem(name: "自然沙瓤红熟番茄", amount: "1个（约100克）", prepNote: "选粉红沙瓤西红柿汁多酸甜不涩，去皮去硬蒂", isMain: true),
                IngredientItem(name: "新鲜牛里脊", amount: "35克", prepNote: "逆纹切 0.4cm 细嫩小丁或粗肉末", isMain: true),
                IngredientItem(name: "软米饭", amount: "80克", prepNote: "温热软熟米饭", isMain: true),
                IngredientItem(name: "甜洋葱（可选）", amount: "10克", prepNote: "切极细碎末炒出天然甜香", isMain: false),
                IngredientItem(name: "玉米淀粉", amount: "2克", prepNote: "加少许水抓匀腌牛肉锁嫩", isMain: false),
                IngredientItem(name: "核桃油或牛油果油", amount: "5毫升", prepNote: "炒出番茄红素", isMain: false)
            ],
            toolsNeeded: ["小不粘炖锅"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "十字烫皮剥净番茄皮切细丁，牛肉浆嫩",
                    detail: "番茄顶部划十字刀，浇沸水烫 30 秒轻松撕去外皮（番茄皮嚼不烂易粘宝宝上颚引呕），挖去硬蒂切成细丁；牛里脊细丁加 1 小勺清水、2克淀粉和 2 滴油抓匀腌 5 分钟。",
                    durationMinutes: 5,
                    keyTip: "给2岁以内宝宝做番茄料理务必去皮，避免果皮贴住咽喉引起干呕！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "小火慢煸番茄丁至软烂出浓郁红沙汁",
                    detail: "不粘锅放少许油开小火，先将洋葱极细末炒透明出甜香，倒入番茄丁边翻炒边用硅胶铲按压，耐心炒 3 分钟直至化成浓郁红亮沙司汤底。",
                    durationMinutes: 4,
                    keyTip: "番茄红素属于脂溶性营养素，少油慢炒化成沙汁营养释放最充分、味道最浓香！"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "下牛肉丁滑散加水小火慢炖酥软",
                    detail: "倒入浆好的牛肉小丁快速翻拌变色，加入 120 毫升开水，盖盖转小火慢炖 10-12 分钟让番茄果酸将牛肉纤维软化酥嫩。",
                    durationMinutes: 12,
                    keyTip: "番茄自带有机果酸是天然嫩肉剂，慢炖10分钟牛肉入口软嫩不塞牙。"
                ),
                CookingStep(
                    stepNumber: 4,
                    title: "合入软米饭小火烩煮3分钟收浓汤汁",
                    detail: "倒入 80 克温热软米饭翻拌均匀，小火烩煮 3 分钟让每颗米粒吸饱酸甜茄汁，汤汁浓稠包裹米粒即可关火（满1岁无需加盐也极其鲜美，1岁半以上可加极微量盐或几滴无添加番茄膏）。",
                    durationMinutes: 3,
                    keyTip: "出锅前也可撒一小撮熟青豆泥或西兰花碎，红绿相间更有食欲。"
                )
            ],
            ageAdaptationTip: "12-14月龄牛肉剁成细末、烩得偏湿软；18-36月龄牛肉切 0.6cm 嫩肉丁锻炼臼齿研磨。",
            storageAndSafetyTip: "夏日炎热或宝宝长牙烦躁没胃口时，这道酸甜茄汁牛肉烩饭几乎是百试百灵的“光盘王牌”！",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r24",
                durationText: "00:15 分步演示",
                summaryTitle: "去皮炒沙汁+果酸嫩牛肉：光盘茄汁牛肉烩饭做法",
                bilibiliSearchKeyword: "宝宝辅食 茄汁牛肉烩饭",
                xiachufangSearchKeyword: "宝宝茄汁牛肉烩饭"
            )
        ),

        // MARK: 25. 海苔鲜虾猪肉小煎饼 (12m+)
        Recipe(
            id: "r25",
            title: "无盐海苔鲜虾猪肉Q弹小饼",
            subtitle: "外香里弹鲜香四溢 · 无蛋无面粉也能做的海味肉饼",
            imageName: "r25",
            minMonth: 12,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "正餐肉菜主菜或手抓餐",
            prepMinutes: 25,
            textureDescription: "Q弹软嫩多汁迷你小圆饼",
            nutritionHighlights: ["无蛋无小麦", "海苔富碘补钙", "高蛋白Q弹"],
            allergenTags: [.shellfish],
            ingredients: [
                IngredientItem(name: "鲜虾仁", amount: "50克（约6-7只大虾）", prepNote: "去壳去双虾线洗净", isMain: true),
                IngredientItem(name: "猪里脊或前腿瘦肉", amount: "45克", prepNote: "鲜虾配猪肉比纯虾饼更松软好嚼", isMain: true),
                IngredientItem(name: "婴幼儿原味无盐纯海苔碎", amount: "3克（约2小大片捏碎）", prepNote: "认准配料表仅“紫菜/条斑紫菜”零盐无油海苔", isMain: false),
                IngredientItem(name: "玉米淀粉", amount: "8克", prepNote: "锁水赋弹，小麦与鸡蛋过敏宝宝均可吃", isMain: false),
                IngredientItem(name: "胡萝卜极细碎", amount: "15克", prepNote: "焯水切极细碎增添色彩与清甜", isMain: false),
                IngredientItem(name: "柠檬汁", amount: "3滴", prepNote: "腌制去腥", isMain: false)
            ],
            toolsNeeded: ["辅食料理机", "平底不粘锅"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "虾仁猪肉滴柠檬汁打成细腻双鲜泥",
                    detail: "洗净的虾仁与猪肉块滴 3 滴鲜柠檬汁静置 5 分钟去腥，一同放入辅食料理机打成细腻有黏性的粉白色双鲜肉泥。",
                    durationMinutes: 6,
                    keyTip: "一半虾一半猪肉搭配，既有虾的Q弹鲜甜又有猪肉的柔润多汁。"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "拌入玉米淀粉、胡萝卜碎与无盐海苔碎",
                    detail: "肉泥盛入碗中，加入 8 克玉米淀粉、10 毫升清水、焯熟的胡萝卜极细末以及揉碎的无盐纯紫菜海苔碎，顺时针大力搅拌 1 分钟上劲。",
                    durationMinutes: 3,
                    keyTip: "普通成人零食海苔含大量盐、糖和味精，给宝宝买海苔一定要看钠含量选婴幼儿无盐原味紫菜片！"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "蘸水整成小圆饼水煎法焖熟",
                    detail: "掌心蘸少许清水防粘，揪一小团肉泥团圆后按扁成 0.8 厘米厚的小圆饼。平底锅薄刷油开小火放入肉饼煎至底面微黄翻面，加两勺温水盖上锅盖小火焖煎 4 分钟至水干熟透即可。",
                    durationMinutes: 10,
                    keyTip: "手掌抹一点清水再团虾滑肉泥，完全不粘手，造型圆润漂亮！"
                )
            ],
            ageAdaptationTip: "12-15月龄全部打成细腻肉泥成型；18月龄以上可留 1/3 虾仁手切成小丁混入泥中，咬下去更有弹牙惊喜感。",
            storageAndSafetyTip: "无鸡蛋、无牛奶、无小麦面粉配方，只要宝宝对虾不过敏即可放心享用！",
            videoTutorial: nil
        ),

        // MARK: 26. 红枣苹果无糖松软蒸糕 (12m+)
        Recipe(
            id: "r26",
            title: "红枣苹果无糖云朵松软蒸糕",
            subtitle: "拒绝市售奶油甜蛋糕 · 红枣苹果自带焦糖般天然甜香",
            imageName: "r26",
            minMonth: 12,
            maxMonth: 36,
            category: .fingerFood,
            mealTimeSuggestion: "下午茶健康点心或周岁小蛋糕",
            prepMinutes: 35,
            textureDescription: "戚风蛋糕般蓬松绵软块状",
            nutritionHighlights: ["零添加蔗糖", "蒸制不上火", "天然枣香"],
            allergenTags: [.eggYolk, .eggWhite, .wheat],
            ingredients: [
                IngredientItem(name: "大红枣", amount: "4颗（去核净肉约25克）", prepNote: "蒸熟后去皮去核压泥，枣皮必须剥除防卡喉", isMain: true),
                IngredientItem(name: "甜苹果", amount: "35克", prepNote: "去皮切极细小碎丁或擦泥", isMain: true),
                IngredientItem(name: "常温鸡蛋", amount: "1个（约55克）", prepNote: "常温蛋比冰冷藏蛋更容易全蛋打发稳定", isMain: true),
                IngredientItem(name: "低筋面粉", amount: "45克", prepNote: "过筛后翻拌无颗粒", isMain: true),
                IngredientItem(name: "柠檬汁", amount: "2滴", prepNote: "去蛋腥并稳定全蛋蛋白气泡", isMain: false)
            ],
            toolsNeeded: ["电动打蛋器", "面粉筛", "硅胶刮刀", "蒸锅与耐高温模具"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "红枣蒸软剥皮去核压成枣泥",
                    detail: "红枣洗净蒸 10 分钟至饱满变软，稍微放凉后撕去坚韧的红枣外皮、剔净枣核，取纯枣肉与苹果细蓉拌成香甜果泥。",
                    durationMinutes: 12,
                    keyTip: "红枣外皮坚韧不消化且容易贴住小宝宝咽喉引起呛咳，做辅食一定要去皮去核！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "常温全蛋打发至画8字不易消失",
                    detail: "无水无油大碗中打入常温鸡蛋滴 2 滴柠檬汁（底下可垫一盆40℃温水加速打发），用电动打蛋器高速打发约 4 分钟，直至蛋糊体积膨胀3倍呈乳白色，提起打蛋头滴落的纹路画“8”字能保持 5 秒不消失。",
                    durationMinutes: 5,
                    keyTip: "全蛋打发到位就无需任何泡打粉化学膨松剂，照样松软得像云朵！"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "分次筛入低筋面粉与枣泥苹果切拌均匀",
                    detail: "先加入红枣苹果泥轻柔翻拌几下，再将 45 克低筋面粉过筛分两次筛入，用刮刀像炒菜一样从底部向上“J字翻拌”均匀（切忌画圈搅拌消泡）。",
                    durationMinutes: 3,
                    keyTip: "动作轻快翻拌无干粉即停，守住气孔就是守住松软度。"
                ),
                CookingStep(
                    stepNumber: 4,
                    title: "入模覆膜水开中火蒸20分钟焖5分钟",
                    detail: "模具刷薄油垫油纸倒入面糊震两下，盖耐高温保鲜膜扎小孔，沸水上锅转中火稳定蒸 20 分钟，关火焖 5 分钟脱模切块。",
                    durationMinutes: 25,
                    keyTip: "务必等蒸锅水烧开后再放入全蛋蛋糕糊（与发糕冷水上锅不同），高温瞬间定型不沉积！"
                )
            ],
            ageAdaptationTip: "12月龄以上作为无糖健康生日蒸糕或日常下午加餐，搭配温牛奶风味绝佳。",
            storageAndSafetyTip: "零蔗糖、零黄油、零泡打粉，呵护乳牙防龋齿，蒸制工艺温润不上火。",
            videoTutorial: nil
        ),

        // MARK: 27. 三文鱼牛油果海苔小饭团 (13m+)
        Recipe(
            id: "r27",
            title: "三文鱼牛油果海苔一口小饭团",
            subtitle: "自己抓着吃的补脑主食球 · 温润奶香不散团",
            imageName: "r27",
            minMonth: 13,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "正餐自主进食主食或外出便当",
            prepMinutes: 20,
            textureDescription: "直径2.5cm一口软糯小圆饭团",
            nutritionHighlights: ["双倍脑黄金脂质", "培养独立吃饭", "高颜值便当"],
            allergenTags: [.fish],
            ingredients: [
                IngredientItem(name: "温热软米饭（可掺1/5小米同煮）", amount: "90克", prepNote: "刚煮好微温的米饭黏性最好易团成型", isMain: true),
                IngredientItem(name: "无刺三文鱼肉", amount: "30克", prepNote: "去腥蒸熟或薄油煎熟压成碎松", isMain: true),
                IngredientItem(name: "熟透牛油果", amount: "20克", prepNote: "压成奶油泥包裹米粒防干硬", isMain: false),
                IngredientItem(name: "婴幼儿无盐原味海苔碎", amount: "适量", prepNote: "若含芝麻请留意芝麻过敏，纯紫菜海苔则无芝麻", isMain: false),
                IngredientItem(name: "牛油果油或核桃油", amount: "2滴", prepNote: "拌饭防粘增香", isMain: false)
            ],
            toolsNeeded: ["蒸锅或平底锅", "一次性食品级手套或摇摇乐饭团模具"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "三文鱼煎蒸熟透压成香酥鱼碎",
                    detail: "三文鱼贴柠檬片去腥5分钟后吸干表面水汽，放入平底锅小火无油微煎（或隔水蒸8分钟）至全熟，用叉子细细压成粉橘色三文鱼碎松并再次确认无刺。",
                    durationMinutes: 8,
                    keyTip: "满1岁后将蒸熟的三文鱼在干锅里小火烘炒1分钟，鱼香瞬间升级像鱼松一样香！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "牛油果压泥拌入温热米饭与鱼碎",
                    detail: "牛油果挖肉压成细腻绿泥，放入温热的软米饭、三文鱼碎和2滴核桃油充分翻拌，让绿油油的牛油果泥像沙拉酱一样温润包裹每颗米粒。",
                    durationMinutes: 3,
                    keyTip: "牛油果泥起天然黏合作用，小饭团拿在宝宝手里不松散不掉饭粒！"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "捏成乒乓球一半大小滚上海苔碎",
                    detail: "戴一次性手套取约 15 克米饭捏紧团成直径 2.5 厘米左右的迷你圆球（或放入宝宝摇摇乐饭团模具和宝宝一起摇出来），表面轻滚一层无盐海苔碎即可。",
                    durationMinutes: 4,
                    keyTip: "让1岁半以上的宝宝亲自参与摇饭团模具，吃饭积极性翻倍！"
                )
            ],
            ageAdaptationTip: "13-16月龄捏得小巧松软（直径2cm）；18-36月龄可捏成小三角饭团，搭配一碗紫菜蛋花汤就是完美一餐。",
            storageAndSafetyTip: "含牛油果的饭团建议做好后 1 小时内食用完毕，营养与色泽最佳。",
            videoTutorial: nil
        ),

        // MARK: 28. Q弹鲜虾猪肉蔬菜小丸子 (13m+, 含视频)
        Recipe(
            id: "r28",
            title: "Q弹鲜虾猪肉胡萝卜小丸子",
            subtitle: "零添加防腐剂妈妈牌手作丸 · 虎口挤丸微沸慢养嫩弹多汁",
            imageName: "r28",
            minMonth: 13,
            maxMonth: 36,
            category: .ironProtein,
            mealTimeSuggestion: "正餐煮汤面、煮冬瓜汤或直接手抓吃",
            prepMinutes: 25,
            textureDescription: "直径2cm弹嫩软滑小肉丸",
            nutritionHighlights: ["零添加手作丸", "钙铁蛋白兼备", "百搭备餐王"],
            allergenTags: [.shellfish],
            ingredients: [
                IngredientItem(name: "鲜活大虾仁", amount: "55克", prepNote: "去壳挑双虾线洗净沥干水分", isMain: true),
                IngredientItem(name: "猪里脊或前腿瘦肉", amount: "55克", prepNote: "去筋膜切小块", isMain: true),
                IngredientItem(name: "胡萝卜", amount: "20克", prepNote: "焯水1分钟后切成极细碎末", isMain: false),
                IngredientItem(name: "玉米淀粉", amount: "6克", prepNote: "锁住肉汁保持嫩滑", isMain: false),
                IngredientItem(name: "温葱姜水", amount: "15毫升", prepNote: "去腥并增加丸子爆汁感", isMain: false),
                IngredientItem(name: "低钠宝宝酱油或极微量盐（1岁+可选）", amount: "3滴（或不加）", prepNote: "鲜虾本身已很鲜甜，原味同样好吃", isMain: false)
            ],
            toolsNeeded: ["辅食料理机", "汤锅", "小圆勺"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "猪肉虾仁搅打成细腻黏稠肉糜",
                    detail: "猪肉块与沥干水的鲜虾仁一同放入料理机，倒入 15 毫升葱姜水，高速搅打 1 分钟至肉糜发白抱团、极具黏弹性。",
                    durationMinutes: 4,
                    keyTip: "如果用冷藏微冰的猪肉和虾仁搅打，低温下肉蛋白乳化效果更好、丸子更Q弹！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "加淀粉与熟胡萝卜碎顺时针摔打上劲",
                    detail: "取出肉糜放入碗中，加入 6 克玉米淀粉和焯软的极细胡萝卜碎，用筷子顺时针快速搅拌 2 分钟至挑起倒立不掉。",
                    durationMinutes: 3,
                    keyTip: "胡萝卜提前焯软再切末，混在丸子里不会把肉丸撑散。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "关最小火微沸状态虎口挤入迷你丸",
                    detail: "锅中烧大半锅水，水烧开后立刻转最小火保持水面“似开非开无大滚花”状态！左手戴湿手套抓肉泥从虎口挤出直径 2 厘米小圆球，右手小勺蘸温水轻轻刮入锅中。",
                    durationMinutes: 8,
                    keyTip: "下丸子时一定不能大火翻滚沸水，否则丸子一下锅就被沸水冲散煮老了！"
                ),
                CookingStep(
                    stepNumber: 4,
                    title: "全部下完转中小火煮至浮起熟透",
                    detail: "所有小丸子入锅定型后，转中小火慢煮 4-5 分钟，待丸子全部轻盈浮在水面且体积微胖即彻底熟透。捞出温凉后建议对半切开防整颗呛噎再给宝宝吃。",
                    durationMinutes: 5,
                    keyTip: "给2岁内宝宝吃圆形丸子时，用剪刀对半剪开成半月形，防噎安全满分！"
                )
            ],
            ageAdaptationTip: "13-18月龄煮熟后务必对半剪成半圆形喂食；18-36月龄可搭配丝瓜、紫菜、宝宝面条做成鲜虾丸子汤面。",
            storageAndSafetyTip: "市售冷冻火锅丸多含高钠与磷酸盐添加剂，自制鲜虾猪肉丸健康零负担。煮熟沥干放凉后密封冷冻可存 2 周，随吃随煮！",
            videoTutorial: VideoTutorialInfo(
                localVideoFileName: "tutorial_r28",
                durationText: "00:15 分步演示",
                summaryTitle: "不散不老零添加！虎口挤Q弹鲜虾猪肉小丸子技巧",
                bilibiliSearchKeyword: "宝宝辅食 鲜虾猪肉小丸子",
                xiachufangSearchKeyword: "宝宝辅食虾仁猪肉丸"
            )
        ),

        // MARK: 29. 番茄鲜虾彩蔬蝴蝶面 (13m+)
        Recipe(
            id: "r29",
            title: "茄汁鲜虾西兰花彩蔬蝴蝶面",
            subtitle: "可爱小蝴蝶造型激发食欲 · 浓汁挂面勺叉抓握都好拿",
            imageName: "r29",
            minMonth: 13,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "午餐或晚餐高颜值主食",
            prepMinutes: 20,
            textureDescription: "软弹小蝴蝶面片裹浓稠茄汁虾仁",
            nutritionHighlights: ["造型趣味助自主进食", "钙铁维C均衡", "色彩缤纷"],
            allergenTags: [.shellfish, .wheat, .tomato],
            ingredients: [
                IngredientItem(name: "婴幼儿无盐果蔬蝴蝶面", amount: "35克", prepNote: "菠菜/胡萝卜/甜菜根果蔬汁着色的纯小麦蝴蝶面", isMain: true),
                IngredientItem(name: "鲜虾仁", amount: "35克（约4-5只）", prepNote: "去壳挑双虾线，切成0.6cm小虾段", isMain: true),
                IngredientItem(name: "红熟番茄", amount: "70克", prepNote: "烫水去皮切细碎小丁", isMain: true),
                IngredientItem(name: "西兰花小朵", amount: "25克", prepNote: "焯水1分钟切小朵", isMain: false),
                IngredientItem(name: "核桃油或橄榄油", amount: "4毫升", prepNote: "炒香番茄沙司", isMain: false)
            ],
            toolsNeeded: ["煮锅", "平底小炒锅"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "蝴蝶面提前宽水煮至中心无硬芯",
                    detail: "汤锅水烧开后下入宝宝蝴蝶面，中火煮 8-10 分钟（蝴蝶面中心捏合处较厚，务必夹起一片咬开确认中心无白硬芯），捞出滴2滴油防粘备用；顺便用面汤焯熟西兰花小朵。",
                    durationMinutes: 10,
                    keyTip: "蝴蝶面比细挂面耐煮，一定要试吃一片中心褶皱处完全软透再捞出！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "少油炒化去皮番茄丁并滑熟虾仁段",
                    detail: "另起小锅刷少许油，放入去皮番茄细丁小火压炒出红亮浓汁，倒入鲜虾仁小段翻炒 1 分钟至变粉红，加 50 毫升温水煮沸。",
                    durationMinutes: 4,
                    keyTip: "番茄汁包裹虾仁既去腥又让虾肉酸甜滑嫩。"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "倒入蝴蝶面与西兰花收汁挂糊",
                    detail: "放入煮软的彩色蝴蝶面和熟西兰花碎，转中小火翻拌焖煮 1-2 分钟，让浓稠茄汁牢牢挂在蝴蝶面的褶皱上即可盛盘。",
                    durationMinutes: 2,
                    keyTip: "蝴蝶面的小翅膀造型特别适合正在学用弯头叉勺的1岁+宝宝插取或手抓！"
                )
            ],
            ageAdaptationTip: "13-16月龄将蝴蝶面多煮 2 分钟并对半剪小；18月龄以上整片蝴蝶面练习儿童餐叉叉取。",
            storageAndSafetyTip: "选购彩色蝴蝶面时认准天然果蔬粉/果蔬汁着色、无人工合成色素与无额外加盐的产品。",
            videoTutorial: nil
        ),

        // MARK: 30. 电饭煲香菇滑鸡懒人焖饭 (14m+)
        Recipe(
            id: "r30",
            title: "电饭煲一锅出香菇滑鸡彩蔬焖饭",
            subtitle: "职场爸妈省心王牌 · 鲜香菇提鲜鸡腿肉滑嫩，全家共享",
            imageName: "r30",
            minMonth: 14,
            maxMonth: 36,
            category: .staple,
            mealTimeSuggestion: "全家人共享省心午晚餐（盛出宝宝份后再给大人加盐）",
            prepMinutes: 40,
            textureDescription: "喷香软糯米饭混嫩滑鸡丁与多汁香菇",
            nutritionHighlights: ["一锅出超省时", "香菇多糖提免疫", "食材多样化"],
            allergenTags: [],
            ingredients: [
                IngredientItem(name: "大米", amount: "60克", prepNote: "洗净浸泡20分钟米粒更软糯", isMain: true),
                IngredientItem(name: "去骨去皮鲜鸡腿肉", amount: "50克", prepNote: "鸡腿肉比鸡胸肉久焖更滑嫩多汁，切 0.6cm 小丁", isMain: true),
                IngredientItem(name: "鲜香菇", amount: "2朵（约25克）", prepNote: "沸水焯烫1分钟去草酸杂味后切极细小丁", isMain: true),
                IngredientItem(name: "胡萝卜", amount: "20克", prepNote: "切 0.5cm 小丁", isMain: false),
                IngredientItem(name: "甜嫩玉米粒或甜豌豆（去皮）", amount: "15克", prepNote: "小月龄建议把玉米粒外层薄衣剥除或切碎好消化", isMain: false),
                IngredientItem(name: "葱姜水与亚麻籽油", amount: "10毫升 + 3毫升", prepNote: "腌嫩鸡腿丁（大豆不过敏也可滴3滴低钠无添加酱油）", isMain: false)
            ],
            toolsNeeded: ["电饭煲（或迷你宝宝电炖盅）", "小煎锅"],
            steps: [
                CookingStep(
                    stepNumber: 1,
                    title: "鸡腿肉去皮去筋切小丁葱姜水抓腌",
                    detail: "选用琵琶腿剔骨去皮剪净黄油与筋膜，切成 0.6 厘米小嫩丁，加入 10 毫升葱姜水和少许食用油抓匀腌制 10 分钟（不加大豆酱油则对大豆过敏宝宝也完全友好）。",
                    durationMinutes: 10,
                    keyTip: "做焖饭选去皮鸡腿肉，电饭煲焖40分钟出来依然滑嫩多汁完全不柴！"
                ),
                CookingStep(
                    stepNumber: 2,
                    title: "少油煸香香菇丁胡萝卜丁激出鲜味",
                    detail: "小锅刷薄油小火将焯过水的香菇小丁和胡萝卜小丁煸炒 1 分钟激发出浓郁菌菇鲜香，倒入鸡腿丁滑炒至表面刚变白即关火。",
                    durationMinutes: 3,
                    keyTip: "鲜香菇富含鸟苷酸天然鲜味物质，稍微煸炒一下整锅饭无需味精盐巴都香飘满屋！"
                ),
                CookingStep(
                    stepNumber: 3,
                    title: "铺入电饭煲按1:1.3米水比按下煮饭键",
                    detail: "浸泡好的大米沥水放入电饭煲内胆，加入约 80 毫升清水（比成人正常焖饭略多一点点水使饭质偏软），将炒好的香菇滑鸡胡萝卜与嫩玉米碎平铺在米面之上（不要搅拌否则米夹生），按下标准煮饭/精华饭键。",
                    durationMinutes: 25,
                    keyTip: "食材平铺在生米上方，水只按生米的1.3倍加即可，因为香菇和鸡肉还会渗出鲜汁。"
                ),
                CookingStep(
                    stepNumber: 4,
                    title: "跳保温后再焖8分钟翻拌出锅",
                    detail: "电饭煲煮好提示音响后先别急着开盖，余温再焖 8 分钟，开盖用饭勺从底向上彻底翻拌松软即可盛给宝宝！",
                    durationMinutes: 8,
                    keyTip: "可按全家分量同焖一锅原味版，先盛出一小碗给宝宝，锅里剩余部分拌一点生抽蚝油就是爸妈的美味晚餐！"
                )
            ],
            ageAdaptationTip: "14-18月龄食材切 0.4-0.5cm 细丁、水量略多；18-36月龄切 0.8cm 丁锻炼自主勺食。",
            storageAndSafetyTip: "配料默认零大豆制品（无酱油版），若宝宝对大豆不过敏且已满14个月，可在腌鸡肉时滴 3-4 滴配料干净的儿童有机无添加低钠酱油。",
            videoTutorial: nil
        )
    ]
}
