import SwiftUI

@main
struct LegalLightWatchApp: App {
    @State private var model = WatchModel()

    var body: some Scene {
        WindowGroup {
            #if DEBUG
            if CommandLine.arguments.contains("-gallery") { WatchGallery(spot: model.spot) } else { WatchHome().environment(model) }
            #else
            WatchHome().environment(model)
            #endif
        }
    }
}

#if DEBUG
import HoursCore
import WidgetKit

/// Every complication family at once (`-gallery`): the simulator can't put
/// one on a face from the command line. The corner's curved label only draws
/// on a real face.
struct WatchGallery: View {
    let spot: Spot
    var body: some View {
        let now = Clock.now
        let e = HoursEntry(date: now, spot: spot, rule: spot.rule, status: spot.status(at: now), hasSpot: true)
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                HoursWidgetView(e: e, forced: .accessoryRectangular).frame(height: 62)
                    .padding(6).background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 10))
                HStack(spacing: 14) {
                    HoursWidgetView(e: e, forced: .accessoryCircular).frame(width: 52, height: 52)
                        .background(.white.opacity(0.08), in: Circle())
                    HoursWidgetView(e: e, forced: .accessoryCorner).frame(width: 52, height: 52)
                        .background(.white.opacity(0.08), in: Circle())
                }
                HoursWidgetView(e: e, forced: .accessoryInline).font(.system(size: 13))
            }
        }
    }
}
#endif
