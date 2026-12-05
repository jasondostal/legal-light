import Foundation

/// Legal shooting hours, the DNR way (Wis. Admin. Code NR 10.06).
///
/// The legal time for a spot is NOT the sunrise at that spot. It is the
/// reference town's sunrise (Powers, MI for the northern area, Sheboygan for
/// the southern), rounded to the minute as the table prints it, plus the
/// longitude zone's minutes. When we carry the DNR's printed table for the
/// year we read it directly; otherwise we compute the reference town's sun
/// (matches all 2,920 entries of the 2026 tables within a minute).
///
/// Times are Wisconsin clock time including daylight time, as the tables are
/// printed (the code says "Central Standard Time"; the tables follow DST).
public struct Hours: Equatable, Sendable {
    public enum Source: String, Sendable { case dnr, computed }

    public let date: YMD
    public let rules: RuleSet
    public let area: Area
    public let zone: LongitudeZone
    /// Zone A table values, minutes after Wisconsin midnight.
    public let tableAm: Int, tablePm: Int
    public let source: Source
    public let openMin: Int, closeMin: Int
    public let open: Date, close: Date
    /// The true sun at the exact coordinates, for interest.
    public let localSun: Sun.Times

    public static func == (a: Hours, b: Hours) -> Bool {
        a.date == b.date && a.rules == b.rules && a.area == b.area && a.open == b.open && a.close == b.close
    }

    public var isDST: Bool { Central.isDST(at: Central.toDate(date, minutes: 720)) }
    public var length: TimeInterval { close.timeIntervalSince(open) }

    /// Zone A entry computed from the reference town's sun.
    public static func zoneAComputed(_ ymd: YMD, _ area: Area, _ rules: RuleSet) -> (am: Int, pm: Int) {
        let r = area.reference
        let st = Sun.times(ymd, lat: r.lat, lon: r.lon)
        // The reference towns always have a sunrise and sunset.
        return (Central.roundedMinutes(st.sunrise!) + rules.openOffset, Central.roundedMinutes(st.sunset!) + rules.closeOffset)
    }

    /// The DNR's printed value when we carry the year, else computed.
    public static func zoneA(_ ymd: YMD, _ area: Area, _ rules: RuleSet, official: Official = Bundled.official) -> (am: Int, pm: Int, source: Source) {
        if let o = official.entry(ymd, area, rules) { return (o.am, o.pm, .dnr) }
        let c = zoneAComputed(ymd, area, rules)
        return (c.am, c.pm, .computed)
    }

    public init(_ ymd: YMD, lat: Double, lon: Double, area: Area, rules: RuleSet, official: Official = Bundled.official) {
        let zone = LongitudeZone.at(lon: lon)
        let a = Hours.zoneA(ymd, area, rules, official: official)
        date = ymd; self.rules = rules; self.area = area; self.zone = zone
        tableAm = a.am; tablePm = a.pm; source = a.source
        openMin = a.am + zone.minutes; closeMin = a.pm + zone.minutes
        open = Central.toDate(ymd, minutes: openMin)
        close = Central.toDate(ymd, minutes: closeMin)
        localSun = Sun.times(ymd, lat: lat, lon: lon)
    }

    public var localOpen: Date? { localSun.sunrise?.addingTimeInterval(Double(rules.openOffset) * 60) }
    public var localClose: Date? { localSun.sunset?.addingTimeInterval(Double(rules.closeOffset) * 60) }
}

/// Where the countdown is pointing.
public struct HoursStatus: Equatable, Sendable {
    public enum State: String, Sendable { case before, open, after }
    public let state: State
    /// The previous transition (when this state began).
    public let since: Date
    /// The next transition: opening (before/after) or closing (open).
    public let target: Date
    /// The day whose window `target` belongs to.
    public let hours: LegalHours

    public var isLegal: Bool { state == .open }
    /// 0 → 1 through the current state, for progress rings.
    public func progress(at now: Date) -> Double {
        let span = target.timeIntervalSince(since)
        return span > 0 ? min(1, max(0, now.timeIntervalSince(since) / span)) : 1
    }
}

/// The last rule picked, carried into the next state by id, then by kind.
public struct RulePick: Codable, Hashable, Sendable {
    public var id: String
    public var kind: String
    public init(id: String, kind: String) { self.id = id; self.kind = kind }
}

/// A spot and what you're hunting: everything needed to answer "when is it legal?".
/// The state follows the spot; each state remembers its own pick.
public struct Spot: Codable, Equatable, Sendable {
    public var lat: Double
    public var lon: Double
    public var name: String?
    /// The spot came from a GPS fix (refresh it when the app opens).
    public var gps: Bool
    /// When that fix was taken.
    public var fixedAt: Date?
    /// The rule picked in each state: state code → rule id.
    public var ruleBy: [String: String]
    public var last: RulePick
    /// Wisconsin only. nil = from the county lookup.
    public var areaOverride: Area?
    /// The clock to read a county the zone line splits on (Stanley, SD): a
    /// setting, so it stays through moves and rides to the widgets and the
    /// watch with the spot. nil = the state's own (Central).
    public var splitClock: ClockZone?

    public init(lat: Double, lon: Double, name: String? = nil, gps: Bool = false, fixedAt: Date? = nil,
                ruleBy: [String: String] = [:], last: RulePick = RulePick(id: "waterfowl", kind: "waterfowl"), areaOverride: Area? = nil,
                splitClock: ClockZone? = nil) {
        self.lat = lat; self.lon = lon; self.name = name; self.gps = gps; self.fixedAt = fixedAt
        self.ruleBy = ruleBy; self.last = last; self.areaOverride = areaOverride; self.splitClock = splitClock
    }

    /// The same picks at a new place.
    public func moved(lat: Double, lon: Double, name: String?, gps: Bool, fixedAt: Date? = nil) -> Spot {
        Spot(lat: lat, lon: lon, name: name, gps: gps, fixedAt: fixedAt, ruleBy: ruleBy, last: last, areaOverride: nil, splitClock: splitClock)
    }

    enum K: String, CodingKey { case lat, lon, name, gps, fixedAt, ruleBy, last, areaOverride, splitClock, rules }
    public init(from d: Decoder) throws {
        let c = try d.container(keyedBy: K.self)
        lat = try c.decode(Double.self, forKey: .lat)
        lon = try c.decode(Double.self, forKey: .lon)
        name = try c.decodeIfPresent(String.self, forKey: .name)
        gps = try c.decodeIfPresent(Bool.self, forKey: .gps) ?? false
        fixedAt = try c.decodeIfPresent(Date.self, forKey: .fixedAt)
        areaOverride = try c.decodeIfPresent(Area.self, forKey: .areaOverride)
        splitClock = try c.decodeIfPresent(ClockZone.self, forKey: .splitClock)
        if let by = try c.decodeIfPresent([String: String].self, forKey: .ruleBy) {
            ruleBy = by
            last = try c.decodeIfPresent(RulePick.self, forKey: .last) ?? RulePick(id: "waterfowl", kind: "waterfowl")
        } else {
            // 1.0 saved one Wisconsin rule set; its ids are the Wisconsin rule ids
            let old = try c.decodeIfPresent(String.self, forKey: .rules) ?? "waterfowl"
            ruleBy = ["WI": old]
            last = RulePick(id: old, kind: ["smallgame": "deer", "springturkey": "turkey"][old] ?? old)
        }
    }
    public func encode(to e: Encoder) throws {
        var c = e.container(keyedBy: K.self)
        try c.encode(lat, forKey: .lat); try c.encode(lon, forKey: .lon)
        try c.encodeIfPresent(name, forKey: .name); try c.encode(gps, forKey: .gps)
        try c.encodeIfPresent(fixedAt, forKey: .fixedAt)
        try c.encode(ruleBy, forKey: .ruleBy); try c.encode(last, forKey: .last)
        try c.encodeIfPresent(areaOverride, forKey: .areaOverride)
        try c.encodeIfPresent(splitClock, forKey: .splitClock)
    }

    public var whereabouts: Whereabouts { Locator.locate(lat: lat, lon: lon) }
    /// The rules of the state the spot is in; nil outside the five.
    public var stateRules: StateRules? { whereabouts.rules }
    public var area: Area { areaOverride ?? whereabouts.area ?? .south }

    /// What you're hunting here: this state's own pick, else the last pick carried over.
    public var rule: HuntRule? {
        guard let s = stateRules else { return nil }
        if let id = ruleBy[s.code] { return s.rule(id) }
        return s.match(id: last.id, kind: last.kind)
    }

    public mutating func pick(_ r: HuntRule) {
        if let s = stateRules { ruleBy[s.code] = r.id }
        last = RulePick(id: r.id, kind: r.kind)
    }

    /// The rule here closest to a pick (a widget's "Deer" in North Dakota).
    public func rule(matching p: RulePick?) -> HuntRule? {
        guard let p else { return rule }
        return stateRules?.match(id: p.id, kind: p.kind)
    }

    /// Legal hours on a date. nil outside the five states or for a rule with no hours.
    public func hours(on ymd: YMD, rule r: HuntRule? = nil) -> LegalHours? {
        guard let s = stateRules, let rr = r ?? rule else { return nil }
        let w = whereabouts
        return LegalHours.make(s, rr, ymd, lat: lat, lon: lon, area: area, county: w.county, splitClock: splitClock)
    }

    /// Status at `now`: before today's opening, open until today's close, or
    /// after close and counting to tomorrow's opening. nil when there's
    /// nothing to count (no hours for this rule, or outside the map).
    public func status(at now: Date = Date(), rule r: HuntRule? = nil) -> HoursStatus? {
        let today = Central.today(now)
        guard let h = hours(on: today, rule: r) else { return nil }
        if now < h.open {
            guard let y = hours(on: today.adding(days: -1), rule: r) else { return nil }
            return HoursStatus(state: .before, since: y.close, target: h.open, hours: h)
        }
        if now < h.close { return HoursStatus(state: .open, since: h.open, target: h.close, hours: h) }
        guard let t = hours(on: today.adding(days: 1), rule: r) else { return nil }
        return HoursStatus(state: .after, since: h.close, target: t.open, hours: t)
    }

    /// Every open/close instant from `from` for `days` days: the moments a
    /// widget timeline must refresh at.
    public func transitions(from: Date, days: Int, rule r: HuntRule? = nil) -> [Date] {
        let d0 = Central.today(from)
        return (0..<days).flatMap { i -> [Date] in
            guard let h = hours(on: d0.adding(days: i), rule: r) else { return [] }
            return [h.open, h.close]
        }.filter { $0 > from }
    }

    public static let stevensPoint = Spot(lat: 44.5253, lon: -89.5504, name: "Stevens Point")
}
