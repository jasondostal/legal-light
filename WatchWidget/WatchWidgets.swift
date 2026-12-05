import SwiftUI
import WidgetKit

/// The watch-face complications: the same widget the phone's lock screen uses.
@main
struct WatchWidgets: WidgetBundle {
    var body: some Widget {
        HoursWidget()
    }
}
