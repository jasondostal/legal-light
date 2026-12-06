import ActivityKit
import Foundation
import HoursCore

/// The "hunt" Live Activity: a countdown in the Dynamic Island and on the lock
/// screen. There's no push server, so the app can't update it once it's in
/// the background. Instead the activity carries the day's open and close, and
/// its staleDate is set to the next transition. When that passes, the system
/// marks it stale and redraws, and the views read stale as "the next phase".
/// One activity covers the change that matters (waiting → legal, or legal →
/// closed), and the app re-syncs it whenever it comes to the foreground.
struct HuntAttributes: ActivityAttributes {
    struct ContentState: Codable, Hashable {
        enum Phase: String, Codable, Hashable { case before, open }
        var phase: Phase
        var open: Date
        var close: Date
        /// A lead-in whose job ends at legal light (a scheduled link takes over).
        var handoff = false
    }
    /// The rule's short name: "Waterfowl", "Deer (gun)".
    var label: String
    var spotName: String
    /// "Zone C +8 · southern table", "Bismarck table +3 min · Central time"
    var zoneLine: String
    /// The clock the times show in (Michigan: Eastern).
    var tz: String?

    var zone: TimeZone { tz.flatMap(TimeZone.init(identifier:)) ?? Central.zone }

    init(label: String, spotName: String, zoneLine: String, tz: String?) {
        self.label = label; self.spotName = spotName; self.zoneLine = zoneLine; self.tz = tz
    }

    // 1.0 wrote {rules: "waterfowl", spotName, zoneLine}; an activity running
    // across the update must still decode.
    enum K: String, CodingKey { case label, spotName, zoneLine, tz, rules }
    init(from d: Decoder) throws {
        let c = try d.container(keyedBy: K.self)
        spotName = try c.decode(String.self, forKey: .spotName)
        zoneLine = try c.decode(String.self, forKey: .zoneLine)
        tz = try c.decodeIfPresent(String.self, forKey: .tz)
        if let l = try c.decodeIfPresent(String.self, forKey: .label) { label = l }
        else { label = (try c.decodeIfPresent(String.self, forKey: .rules)).flatMap(RuleSet.init(rawValue:))?.short ?? "Hunt" }
    }
    func encode(to e: Encoder) throws {
        var c = e.container(keyedBy: K.self)
        try c.encode(label, forKey: .label); try c.encode(spotName, forKey: .spotName)
        try c.encode(zoneLine, forKey: .zoneLine); try c.encodeIfPresent(tz, forKey: .tz)
    }
}

/// What the views show, after accounting for staleness.
enum HuntPhase: Hashable {
    case before, open, closed, handedOff

    init(_ state: HuntAttributes.ContentState, stale: Bool) {
        if state.handoff && stale { self = .handedOff; return }
        switch (state.phase, stale) {
        case (.before, false): self = .before
        case (.before, true), (.open, false): self = .open
        case (.open, true): self = .closed
        }
    }

    func target(_ s: HuntAttributes.ContentState) -> Date? {
        switch self { case .before: return s.open; case .open: return s.close; case .closed, .handedOff: return nil }
    }

    /// Start of the current stretch, for progress bars.
    func since(_ s: HuntAttributes.ContentState) -> Date {
        switch self {
        case .before: return s.open.addingTimeInterval(-2 * 3600)
        case .open, .closed, .handedOff: return s.open
        }
    }

    var status: HoursStatus.State {
        switch self { case .before: return .before; case .open, .handedOff: return .open; case .closed: return .after }
    }

    var headline: String {
        switch self {
        case .before: return "Legal light in"
        case .open: return "Legal · closes in"
        case .closed: return "Closed for today"
        case .handedOff: return "Legal light"
        }
    }
}

extension HuntPhase {
    /// A lead-in can't change once legal light passes and it freezes at 0:00,
    /// so it names the time ("Legal light at 6:14 a.m. · 0:00" reads as "it's
    /// here"; "Legal light in · 0:00" reads as broken).
    ///
    /// It also names the day when legal light isn't today (a shut day, or the
    /// evening before) and the clock when it isn't the phone's, because the
    /// phone's own clock is right above it on the lock screen.
    func headline(_ s: HuntAttributes.ContentState, tz: TimeZone = Central.zone, now: Date = Date()) -> String {
        guard self == .before else { return headline }
        let day = Fmt.dayTag(s.open, tz: tz, now: now)
        if !s.handoff && day.isEmpty && ClockZone.foreign(tz, at: s.open) == nil { return headline }
        return "Legal light \(day.isEmpty ? "at" : day) \(Fmt.timeTagged(s.open, tz: tz))"
    }

    /// Under the times, when they need it: "MON · EASTERN TIME".
    func caption(_ s: HuntAttributes.ContentState, tz: TimeZone, now: Date = Date()) -> String? {
        let day = self == .before ? Fmt.dayTag(s.open, tz: tz, now: now) : ""
        let parts = [day.isEmpty ? nil : day, ClockZone.foreign(tz, at: s.open).map { "\($0.name) time" }].compactMap { $0 }
        return parts.isEmpty ? nil : parts.joined(separator: " · ")
    }
}

extension HuntAttributes {
    /// The last line: how the times were made, or, when they're on another
    /// clock than the phone's, that.
    func footnote(_ s: ContentState) -> (text: String, warn: Bool) {
        guard let z = ClockZone.foreign(zone, at: s.open), let gap = ClockZone.deviceGap(zone, at: s.open) else { return (zoneLine, false) }
        return ("\(z.name) time. This phone's clock is \(gap).", true)
    }
}

extension HuntAttributes.ContentState {
    /// Content for a spot at `now`: waiting for the next opening, or legal until close.
    static func at(_ now: Date, spot: Spot) -> (state: Self, stale: Date)? {
        guard let st = spot.status(at: now) else { return nil }
        switch st.state {
        case .before, .after:
            return (Self(phase: .before, open: st.hours.open, close: st.hours.close), st.hours.open)
        case .open:
            return (Self(phase: .open, open: st.hours.open, close: st.hours.close), st.hours.close)
        }
    }
}
