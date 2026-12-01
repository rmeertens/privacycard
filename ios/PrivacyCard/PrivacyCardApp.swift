import SwiftUI

@main
struct PrivacyCardApp: App {
    var body: some Scene {
        WindowGroup {
            StoreListView()
                .tint(Theme.ink)
        }
    }
}
