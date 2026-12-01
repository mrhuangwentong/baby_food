import SwiftUI
import UIKit

enum AppTheme {
    // 温暖奶油母婴配色体系
    static let background = Color(red: 0.988, green: 0.973, blue: 0.953)      // #FCF8F3 暖奶白
    static let cardSurface = Color.white
    static let secondarySurface = Color(red: 0.969, green: 0.945, blue: 0.918) // #F7F1EA 柔米灰
    static let primaryCoral = Color(red: 0.945, green: 0.455, blue: 0.333)     // #F17455 暖柿红
    static let softPeach = Color(red: 1.000, green: 0.918, blue: 0.882)        // #FFEAE1 浅蜜桃
    static let safeGreen = Color(red: 0.220, green: 0.616, blue: 0.435)        // #389D6F 安心绿
    static let safeGreenBg = Color(red: 0.902, green: 0.969, blue: 0.933)      // #E6F7EE 浅薄荷
    static let allergenRed = Color(red: 0.863, green: 0.318, blue: 0.318)      // #DC5151 警示红
    static let allergenRedBg = Color(red: 0.992, green: 0.914, blue: 0.914)    // #FDE9E9 浅玫红
    static let warmAmber = Color(red: 0.855, green: 0.533, blue: 0.145)        // #DA8825 暖琥珀
    static let warmAmberBg = Color(red: 1.000, green: 0.957, blue: 0.878)      // #FFF4E0 奶黄底
    static let inkPrimary = Color(red: 0.176, green: 0.141, blue: 0.122)       // #2D241F 深可可字
    static let inkSecondary = Color(red: 0.478, green: 0.420, blue: 0.384)     // #7A6B62 柔褐灰字
    static let hairline = Color(red: 0.918, green: 0.886, blue: 0.855)         // #EAE2DA 细描边

    static func lightImpact() {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }

    static func mediumImpact() {
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
    }

    static func successFeedback() {
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }
}
