import HoursCore
import SwiftUI
import WidgetKit

// Shared with the app target, so the debug gallery can render every family.

struct HoursEntry: TimelineEntry {
    let date: Date
    let spot: Spot
    /// nil off the map.
    let rule: HuntRule?
    /// nil when there's nothing to count: a no-hours rule, or off the map.
    let status: HoursStatus?
    let hasSpot: Bool

    var label: String { rule?.short ?? "Off the map" }
}

// MARK: - views

extension Theme {
    static func verb(_ s: HoursStatus.State) -> String { s == .open ? "Closes in" : "Opens in" }
    /// "Closed · opens in" on a day the rule is shut.
    static func verb(_ st: HoursStatus) -> String { st.shut != nil ? "Closed · opens in" : verb(st.state) }
}

struct HoursWidgetView: View {
    @Environment(\.widgetFamily) private var envFamily
    let e: HoursEntry
    /// Set by the in-app debug gallery; the widget itself reads the environment.
    var forced: WidgetFamily? = nil
    private var family: WidgetFamily { forced ?? envFamily }

    var body: some View {
        if let st = e.status {
            Counting(e: e, st: st, family: family)
        } else {
            NoCount(e: e, family: family)
        }
    }
}

/// No countdown: coyote/fox/raccoon has no hours, or the spot is outside the states with rules.
private struct NoCount: View {
    let e: HoursEntry
    let family: WidgetFamily
    /// The day at the spot when it has nothing to count; nil off the map.
    private var still: Standstill? { e.rule == nil ? nil : e.spot.standstill(on: e.spot.today(e.date), rule: e.rule) }
    private var words: (head: String, big: String, sub: String, shut: Bool)? { still.map(Describe.standstill) }
    /// On the map with nothing to count (a shut day or a sunless one as well as "any time").
    private var anytime: Bool { still != nil }
    private var shut: Bool { words?.shut ?? false }
    private var head: String { still == nil ? "Off the map" : still!.kind == .anyTime ? "No hours" : words!.head.capitalized }
    private var big: String { words?.big ?? "—" }
    private var short: String { still.map { $0.kind == .anyTime || $0.kind == .sunUp ? "any time" : $0.kind == .closed ? "closed today" : "no sunrise" } ?? "off the map" }
    private var sub: String {
        // no list of states here: it stopped fitting a widget at nine
        guard let s = still, let w = words else { return "Open Legal Light and set a spot in a state it covers" }
        return s.kind == .anyTime ? "Any time, day or night" : w.sub
    }

    var body: some View {
        switch family {
        case .accessoryInline:
            Text(Image(systemName: shut ? "nosign" : anytime ? "moon.stars.fill" : "mappin.slash")) + Text(" \(e.label): \(still?.kind == .anyTime ? "no hours" : short)")
        case .accessoryCircular:
            ZStack {
                AccessoryWidgetBackground()
                VStack(spacing: 1) {
                    Image(systemName: shut ? "nosign" : anytime ? "infinity" : "mappin.slash").font(.system(size: 15, weight: .semibold))
                    Text(shut ? (still?.kind == .closed ? "CLOSED" : "NO SUN") : anytime ? "ANY TIME" : "OFF MAP").font(.pixel(7)).lineLimit(1)
                }
            }
            .widgetAccentable()
        case .accessoryRectangular:
            VStack(alignment: .leading, spacing: 1) {
                Text(e.label.uppercased()).font(.pixel(10)).widgetAccentable().lineLimit(1)
                Text(head).font(.mono(20, .bold)).lineLimit(1)
                Text(still == nil ? "set a spot in the app" : still!.kind == .anyTime ? "day or night" : short).font(.mono(12)).foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        #if os(watchOS)
        case .accessoryCorner:
            Image(systemName: shut ? "nosign" : anytime ? "infinity" : "mappin.slash").font(.system(size: 18, weight: .semibold))
                .widgetLabel { Text(anytime ? "\(e.label): \(short)" : "Set a spot on iPhone") }
        #endif
        default:
            VStack(alignment: .leading, spacing: 6) {
                Text(e.label.uppercased()).font(.pixel(10)).kerning(1).foregroundStyle(Theme.bone).lineLimit(2)
                Text(head.uppercased()).font(.pixel(10)).kerning(1).foregroundStyle(shut ? Theme.rust : anytime ? Theme.mallard : Theme.lantern)
                Text(big).font(.mono(26, .bold)).foregroundStyle(Theme.bone).minimumScaleFactor(0.6).lineLimit(1)
                Spacer(minLength: 0)
                Text(sub).font(.mono(10)).foregroundStyle(Theme.reed).lineLimit(3)
                Text(e.spot.name ?? "Your spot").font(.mono(10)).foregroundStyle(Theme.reed).lineLimit(1)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

private struct Counting: View {
    let e: HoursEntry
    let st: HoursStatus
    let family: WidgetFamily

    private var c: Color { Theme.color(st.state) }
    private var tz: TimeZone { st.hours.tz }
    /// Past the regulation year the rules came from: the phone needs the update.
    private var old: Bool { st.hours.reg == .after }
    /// The clock the times are on, when it isn't the phone's: the lock screen's own clock sits right above these.
    private var foreign: ClockZone? { ClockZone.foreign(tz, at: st.target) }
    private var zoneTag: String { foreign.map { " \($0.rawValue)" } ?? "" }
    /// "6:47 – 4:39", then " ET" on another clock and " tmrw" (or " Mon") when it
    /// isn't today's. A shut day leads with that: "shut today · tmrw 6:47 ET".
    private var window: String {
        let d = st.dayWord(from: e.date, short: true)
        let open = Fmt.time(st.hours.open, tz: tz, bare: true)
        if st.shut != nil { return "shut today · \(d.isEmpty ? "" : "\(d) ")\(open)\(zoneTag)" }
        return "\(open) – \(Fmt.time(st.hours.close, tz: tz, bare: true))\(zoneTag)\(d.isEmpty ? "" : " \(d)")"
    }
    private var timer: some View {
        Text(timerInterval: e.date...max(e.date, st.target), countsDown: true).monospacedDigit()
    }

    var body: some View {
        switch family {
        case .accessoryInline: inline
        case .accessoryCircular: circular
        case .accessoryRectangular: rectangular
        #if os(watchOS)
        case .accessoryCorner: corner
        default: circular
        #else
        case .systemMedium: medium
        default: small
        #endif
        }
    }

    #if os(watchOS)
    // A watch face corner: the next event's clock time, the game and the verb on the curve.
    private var corner: some View {
        Text(Fmt.time(st.target, tz: tz, bare: true)).font(.mono(16, .bold)).minimumScaleFactor(0.6)
            .widgetCurvesContent()
            .widgetLabel { Text(old ? "Old rules: update" : "\(e.label) \(st.isLegal ? "closes" : "opens")") }
    }
    #endif

    private var timerText: Text { Text(timerInterval: e.date...max(e.date, st.target), countsDown: true) }

    // Lock screen, above the clock: one Text, since inline drops everything else.
    private var inline: some View {
        let icon = Text(Image(systemName: old ? "exclamationmark.triangle.fill" : st.isLegal ? "sun.max.fill" : "sunrise.fill"))
        if old { return icon + Text(" Old rules · \(st.isLegal ? "closes" : "opens") in ") + timerText }
        // one line, and the countdown is the point: a long rule name ("Waterfowl /
        // dove / woodcock") goes by its first word so the timer isn't cut off
        let name = e.label.count > 12 ? e.label.components(separatedBy: " / ").first ?? e.label : e.label
        return st.isLegal
            ? icon + Text(" \(name) ") + timerText + Text(" left")
            : icon + Text(" \(name) legal in ") + timerText
    }

    // The next event's clock time: certain to render, no animation needed.
    private var circular: some View {
        ZStack {
            AccessoryWidgetBackground()
            VStack(spacing: 0) {
                Image(systemName: st.isLegal ? "sunset.fill" : "sunrise.fill").font(.system(size: 13, weight: .semibold))
                Text(Fmt.time(st.target, tz: tz, bare: true)).font(.mono(16, .bold))
                    .minimumScaleFactor(0.6).lineLimit(1)
                Text(old ? "OLD RULES" : foreign.map { $0.name.uppercased() } ?? e.label.uppercased()).font(.pixel(7)).lineLimit(1).minimumScaleFactor(0.7)
            }
            .padding(.horizontal, 4)
        }
        .widgetAccentable()
    }

    private var rectangular: some View {
        VStack(alignment: .leading, spacing: 0) {
            // a long rule name ("Waterfowl / dove / woodcock") gives way; the verb never does
            HStack(spacing: 0) {
                Text(e.label.uppercased()).lineLimit(1).minimumScaleFactor(0.8)
                Text(" · \(Theme.verb(st.shut != nil ? .after : st.state).uppercased())").lineLimit(1).fixedSize().layoutPriority(1)
            }
            .font(.pixel(10)).widgetAccentable()
            timer.font(.mono(25, .bold)).kerning(-1).lineLimit(1)
            Text(old ? "Old rules: update the app" : window)
                .font(.mono(12)).foregroundStyle(.secondary).lineLimit(1).minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var small: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(e.label.uppercased()).font(.pixel(10)).kerning(1).foregroundStyle(Theme.bone).lineLimit(1).minimumScaleFactor(0.7)
            Text(Theme.verb(st).uppercased()).font(.pixel(10)).kerning(1).foregroundStyle(c).lineLimit(1).minimumScaleFactor(0.7)
            timer.font(.mono(30, .bold)).kerning(-1.5).foregroundStyle(Theme.countColor(st.state))
                .minimumScaleFactor(0.6).lineLimit(1)
            Spacer(minLength: 0)
            ProgressView(timerInterval: st.since...max(st.since.addingTimeInterval(1), st.target), countsDown: false) {
                EmptyView()
            } currentValueLabel: { EmptyView() }
                .tint(c)
                .background(Theme.line, in: Capsule())
            HStack {
                Text(Fmt.time(st.hours.open, tz: tz, bare: true))
                Spacer()
                Text(Fmt.time(st.hours.close, tz: tz, bare: true))
            }
            .font(.mono(13, .bold)).monospacedDigit().foregroundStyle(Theme.bone)
            if old {
                Text("OLD RULES · UPDATE APP").font(.pixel(8)).kerning(0.5).foregroundStyle(Theme.rust).lineLimit(1).minimumScaleFactor(0.7)
            } else {
                Text(e.hasSpot ? (e.spot.name ?? "Your spot") + (foreign.map { " · \($0.name) time" } ?? "") : "Open to set spot")
                    .font(.mono(10)).foregroundStyle(foreign != nil ? Theme.lantern : Theme.reed).lineLimit(1).minimumScaleFactor(0.8)
            }
        }
    }

    private var medium: some View {
        HStack(alignment: .top, spacing: 16) {
            small
            VStack(alignment: .leading, spacing: 5) {
                Text("THIS WEEK").font(.pixel(10)).kerning(1).foregroundStyle(Theme.lantern)
                let d0 = e.spot.today(e.date)
                ForEach(0..<4, id: \.self) { i in
                    if let h = e.spot.hours(on: d0.adding(days: i), rule: e.rule) {
                        HStack {
                            Text(i == 0 ? "Today" : Fmt.day(h.date).components(separatedBy: " ").first!)
                                .foregroundStyle(i == 0 ? Theme.lantern : Theme.reed)
                            Spacer()
                            Text(h.closed ? "closed" : "\(Fmt.time(h.open, h, bare: true))–\(Fmt.time(h.close, h, bare: true))").foregroundStyle(h.closed ? Theme.rust : Theme.bone)
                        }
                        .font(.mono(12, i == 0 ? .bold : .regular)).monospacedDigit()
                    }
                }
                Spacer(minLength: 0)
            }
        }
    }
}
