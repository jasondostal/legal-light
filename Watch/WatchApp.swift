import SwiftUI

@main
struct LegalLightWatchApp: App {
    @State private var model = WatchModel()

    var body: some Scene {
        WindowGroup {
            WatchHome().environment(model)
        }
    }
}
