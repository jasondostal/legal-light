import AppIntents
import HoursCore
import SwiftUI
import WidgetKit

// MARK: - configuration: which rule set this widget counts

struct HoursConfig: WidgetConfigurationIntent {
    static var title: LocalizedStringResource { "Shooting hours" }
    static var description: IntentDescription { "Counts down to legal shooting light, and to close." }
    @Parameter(title: "Hours for", default: .app) var choice: RulesChoice
}

// MARK: - timeline

struct Provider: AppIntentTimelineProvider {
    func entry(at d: Date, _ config: HoursConfig) -> HoursEntry {
        let saved = SharedStore.load()
        let spot = saved ?? .stevensPoint
        let rule = config.choice.rule(at: spot)
        return HoursEntry(date: d, spot: spot, rule: rule, status: spot.status(at: d, rule: rule), hasSpot: saved != nil)
    }

    func placeholder(in context: Context) -> HoursEntry { entry(at: Date(), HoursConfig()) }

    func snapshot(for config: HoursConfig, in context: Context) async -> HoursEntry { entry(at: Date(), config) }

    #if os(watchOS)
    /// A watch face has no settings sheet: each kind of game is offered as its own complication.
    func recommendations() -> [AppIntentRecommendation<HoursConfig>] {
        let names: [(RulesChoice, String)] = [(.app, "Same as the app"), (.waterfowl, "Waterfowl"), (.geese, "Geese"), (.smallgame, "Deer"),
                                              (.upland, "Small game & upland"), (.pheasant, "Pheasant"), (.springturkey, "Turkey"), (.teal, "Early teal")]
        return names.map { choice, name in
            let c = HoursConfig(); c.choice = choice
            return AppIntentRecommendation(intent: c, description: name)
        }
    }
    #endif

    /// One entry now and one at every opening and closing for the next three
    /// days. The countdown itself is a live Text timer, so between transitions
    /// the widget needs no refreshes at all.
    func timeline(for config: HoursConfig, in context: Context) async -> Timeline<HoursEntry> {
        let now = Date()
        let probe = entry(at: now, config)
        var moments = [now] + probe.spot.transitions(from: now, days: 3, rule: probe.rule)
        // nothing to count (a no-hours rule, a shut or sunless day, off the map): the answer can
        // only change with the date, so look again as the next day starts at the spot
        if moments.count == 1 { moments.append(probe.spot.nextMidnight(after: now).addingTimeInterval(1)) }
        let entries = moments.map { entry(at: $0, config) }
        return Timeline(entries: entries, policy: .after(moments.last!))
    }
}

struct HoursWidget: Widget {
    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: "HoursWidget", intent: HoursConfig.self, provider: Provider()) { e in
            HoursWidgetView(e: e)
                .containerBackground(for: .widget) { Theme.night }
        }
        .configurationDisplayName("Shooting hours")
        .description("Counts down to legal light and to close, for your spot.")
        #if os(watchOS)
        .supportedFamilies([.accessoryCircular, .accessoryRectangular, .accessoryInline, .accessoryCorner])
        #else
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryInline, .accessoryCircular, .accessoryRectangular])
        #endif
    }
}
