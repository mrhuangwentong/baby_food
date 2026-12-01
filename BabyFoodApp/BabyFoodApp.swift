import SwiftUI

@main
struct BabyFoodApp: App {
    @StateObject private var store = AppStore()

    var body: some Scene {
        WindowGroup {
            HomeCardDeckView()
                .environmentObject(store)
                .preferredColorScheme(.light)
        }
    }
}
