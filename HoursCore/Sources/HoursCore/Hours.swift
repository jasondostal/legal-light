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
    /// Today, when the rule is shut today: its `why` says so.
    public var shut: LegalHours? = nil

    public var isLegal: Bool { state == .open }
    /// The day `target` falls on, read from `now`: "" for today, "tomorrow",
    /// or the weekday ("Monday") when a shut day lies between.
    public func dayWord(from now: Date, short: Bool = false) -> String {
        // the day on the clock the hours are read on (west of Central the evening is already tomorrow there)
        var cal = Calendar(identifier: .gregorian); cal.timeZone = hours.tz
        let c = cal.dateComponents([.year, .month, .day], from: now)
        let today = YMD(c.year ?? 2026, c.month ?? 1, c.day ?? 1)
        if hours.date == today { return "" }
        if hours.date == today.adding(days: 1) { return short ? "tmrw" : "tomorrow" }
        let names = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]
        let name = names[hours.date.weekday]
        return short ? String(name.prefix(3)) : name
    }
    /// 0 → 1 through the current state, for progress rings.
    public func progress(at now: Date) -> Double {
        let span = target.timeIntervalSince(since)
        return span > 0 ? min(1, max(0, now.timeIntervalSince(since) / span)) : 1
    }
}

extension HoursStatus {
    /// The status at `now`, given the calendar day at the spot and the hours of any day.
    /// A day shut through the middle counts as two windows (`LegalHours.segments`).
    public static func at(_ now: Date, today: YMD, hours: (YMD) -> LegalHours?) -> HoursStatus? {
        // the first day after / last day before that the rule isn't shut, within a month
        func open(from d: YMD, step: Int) -> LegalHours? {
            for i in 1...31 { if let h = hours(d.adding(days: i * step)), !h.closed { return h } }
            return nil
        }
        func next(_ d: YMD) -> LegalHours? { open(from: d, step: 1) }
        func last(_ d: YMD) -> LegalHours? { open(from: d, step: -1) }
        guard let h = hours(today) else { return nil }
        // a shut day has no window: count from the last close to the next day that opens
        if h.closed {
            guard let y = last(today), let t = next(today) else { return nil }
            return HoursStatus(state: .after, since: y.close, target: t.open, hours: t.segments[0], shut: h)
        }
        let segs = h.segments
        for (i, s) in segs.enumerated() {
            if now < s.open {
                // with no earlier day to count from (the one day a no-hours rule has a window), half a day back
                let since = i > 0 ? segs[i - 1].close : last(today)?.close ?? s.open.addingTimeInterval(-12 * 3600)
                return HoursStatus(state: .before, since: since, target: s.open, hours: s)
            }
            if now < s.close { return HoursStatus(state: .open, since: s.open, target: s.close, hours: s) }
        }
        guard let t = next(today) else { return nil }
        return HoursStatus(state: .after, since: h.close, target: t.open, hours: t.segments[0])
    }
}

/// A day with nothing to count down to.
public struct Standstill: Equatable, Sendable {
    public enum Kind: Sendable {
        /// No shooting hours for this game: any time.
        case anyTime
        /// A no-hours rule, or a day the sun stays up, shut today all the same.
        case closed
        /// The sun stays below the horizon: no legal shooting time.
        case noSunrise
        /// The sun stays up all day: the rule sets no opening or closing time.
        case sunUp
    }
    public let kind: Kind
    /// Why, in the rulebook's words. May hold <b>.
    public let why: String?
}

/// The last rule picked, carried into the next state by id, then by the kind it
/// carries (`carriesAs`, the picked rule's `as`, else `kind`).
public struct RulePick: Codable, Hashable, Sendable {
    public var id: String
    public var kind: String
    /// The picked rule's `as` (Texas's goose rule: "geese"); nil for most, and for picks saved before it.
    public var carriesAs: String?
    public init(id: String, kind: String, carriesAs: String? = nil) { self.id = id; self.kind = kind; self.carriesAs = carriesAs }
    enum CodingKeys: String, CodingKey { case id, kind, carriesAs = "as" }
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
    /// The clock to read a county the zone line splits on (Stanley, SD;
    /// Cherry, NE), by state: a setting, so it stays through moves and rides
    /// to the widgets and the watch with the spot. No entry = the state's own.
    public var splitClocks: [String: ClockZone]
    /// That setting for the state the spot is in.
    public var splitClock: ClockZone? {
        get { stateRules.flatMap { splitClocks[$0.code] } }
        set { if let code = stateRules?.code { splitClocks[code] = newValue } }
    }
    /// The hunter's answers to the questions rules ask (public or private
    /// land): state code → question id → answer. They ride with the spot to
    /// the widgets and the watch. No answer = the stricter option, assumed.
    public var choices: [String: [String: String]]

    public init(lat: Double, lon: Double, name: String? = nil, gps: Bool = false, fixedAt: Date? = nil,
                ruleBy: [String: String] = [:], last: RulePick = RulePick(id: "waterfowl", kind: "waterfowl"), areaOverride: Area? = nil,
                splitClocks: [String: ClockZone] = [:], choices: [String: [String: String]] = [:]) {
        self.lat = lat; self.lon = lon; self.name = name; self.gps = gps; self.fixedAt = fixedAt
        self.ruleBy = ruleBy; self.last = last; self.areaOverride = areaOverride; self.splitClocks = splitClocks
        self.choices = choices
    }

    /// The same picks at a new place.
    public func moved(lat: Double, lon: Double, name: String?, gps: Bool, fixedAt: Date? = nil) -> Spot {
        Spot(lat: lat, lon: lon, name: name, gps: gps, fixedAt: fixedAt, ruleBy: ruleBy, last: last, areaOverride: nil, splitClocks: splitClocks, choices: choices)
    }

    enum K: String, CodingKey { case lat, lon, name, gps, fixedAt, ruleBy, last, areaOverride, splitClock, splitClocks, rules, choices }
    public init(from d: Decoder) throws {
        let c = try d.container(keyedBy: K.self)
        lat = try c.decode(Double.self, forKey: .lat)
        lon = try c.decode(Double.self, forKey: .lon)
        name = try c.decodeIfPresent(String.self, forKey: .name)
        gps = try c.decodeIfPresent(Bool.self, forKey: .gps) ?? false
        fixedAt = try c.decodeIfPresent(Date.self, forKey: .fixedAt)
        areaOverride = try c.decodeIfPresent(Area.self, forKey: .areaOverride)
        if let by = try c.decodeIfPresent([String: ClockZone].self, forKey: .splitClocks) { splitClocks = by }
        // 1.2's test builds kept one clock, and South Dakota was the only state with a split county then
        else if let one = try c.decodeIfPresent(ClockZone.self, forKey: .splitClock) { splitClocks = ["SD": one] }
        else { splitClocks = [:] }
        choices = try c.decodeIfPresent([String: [String: String]].self, forKey: .choices) ?? [:]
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
        if !splitClocks.isEmpty { try c.encode(splitClocks, forKey: .splitClocks) }
        if !choices.isEmpty { try c.encode(choices, forKey: .choices) }
    }

    public var whereabouts: Whereabouts { Locator.locate(lat: lat, lon: lon) }
    /// The rules of the state the spot is in; nil outside the five.
    public var stateRules: StateRules? { whereabouts.rules }
    public var area: Area { areaOverride ?? whereabouts.area ?? .south }

    /// What you're hunting here: this state's own pick, else the last pick carried over.
    public var rule: HuntRule? {
        guard let s = stateRules else { return nil }
        if let id = ruleBy[s.code] { return s.rule(id) }
        return s.match(id: last.id, kind: last.kind, carry: last.carriesAs)
    }

    public mutating func pick(_ r: HuntRule) {
        if let s = stateRules { ruleBy[s.code] = r.id }
        last = RulePick(id: r.id, kind: r.kind, carriesAs: r.carriesAs)
    }

    /// The rule here closest to a pick (a widget's "Deer" in North Dakota).
    public func rule(matching p: RulePick?) -> HuntRule? {
        guard let p else { return rule }
        return stateRules?.match(id: p.id, kind: p.kind, carry: p.carriesAs)
    }

    /// The clock this spot's hours are shown on (respecting polygon `tzZones`, `tzBoxes`, county, and split clock).
    public var displayTimeZone: TimeZone {
        guard let s = stateRules else { return Central.zone }
        let zs = s.hasTzZones ? Locator.zones(s.code, lat: lat, lon: lon) : nil
        return s.displayZone(county: whereabouts.county, split: splitClock, lat: lat, lon: lon, zones: zs)
    }

    /// The calendar day at the spot: the date on the clock its hours are read on. West of
    /// Central the evening is already tomorrow on the Central clock (Alaska's summer sunsets,
    /// Hawaii's), so "today" is always asked of the spot.
    public func today(_ now: Date = Date()) -> YMD {
        guard stateRules != nil else { return Central.today(now) }
        var cal = Calendar(identifier: .gregorian)
        cal.timeZone = displayTimeZone
        let c = cal.dateComponents([.year, .month, .day], from: now)
        return YMD(c.year ?? 2026, c.month ?? 1, c.day ?? 1)
    }

    /// The start of the next calendar day at the spot.
    public func nextMidnight(after now: Date = Date()) -> Date {
        var cal = Calendar(identifier: .gregorian)
        cal.timeZone = displayTimeZone
        return cal.date(byAdding: .day, value: 1, to: cal.startOfDay(for: now)) ?? now.addingTimeInterval(86400)
    }

    /// Is the rule's season open at the spot that day? nil where no season is claimed.
    public func inSeason(on ymd: YMD, rule r: HuntRule? = nil) -> Bool? {
        guard let s = stateRules, let rr = r ?? rule else { return nil }
        return rr.inSeason(ymd, county: whereabouts.county, zones: zones(s, rr))
    }

    /// The season claim at the spot that day: the statewide answer, unless land here decides it
    /// (land that sets its own dates claims none; a unit open that day in its own dates claims
    /// in season). nil outside the states the app knows.
    public func seasonClaim(on ymd: YMD, rule r: HuntRule? = nil) -> Locator.SeasonClaim? {
        guard let s = stateRules, let rr = r ?? rule else { return nil }
        return Locator.seasonClaim(s.code, rule: rr.id, ymd, lat: lat, lon: lon, county: whereabouts.county,
                                   zones: Locator.zones(s.code, lat: lat, lon: lon), choices: choices[s.code])
    }

    /// The official zones at the spot, looked up whenever the rule, its table, or the state's clock zones turn on one.
    private func zones(_ s: StateRules, _ r: HuntRule) -> [Locator.ZoneHit]? {
        s.usesZones(for: r) ? Locator.zones(s.code, lat: lat, lon: lon) : nil
    }

    /// The whole answer for a date: a window, no hours for this game (shut or not), or no sun
    /// to measure from. nil outside the states the app knows.
    public func day(on ymd: YMD, rule r: HuntRule? = nil) -> LegalHours.Day? {
        guard let s = stateRules, let rr = r ?? rule else { return nil }
        let w = whereabouts
        return LegalHours.day(s, rr, ymd, lat: lat, lon: lon, area: area, county: w.county, splitClock: splitClock, choices: choices[s.code], zones: zones(s, rr))
    }

    /// Legal hours on a date. nil outside the states the app knows, for a rule with no hours,
    /// and on a day the sun gives nothing to measure from.
    public func hours(on ymd: YMD, rule r: HuntRule? = nil) -> LegalHours? { day(on: ymd, rule: r)?.hours }

    /// A day with nothing to count down to, and what to say about it. nil when the day has a
    /// window (a shut one too: `status` handles those).
    public func standstill(on ymd: YMD, rule r: HuntRule? = nil) -> Standstill? {
        guard let d = day(on: ymd, rule: r) else { return nil }
        switch d {
        // a shut day with no open day within the countdown's month either way (Colorado's light geese west of
        // I-25 from Feb. 15, Massachusetts' unanswered zone in a long gap): nothing to count, so say it's closed
        // rather than fall through to "outside the map" (simulator pass 2026-12-09)
        case .hours(let h):
            guard h.closed else { return nil }
            // the countdown needs an open day within a month on BOTH sides (HoursStatus.at); missing either, it has nothing
            let open = { (d: Int) in (hours(on: ymd.adding(days: d), rule: r).map { !$0.closed }) ?? false }
            let ahead = (1...31).contains { open($0) }, behind = (1...31).contains { open(-$0) }
            return ahead && behind ? nil : Standstill(kind: .closed, why: h.why)
        case .none(let closed, let why, _, _): return Standstill(kind: closed ? .closed : .anyTime, why: why)
        case .noSun(let polar, let closed, let why, _, _): return Standstill(kind: polar == .night ? .noSunrise : closed ? .closed : .sunUp, why: why)
        }
    }

    /// What the rule here asks the hunter, and the answer in force.
    public func question(rule r: HuntRule? = nil) -> (id: String, choice: StateRules.Choice, answer: StateRules.Answer)? {
        guard let s = stateRules, let rr = r ?? rule, let (id, c) = s.choice(for: rr), let a = s.answer(for: rr, given: choices[s.code]) else { return nil }
        return (id, c, a)
    }
    /// Do the answers to the rule's question give different times that day?
    /// (Kentucky's dove question only matters Sept. 1 to Oct. 26.)
    public func answerMatters(on ymd: YMD, rule r: HuntRule? = nil) -> Bool {
        guard let s = stateRules, let rr = r ?? rule, let (id, c) = s.choice(for: rr) else { return false }
        let w = whereabouts
        let all = c.options.map { o in
            LegalHours.make(s, rr, ymd, lat: lat, lon: lon, area: areaOverride ?? w.area ?? .south, county: w.county, splitClock: splitClock, choices: [id: o.id], zones: zones(s, rr))
        }
        return all.contains { $0?.openMin != all[0]?.openMin || $0?.closeMin != all[0]?.closeMin || $0?.closed != all[0]?.closed || $0?.gap != all[0]?.gap }
    }
    public mutating func answer(_ id: String, _ value: String) {
        guard let s = stateRules else { return }
        choices[s.code, default: [:]][id] = value
    }

    /// Status at `now`: before today's opening, open until today's close, or
    /// after close and counting to the next opening. nil when there's
    /// nothing to count (no hours for this rule, no sun, or outside the map).
    public func status(at now: Date = Date(), rule r: HuntRule? = nil) -> HoursStatus? {
        HoursStatus.at(now, today: today(now)) { hours(on: $0, rule: r) }
    }

    /// Every open/close instant from `from` for `days` days: the moments a
    /// widget timeline must refresh at.
    public func transitions(from: Date, days: Int, rule r: HuntRule? = nil) -> [Date] {
        let d0 = today(from)
        return (0..<days).flatMap { i -> [Date] in
            guard let h = hours(on: d0.adding(days: i), rule: r), !h.closed else { return [] }
            return h.segments.flatMap { [$0.open, $0.close] }
        }.filter { $0 > from }
    }

    public static let stevensPoint = Spot(lat: 44.5253, lon: -89.5504, name: "Stevens Point")
}
