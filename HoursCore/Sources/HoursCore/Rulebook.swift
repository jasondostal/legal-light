import Foundation

/// One rulebook per state: Wisconsin, Minnesota, North Dakota, Illinois,
/// Michigan, Iowa, South Dakota, Indiana, Ohio, Missouri, Nebraska, Kentucky,
/// Pennsylvania. A port of ducktyping's public/shooting-hours-states.js. The data
/// (rules, printed tables, zone lists, notes, and every dated rule) is
/// generated from it into Data/states.json by tools/gen-data.mjs, and
/// Tests/StatesTests pins all of it against the JS's own answers.
///
/// Every date in the data carries its year (20261017), and each state names
/// the regulation year its rules were read from (`Regs`). Outside that year
/// the general rule still computes (the sun doesn't expire) but no dated rule
/// applies and no season is called open or closed: see `Regs.Standing`.
///
/// How each state turns the sun into legal hours (2026-27 regulations):
///   WI  reference-town tables plus longitude zones (`Hours`, exact to the
///       DNR's published 2026 tables).
///   MN  sunrise and sunset at the hunter's own spot.
///   ND  Bismarck's printed sunrise and sunset plus 1 minute per 12.5 miles
///       west of Bismarck (minus east), Central time statewide.
///   IL  sunrise and sunset at the hunter's spot.
///   MI  the DNR's printed Zone A tables plus 6 minutes per zone (A-D), zones
///       by county, shown in Eastern time.
///   IA, SD, IN, OH, MO, NE, KY  sunrise and sunset at the hunter's spot, on
///       the county's own clock (Indiana, South Dakota, Nebraska and Kentucky
///       keep two).
///   PA  the hours table in the regulations (58 Pa. Code ch. 141, App. G):
///       weekly Philadelphia times plus 4 minutes for each whole meridian
///       west of the 75th, Eastern time; its year runs July 1 to June 30.
///
/// A dated override can shut a day (`closed`: Pennsylvania's Sundays for
/// migratory birds), and a rule can ask the hunter one thing the app cannot
/// know (`choice`: public or private land). The answer assumed until the
/// hunter gives one is the first option, which is always the stricter.
/// Each state's research, with page cites, is in docs/research.

// MARK: - the data, as generated

/// The clock a place keeps. The engine counts minutes on the Central clock;
/// a state shows its hours on its own (`StateRules.clockZone`), and a fixed
/// clock time in a rule is on the hunter's clock unless the bound names one.
public enum ClockZone: String, Codable, Sendable, CaseIterable {
    case CT, ET, MT
    /// Minutes this clock runs ahead of Central.
    var shift: Int { self == .ET ? 60 : self == .MT ? -60 : 0 }
    public var timeZone: TimeZone {
        self == .ET ? TimeZone(identifier: "America/Detroit")! : self == .MT ? TimeZone(identifier: "America/Denver")! : Central.zone
    }
    /// "Central", "Eastern", "Mountain".
    public var name: String { self == .ET ? "Eastern" : self == .MT ? "Mountain" : "Central" }
    /// The clock on this device, for the note that says when it isn't the one shown. A variable so tests can stand in another.
    nonisolated(unsafe) public static var device: () -> TimeZone = { TimeZone.current }

    /// The clock `tz` keeps at `d`, when that is NOT the clock on this device:
    /// the tag a time needs wherever the phone's own clock sits beside it (the
    /// lock screen). nil when they agree, which is the usual case.
    /// (Jason, 2026-12-06: a Pennsylvania countdown read "6:47" under a 6:46
    /// Central lock-screen clock, 23 hours out.)
    public static func foreign(_ tz: TimeZone, at d: Date) -> ClockZone? {
        let off = tz.secondsFromGMT(for: d)
        if off == device().secondsFromGMT(for: d) { return nil }
        return allCases.first { $0.timeZone.secondsFromGMT(for: d) == off }
    }

    /// "an hour behind", "2 hours ahead": this device's clock against `tz` at `d`. nil when they agree.
    public static func deviceGap(_ tz: TimeZone, at d: Date) -> String? {
        let ahead = (device().secondsFromGMT(for: d) - tz.secondsFromGMT(for: d)) / 60
        if ahead == 0 { return nil }
        let m = abs(ahead)
        let span = m % 60 == 0 ? (m == 60 ? "an hour" : "\(m / 60) hours") : "\(m) minutes"
        return "\(span) \(ahead > 0 ? "ahead" : "behind")"
    }
}

/// A bound of the legal window: `sun` ("rise"/"set") plus `off` minutes, or a
/// fixed `clock` time (minutes after midnight) on the hunter's own clock, or
/// on `tz` when the rule pins one (South Dakota's 10 a.m. Central pheasant start).
public struct Bound: Decodable, Hashable, Sendable {
    public let sun: String?
    public let off: Int?
    public let clock: Int?
    public let tz: ClockZone?
    init(clock: Int) { sun = nil; off = nil; self.clock = clock; tz = nil }
    /// Minutes after Central midnight.
    func minutes(rise: Int, set: Int, zone: ClockZone = .CT) -> Int {
        if let clock { return clock - (tz ?? zone).shift }
        return (sun == "rise" ? rise : set) + (off ?? 0)
    }
}

/// A calendar day as one number: 20261017.
func dayKey(_ ymd: YMD) -> Int { ymd.y * 10000 + ymd.m * 100 + ymd.d }

/// The regulation year a state's rules were read from.
public struct Regs: Decodable, Hashable, Sendable {
    /// Where a date stands against it. Only `.current` dates get dated rules.
    public enum Standing: String, Sendable { case before, current = "in", after }
    /// "2026-27".
    public let label: String
    /// First and last day, as 20260801.
    public let from: Int, through: Int

    public func standing(_ ymd: YMD) -> Standing {
        let k = dayKey(ymd)
        return k < from ? .before : k > through ? .after : .current
    }
    func holds(_ k: Int) -> Bool { k >= from && k <= through }
    static func ymd(_ k: Int) -> YMD { YMD(k / 10000, k / 100 % 100, k % 100) }
    public var firstDay: YMD { Self.ymd(from) }
    public var lastDay: YMD { Self.ymd(through) }
}

/// A dated override of a rule's usual hours: one day (`on`) or a span (`from`
/// and `to`, either end open), on some weekdays (0 = Sunday) or all of them,
/// in some counties (`counties`) or outside them (`exceptCounties`) or everywhere,
/// for one answer to the rule's question (`when`) or any. `closed` shuts the day.
struct Adjust: Decodable, Hashable, Sendable {
    let on: Int?, from: Int?, to: Int?
    let days: [Int]?
    let counties: [String]?, exceptCounties: [String]?
    let open: Bound?, close: Bound?
    let why: String?
    let closed: Bool?
    let when: String?

    /// No dates on it and tied to an answer: the standing rule for that
    /// answer (Missouri's public-land turkey close), not a dated one.
    var standing: Bool { when != nil && on == nil && from == nil && to == nil && days == nil }

    func holds(_ k: Int, weekday: Int, county: String?, answer: String?) -> Bool {
        if let when, when != answer { return false }
        return holds(k, weekday: weekday, county: county)
    }

    func holds(_ k: Int, weekday: Int, county: String?) -> Bool {
        if let on { if k != on { return false } }
        else if (from.map { k < $0 } ?? false) || (to.map { k > $0 } ?? false) { return false }
        if let days, !days.contains(weekday) { return false }
        if let counties, !(county.map(counties.contains) ?? false) { return false }
        if let exceptCounties, county.map(exceptCounties.contains) ?? false { return false }
        return true
    }
}

/// One rule set in one state ("Waterfowl", "Deer (gun)", "Coyote / fox / raccoon").
public struct HuntRule: Decodable, Hashable, Sendable, Identifiable {
    public let id: String
    /// waterfowl, teal, geese, crane, deer, pheasant, upland, small, turkey, none.
    public let kind: String
    public let short: String
    /// "30 minutes before sunrise to sunset" (Wisconsin's comes from `RuleSet`).
    let ruleText: String?
    /// What it covers and its exceptions. May hold <b>…</b>.
    public let note: String?
    /// Wisconsin: which DNR table method.
    let wi: String?
    let open: Bound?, close: Bound?
    /// Season windows as [first day, last day], each 20261017.
    let season: [[Int]]?
    /// Dated overrides, first match wins.
    let adjust: [Adjust]
    /// The state's regulation year (set when the rulebook loads).
    var regs: Regs?
    let isNone: Bool
    /// A warning that depends on the land (state sites), not the date. May hold <b>.
    public let site: String?
    let table: String?, tableOff: [Int]?, deerTable: Bool
    /// The state's site layer covers this rule's land warning (Illinois
    /// waterfowl): on a known site, its own line replaces `site`.
    public let siteKnown: Bool
    /// The question this rule asks the hunter (an id in the state's `choices`).
    public let choice: String?

    enum K: String, CodingKey { case id, kind, short, rule, note, wi, open, close, season, adjust, none, site, table, tableOff, deerTable, siteKnown, choice }
    public init(from d: Decoder) throws {
        let c = try d.container(keyedBy: K.self)
        id = try c.decode(String.self, forKey: .id)
        kind = try c.decode(String.self, forKey: .kind)
        short = try c.decode(String.self, forKey: .short)
        ruleText = try c.decodeIfPresent(String.self, forKey: .rule)
        note = try c.decodeIfPresent(String.self, forKey: .note)
        wi = try c.decodeIfPresent(String.self, forKey: .wi)
        open = try c.decodeIfPresent(Bound.self, forKey: .open)
        close = try c.decodeIfPresent(Bound.self, forKey: .close)
        if let one = try? c.decode([Int].self, forKey: .season) { season = [one] }
        else { season = try c.decodeIfPresent([[Int]].self, forKey: .season) }
        isNone = try c.decodeIfPresent(Bool.self, forKey: .none) ?? false
        site = try c.decodeIfPresent(String.self, forKey: .site)
        table = try c.decodeIfPresent(String.self, forKey: .table)
        tableOff = try c.decodeIfPresent([Int].self, forKey: .tableOff)
        deerTable = try c.decodeIfPresent(Bool.self, forKey: .deerTable) ?? false
        adjust = try c.decodeIfPresent([Adjust].self, forKey: .adjust) ?? []
        siteKnown = try c.decodeIfPresent(Bool.self, forKey: .siteKnown) ?? false
        choice = try c.decodeIfPresent(String.self, forKey: .choice)
    }

    /// No shooting hours at all (coyote, fox, raccoon).
    public var none: Bool { isNone }
    var wiRules: RuleSet? { wi.flatMap(RuleSet.init(rawValue:)) }
    /// The rule in words: "30 minutes before sunrise to sunset".
    public var rule: String {
        if let ruleText { return ruleText }
        return wiRules.map { $0.rule.prefix(1).lowercased() + $0.rule.dropFirst() } ?? ""
    }
    public var hasSeason: Bool { season != nil }
}

public struct StateRules: Decodable, Sendable {
    public enum Method: String, Decodable, Sendable { case wi, local, bismarck, mitable, meridian }
    /// A question a rule asks the hunter, and its answers. The first is the
    /// one assumed until the hunter picks, and it is always the stricter.
    public struct Choice: Decodable, Hashable, Sendable {
        public struct Option: Decodable, Hashable, Sendable, Identifiable { public let id: String; public let label: String }
        public let label: String
        public let options: [Option]
    }
    /// Pennsylvania's meridian steps: `step` minutes for each whole degree west of `from`, to `max`.
    struct Band: Decodable, Sendable { let from: Double, step: Int, max: Int }
    /// Pennsylvania's weekly table as the sun it stands for, in engine
    /// (Central clock) minutes: (Begin + 30, End - 30). Rows run Sunday to
    /// Saturday; the first and last are part weeks.
    struct WeekTable: Sendable {
        let startDay: Int, sundayDay: Int, endDay: Int
        let begin: [Int], end: [Int]
        let shift: Int
        func row(_ ymd: YMD) -> (Int, Int)? {
            let t = Central.utcDays(ymd.y, ymd.m, ymd.d)
            guard t >= startDay, t <= endDay else { return nil }
            let i = t < sundayDay ? 0 : 1 + (t - sundayDay) / 7
            guard i < begin.count, i < end.count else { return nil }
            return (begin[i] + 30 - shift, end[i] - 30 - shift)
        }
    }
    public struct Ref: Decodable, Sendable { public let name: String; public let lat: Double, lon: Double }
    public struct SiteRule: Decodable, Sendable {
        let rules: [String]
        /// The dates it holds on, each [first day, last day]; nil = all year.
        let windows: [[Int]]?
        let weekdays: Bool?
        let except: [Int]?
        /// Wisconsin's rules carry the close and text; Illinois sites carry their own.
        let close: Bound?
        let text: String?
        /// The sites name a seasonal time, not today's (Illinois).
        let own: Bool?
    }
    /// One printed table: a start date and one value per day (minutes after midnight).
    struct DayTable: Sendable {
        let startDay: Int
        let a: [Int], b: [Int]
        func row(_ ymd: YMD) -> (Int, Int)? {
            let i = Central.utcDays(ymd.y, ymd.m, ymd.d) - startDay
            return i >= 0 && i < a.count && i < b.count ? (a[i], b[i]) : nil
        }
    }

    public internal(set) var code = ""
    public let name: String
    public let method: Method
    /// The regulation year these rules were read from.
    public let regs: Regs
    /// The town the state picker jumps to.
    public let home: String
    public let fidelityText: String
    /// A note that applies to every rule in the state (time zones). May hold <b>.
    public let stateNote: String?
    public let rules: [HuntRule]
    /// [title, url] pairs.
    public let sources: [[String]]
    let ref: Ref?
    let ndTable: DayTable?, ndDeerFix: [Int: (Int, Int)]
    let weekTable: WeekTable?
    let band: Band?
    /// The questions this state's rules ask, by id.
    public let choices: [String: Choice]
    let miTables: [String: DayTable]
    let zoneMin: [String: Int]
    let zoneOf: [String: String]       // county → zone (Michigan)
    /// The state's own clock, and the counties that keep another.
    let tz: ClockZone
    let tzCounties: [ClockZone: Set<String>]
    /// Counties the zone line splits (Stanley, SD): no one clock, so the
    /// hours read on the state's own unless the hunter sets the other.
    let tzSplit: Set<String>
    /// Why, in a sentence (may hold <b>).
    public let tzSplitNote: String?
    let siteRules: [String: SiteRule]

    enum K: String, CodingKey { case name, method, regs, home, fidelityText, stateNote, rules, sources, ref, table, tables, zoneMin, zoneCounties, tz, tzCounties, tzSplit, tzSplitNote, siteRules, band, choices }
    struct RawTable: Decodable {
        let start: Double; let rise: String?, set: String?, am: String?, pm: String?; let deerFix: [String: [Int]]?
        // Pennsylvania's weekly table
        let sunday: Double?, end: Double?, begin: String?, end_: String?, tz: ClockZone?
    }

    public init(from d: Decoder) throws {
        let c = try d.container(keyedBy: K.self)
        name = try c.decode(String.self, forKey: .name)
        method = try c.decode(Method.self, forKey: .method)
        home = try c.decode(String.self, forKey: .home)
        fidelityText = try c.decode(String.self, forKey: .fidelityText)
        stateNote = try c.decodeIfPresent(String.self, forKey: .stateNote)
        let regs = try c.decode(Regs.self, forKey: .regs)
        self.regs = regs
        rules = try c.decode([HuntRule].self, forKey: .rules).map { var r = $0; r.regs = regs; return r }
        sources = try c.decodeIfPresent([[String]].self, forKey: .sources) ?? []
        ref = try c.decodeIfPresent(Ref.self, forKey: .ref)
        let ints = { (s: String?) in (s ?? "").split(separator: " ").compactMap { Int($0) } }
        let day = { (ms: Double) in Int((ms / Central.dayMs).rounded()) }
        if let t = try c.decodeIfPresent(RawTable.self, forKey: .table) {
            if let sunday = t.sunday, let end = t.end {
                weekTable = WeekTable(startDay: day(t.start), sundayDay: day(sunday), endDay: day(end), begin: ints(t.begin), end: ints(t.end_), shift: (t.tz ?? .CT).shift)
                ndTable = nil; ndDeerFix = [:]
            } else {
                weekTable = nil
                ndTable = DayTable(startDay: day(t.start), a: ints(t.rise), b: ints(t.set))
                var fix: [Int: (Int, Int)] = [:]
                for (k, v) in t.deerFix ?? [:] where v.count == 2 { if let n = Int(k) { fix[n] = (v[0], v[1]) } }
                ndDeerFix = fix
            }
        } else { ndTable = nil; ndDeerFix = [:]; weekTable = nil }
        band = try c.decodeIfPresent(Band.self, forKey: .band)
        choices = try c.decodeIfPresent([String: Choice].self, forKey: .choices) ?? [:]
        var mt: [String: DayTable] = [:]
        for (k, t) in try c.decodeIfPresent([String: RawTable].self, forKey: .tables) ?? [:] {
            mt[k] = DayTable(startDay: day(t.start), a: ints(t.am), b: ints(t.pm))
        }
        miTables = mt
        zoneMin = try c.decodeIfPresent([String: Int].self, forKey: .zoneMin) ?? [:]
        var zo: [String: String] = [:]
        for (z, list) in try c.decodeIfPresent([String: String].self, forKey: .zoneCounties) ?? [:] {
            for county in list.split(separator: "|") { zo[String(county)] = z }
        }
        zoneOf = zo
        tz = try c.decodeIfPresent(ClockZone.self, forKey: .tz) ?? .CT
        var tzc: [ClockZone: Set<String>] = [:]
        for (z, list) in try c.decodeIfPresent([String: [String]].self, forKey: .tzCounties) ?? [:] {
            guard let zone = ClockZone(rawValue: z) else { throw DecodingError.dataCorruptedError(forKey: .tzCounties, in: c, debugDescription: "unknown clock zone \(z)") }
            tzc[zone] = Set(list)
        }
        tzCounties = tzc
        tzSplit = Set(try c.decodeIfPresent([String].self, forKey: .tzSplit) ?? [])
        tzSplitNote = try c.decodeIfPresent(String.self, forKey: .tzSplitNote)
        siteRules = try c.decodeIfPresent([String: SiteRule].self, forKey: .siteRules) ?? [:]
    }

    /// The rule with this id, or the state's first.
    public func rule(_ id: String?) -> HuntRule {
        rules.first { $0.id == id } ?? rules[0]
    }

    /// The rule here closest to one picked in another state: same id, then
    /// same kind, then geese/teal/crane fall back to waterfowl.
    public func match(id: String, kind: String) -> HuntRule {
        if let r = rules.first(where: { $0.id == id }) { return r }
        if let r = rules.first(where: { $0.kind == kind }) { return r }
        if ["geese", "teal", "crane"].contains(kind), let r = rules.first(where: { $0.kind == "waterfowl" }) { return r }
        return rules[0]
    }

    /// What a rule asks the hunter, if anything.
    public func choice(for rule: HuntRule) -> (id: String, choice: Choice)? {
        guard let id = rule.choice, let c = choices[id], !c.options.isEmpty else { return nil }
        return (id, c)
    }
    /// The answer in force for a rule: the hunter's, or the first option until they give one.
    public func answer(for rule: HuntRule, given: [String: String]?) -> Answer? {
        guard let (id, c) = choice(for: rule) else { return nil }
        if let v = given?[id], c.options.contains(where: { $0.id == v }) { return Answer(id: id, value: v, assumed: false) }
        return Answer(id: id, value: c.options[0].id, assumed: true)
    }
    public struct Answer: Hashable, Sendable {
        public let id: String, value: String
        /// The hunter hasn't answered: this is the stricter option, assumed.
        public let assumed: Bool
    }

    /// Michigan's hours zone for a county.
    public func miZone(_ county: String?) -> (id: String, minutes: Int)? {
        guard let county, let z = zoneOf[county] else { return nil }
        return (z, zoneMin[z] ?? 0)
    }

    /// The clock a county keeps: the state's, unless the county is listed under another.
    public func clockZone(county: String?) -> ClockZone {
        if let county { for z in ClockZone.allCases where tzCounties[z]?.contains(county) ?? false { return z } }
        return tz
    }
    /// Does the state keep two clocks (Michigan, Indiana, South Dakota)?
    public var keepsTwoClocks: Bool { !tzCounties.isEmpty }
    /// This county keeps a clock other than the state's own (a Central county in Kentucky).
    public func keepsOtherClock(county: String?) -> Bool {
        guard let county else { return false }
        return tzCounties.values.contains { $0.contains(county) }
    }
    /// Is this a county the zone line splits (Stanley, SD)?
    public func isSplit(county: String?) -> Bool { county.map(tzSplit.contains) ?? false }
    /// Those counties, by name.
    public var splitCounties: [String] { tzSplit.sorted() }
    /// The clocks the state keeps, its own first.
    public var keptZones: [ClockZone] { [tz] + ClockZone.allCases.filter { $0 != tz && tzCounties[$0] != nil } }
    /// The clock the hours are shown on: the county's, except where the line
    /// splits the county, and there the hunter's pick (`split`) when it is
    /// one of the state's. Only the reading changes; the rules there never
    /// depend on it.
    public func shownZone(county: String?, split: ClockZone? = nil) -> ClockZone {
        if let split, isSplit(county: county), keptZones.contains(split) { return split }
        return clockZone(county: county)
    }
    /// The same, as a time zone to show the hours in.
    public func displayZone(county: String?, split: ClockZone? = nil) -> TimeZone { shownZone(county: county, split: split).timeZone }
}

public struct Region: Decodable, Sendable {
    public struct Outline: Decodable, Sendable { public let name: String; public let polys: [[Ring]] }
    public struct County: Decodable, Sendable { public let name: String; public let polys: [[Ring]]; public let at: [Double] }
    /// A town outside Wisconsin: big = one of the state's larger places.
    public struct Town: Decodable, Sendable, Hashable {
        public let name: String, lat: Double, lon: Double, big: Bool
        public init(from d: Decoder) throws {
            var c = try d.unkeyedContainer()
            name = try c.decode(String.self); lat = try c.decode(Double.self); lon = try c.decode(Double.self)
            big = (try? c.decode(Int.self)).map { $0 != 0 } ?? ((try? c.decode(Bool.self)) ?? false)
        }
    }
    public let order: [String]
    public let states: [String: Outline]
    public let counties: [String: [County]]
    public let places: [String: [Town]]
}

public struct ZoneLayer: Decodable, Sendable {
    public struct Feature: Decodable, Sendable { public let name: String; public let polys: [[Ring]]; public let at: [Double] }
    public let id: String, label: String, unit: String
    /// The rules this layer belongs to (picked by default for them).
    public let rules: [String]?
    public let features: [Feature]
}

/// Land with its own hours: Wisconsin DNR properties (NR 10.06 (6), (9)) and
/// Illinois DNR sites whose waterfowl hours end early (17 Ill. Adm. Code 590).
public struct Site: Decodable, Sendable {
    public let id: String, rule: String, name: String
    public let county: String?, unit: String?
    /// Illinois: the site's own close (minutes after midnight) and text.
    public let close: Int?
    public let text: String?
    public let polys: [[Ring]]
    public let bb: [Double]
}

public enum Rulebook {
    struct File: Decodable { let order: [String]; let states: [String: StateRules]; let nextOrder: [String]?; let next: [String: StateRules]? }
    static let file: File = Bundled.json("states", as: File.self)
    /// WI, MN, ND, IL, MI, IA, SD, IN, OH, MO, NE, KY, PA.
    public static let order: [String] = file.order
    public static let states: [String: StateRules] = coded(file.states)
    /// States drafted and tested but not offered yet: the region data doesn't
    /// carry their counties and towns. Empty once they go live.
    static let nextOrder: [String] = file.nextOrder ?? []
    static let next: [String: StateRules] = coded(file.next ?? [:])
    private static func coded(_ s: [String: StateRules]) -> [String: StateRules] {
        var s = s
        for k in s.keys { s[k]!.code = k }
        return s
    }
    public static let region: Region = Bundled.json("region", as: Region.self)
    public static let zones: [String: [ZoneLayer]] = Bundled.json("zones", as: [String: [ZoneLayer]].self)
    public static let sites: [String: [Site]] = Bundled.json("sites", as: [String: [Site]].self)

    public static func state(_ code: String?) -> StateRules? { code.flatMap { states[$0] } }

    /// A state's name, including the region's outline-only states (Iowa…).
    public static func name(_ code: String?) -> String {
        guard let code else { return "Outside the map" }
        return states[code]?.name ?? region.states[code]?.name ?? code
    }
}

// MARK: - date rules the regulations tie to the calendar

extension HuntRule {
    /// The override in force on a day, if any. Nothing dated applies outside
    /// the regulation year: 2026's opener is not 2027's. An answer's standing
    /// rule (no dates on it) is not dated, and stays.
    func adjust(_ ymd: YMD, county: String? = nil, answer: String? = nil) -> Adjust? {
        let k = dayKey(ymd)
        guard !adjust.isEmpty else { return nil }
        let known = regs?.holds(k) ?? true, dow = ymd.weekday
        return adjust.first { (known || $0.standing) && $0.holds(k, weekday: dow, county: county, answer: answer) }
    }

    /// Is the date inside this rule's season? nil when the rule has no season
    /// dates, and nil outside the regulation year: another year's dates aren't
    /// known, which is not the same as closed.
    public func inSeason(_ ymd: YMD) -> Bool? {
        guard let season else { return nil }
        let k = dayKey(ymd)
        guard regs?.holds(k) ?? true else { return nil }
        return season.contains { k >= $0[0] && k <= $0[1] }
    }
}

// MARK: - legal hours, any state

public struct LegalHours: Equatable, Sendable {
    public enum Source: String, Sendable {
        /// WI: the DNR's published table / computed the DNR's way.
        case dnr, computed
        /// ND/MI: a printed table; ND outside it: Bismarck's sun; MN/IL (and MI off-table): the sun here.
        case table, reference, local
    }

    public let date: YMD
    public let state: String
    public let rule: HuntRule
    public let method: StateRules.Method
    public let source: Source
    /// Minutes after Central midnight (Michigan's printed Eastern time minus an hour).
    public let openMin: Int, closeMin: Int
    public let open: Date, close: Date
    /// A clock time, not the sun (an opener, a 2 p.m. close).
    public let fixedOpen: Bool, fixedClose: Bool
    /// Why today differs from the usual rule. May hold <b>.
    public let why: String?
    /// Land-dependent warning. May hold <b>.
    public let site: String?
    /// Is the date inside the regulation year these rules came from? When it
    /// isn't, these are the general rule only: nothing dated was applied.
    public let reg: Regs.Standing
    /// The rule is shut this day (Pennsylvania's Sundays for migratory
    /// birds): `why` says so, and the times are the standing rule's, for
    /// reference only. Nothing counts down to them.
    public var closed = false
    /// `why` is worth showing: a fixed time, a shut day, or an answer's rule.
    public var say = false
    /// The answer to the rule's question these hours were worked out for.
    public var answer: StateRules.Answer?
    /// Wisconsin's table details (area, longitude zone).
    public let wi: Hours?
    /// Michigan's hours zone.
    public let miZone: String?, miZoneMinutes: Int
    /// North Dakota: minutes added for distance west of Bismarck.
    public let corr: Int
    public let county: String?
    /// The clock these hours are shown in (Eastern for most of Michigan, Indiana and Ohio; Mountain in western South Dakota).
    public let tz: TimeZone
    public let localSun: Sun.Times
    /// The rule measured from the sun at the exact spot.
    public let localOpen: Date?, localClose: Date?

    public static func == (a: LegalHours, b: LegalHours) -> Bool {
        a.date == b.date && a.state == b.state && a.rule.id == b.rule.id && a.open == b.open && a.close == b.close && a.closed == b.closed && a.answer == b.answer
    }

    public var length: TimeInterval { close.timeIntervalSince(open) }
    public var isDST: Bool { Central.isDST(at: Central.toDate(date, minutes: 720)) }
    /// The clock these hours are read on.
    public var clockZone: ClockZone { ClockZone.allCases.first { $0.timeZone == tz } ?? .CT }
    /// "CT" / "ET" / "MT".
    public var tzAbbrev: String { clockZone.rawValue }

    /// Legal hours for rule `rule` of state `st` at (lat, lon) on ymd. nil for
    /// a no-hours rule, or Michigan without a county.
    public static func make(_ st: StateRules, _ rule: HuntRule, _ ymd: YMD, lat: Double, lon: Double,
                            area: Area, county: String?, splitClock: ClockZone? = nil, choices: [String: String]? = nil) -> LegalHours? {
        if rule.none { return nil }
        // Wisconsin's table rules ask nothing and take no county; Michigan's table path applies no overrides (as the web page's does not)
        let answer = st.method == .wi || st.method == .mitable ? nil : st.answer(for: rule, given: choices)
        let adj = st.method == .mitable ? nil : st.method == .wi ? rule.adjust(ymd) : rule.adjust(ymd, county: county, answer: answer?.value)
        guard var h = base(st, rule, ymd, lat: lat, lon: lon, area: area, county: county, splitClock: splitClock, adj: adj) else { return nil }
        h.closed = adj?.closed ?? false
        h.say = adj.map { ($0.closed ?? false) || $0.open != nil || $0.close != nil || (st.method != .wi && $0.when != nil) } ?? false
        h.answer = answer
        return h
    }

    private static func base(_ st: StateRules, _ rule: HuntRule, _ ymd: YMD, lat: Double, lon: Double,
                             area: Area, county: String?, splitClock: ClockZone?, adj: Adjust?) -> LegalHours? {
        let sun = Sun.times(ymd, lat: lat, lon: lon)
        let reg = st.regs.standing(ymd), zone = st.clockZone(county: county)
        switch st.method {
        case .wi:
            let rs = rule.wiRules ?? .waterfowl
            let h = Hours(ymd, lat: lat, lon: lon, area: area, rules: rs)
            var om = h.openMin, cm = h.closeMin
            if let o = adj?.open?.clock { om = o }
            if let c = adj?.close?.clock { cm = c }
            return LegalHours(date: ymd, state: st.code, rule: rule, method: .wi, source: h.source == .dnr ? .dnr : .computed,
                              openMin: om, closeMin: cm,
                              open: om == h.openMin ? h.open : Central.toDate(ymd, minutes: om),
                              close: cm == h.closeMin ? h.close : Central.toDate(ymd, minutes: cm),
                              fixedOpen: adj?.open != nil, fixedClose: adj?.close != nil, why: adj?.why, site: nil, reg: reg,
                              wi: h, miZone: nil, miZoneMinutes: 0, corr: 0, county: county, tz: Central.zone,
                              localSun: h.localSun, localOpen: h.localOpen, localClose: h.localClose)
        case .mitable:
            guard let z = st.miZone(county) else { return nil }
            var om: Int, cm: Int, src: Source
            if let t = rule.table.flatMap({ st.miTables[$0] }), let row = t.row(ymd) {
                om = row.0 + (rule.tableOff?[0] ?? 0) + z.minutes - 60
                cm = row.1 + (rule.tableOff?[1] ?? 0) + z.minutes - 60
                src = .table
            } else {
                let rise = sun.sunrise.map(Central.roundedMinutes) ?? 0, set = sun.sunset.map(Central.roundedMinutes) ?? 0
                om = rule.open!.minutes(rise: rise, set: set, zone: zone); cm = rule.close!.minutes(rise: rise, set: set, zone: zone); src = .local
            }
            return LegalHours(date: ymd, state: st.code, rule: rule, method: .mitable, source: src,
                              openMin: om, closeMin: cm,
                              open: Central.toDate(ymd, minutes: om), close: Central.toDate(ymd, minutes: cm),
                              fixedOpen: false, fixedClose: false, why: nil, site: rule.site, reg: reg,
                              wi: nil, miZone: z.id, miZoneMinutes: z.minutes, corr: 0, county: county,
                              tz: st.displayZone(county: county, split: splitClock), localSun: sun,
                              localOpen: sun.sunrise?.addingTimeInterval(Double(rule.open?.off ?? 0) * 60),
                              localClose: sun.sunset?.addingTimeInterval(Double(rule.close?.off ?? 0) * 60))
        case .bismarck, .local, .meridian:
            var rise: Int, set: Int, src: Source, corr = 0
            if st.method == .meridian, let ref = st.ref, let band = st.band {
                // the regulation's weekly table plus the meridian steps; outside the printed year, Philadelphia's sun that day
                corr = band.step * max(0, min(band.max / band.step, Int((-lon - band.from).rounded(.down))))
                if let row = st.weekTable?.row(ymd) { rise = row.0; set = row.1; src = .table }
                else {
                    let rs = Sun.times(ymd, lat: ref.lat, lon: ref.lon)
                    rise = rs.sunrise.map(Central.roundedMinutes) ?? 0; set = rs.sunset.map(Central.roundedMinutes) ?? 0
                    src = .reference
                }
                rise += corr; set += corr
            } else if st.method == .bismarck, let ref = st.ref {
                let milesWest = (ref.lon - lon) * 69.17 * cos(ref.lat * Sun.rad)
                corr = jsRound(milesWest / 12.5)
                let k = dayKey(ymd)
                if let t = st.ndTable, let row = t.row(ymd) {
                    let fix = rule.deerTable ? st.ndDeerFix[k] : nil
                    rise = fix?.0 ?? row.0; set = fix?.1 ?? row.1; src = .table
                } else {
                    let rs = Sun.times(ymd, lat: ref.lat, lon: ref.lon)
                    rise = rs.sunrise.map(Central.roundedMinutes) ?? 0; set = rs.sunset.map(Central.roundedMinutes) ?? 0
                    src = .reference
                }
                rise += corr; set += corr
            } else {
                rise = sun.sunrise.map(Central.roundedMinutes) ?? 0; set = sun.sunset.map(Central.roundedMinutes) ?? 0
                src = .local
            }
            let o = adj?.open ?? rule.open!, c = adj?.close ?? rule.close!
            let om = o.minutes(rise: rise, set: set, zone: zone), cm = c.minutes(rise: rise, set: set, zone: zone)
            let lo = rule.open?.clock != nil ? 0 : (rule.open?.off ?? 0)
            let lc = rule.close?.clock != nil ? 0 : (rule.close?.off ?? 0)
            return LegalHours(date: ymd, state: st.code, rule: rule, method: st.method, source: src,
                              openMin: om, closeMin: cm,
                              open: Central.toDate(ymd, minutes: om), close: Central.toDate(ymd, minutes: cm),
                              fixedOpen: o.clock != nil, fixedClose: c.clock != nil, why: adj?.why, site: rule.site, reg: reg,
                              wi: nil, miZone: nil, miZoneMinutes: 0, corr: corr, county: county, tz: st.displayZone(county: county, split: splitClock),
                              localSun: sun,
                              localOpen: sun.sunrise?.addingTimeInterval(Double(lo) * 60),
                              localClose: sun.sunset?.addingTimeInterval(Double(lc) * 60))
        }
    }
}

/// JavaScript's Math.round: halves go up (toward +∞), not away from zero.
func jsRound(_ x: Double) -> Int { Int((x + 0.5).rounded(.down)) }

// MARK: - where a point is

public struct Whereabouts: Equatable, Sendable {
    /// Postal code of the state the point is in (nil = outside the map). May
    /// be a state without rules here (Iowa…).
    public var state: String?
    public var inside: Bool
    /// Off the shore (or just outside an outline): took the nearest county/state.
    public var snapped = false
    public var county: String?
    /// Wisconsin only: the shooting-hours table area.
    public var area: Area?
    /// Outside the map: distance to the nearest state with rules.
    public var km: Double?

    /// The state's rules, if it's one of the five.
    public var rules: StateRules? { Rulebook.state(state) }
}

public enum Locator {
    static func inPolys(lon: Double, lat: Double, _ polys: [[Ring]]) -> Bool {
        polys.contains { Locate.inRings(lon: lon, lat: lat, $0) }
    }

    /// Nearest-vertex search: squared degrees, longitude scaled by cos(lat).
    static func nearest(lat: Double, lon: Double, _ polys: [[Ring]], _ best: inout Double) -> Bool {
        let c = cos(lat * Sun.rad)
        var hit = false
        for p in polys { for v in p[0] {
            let dx = (v[0] - lon) * c, dy = v[1] - lat, d = dx * dx + dy * dy
            if d < best { best = d; hit = true }
        } }
        return hit
    }

    final class BoxCache: @unchecked Sendable {
        let lock = NSLock()
        var boxes: [String: [Double]] = [:]
        var located: [String: Whereabouts] = [:]
    }
    static let cache = BoxCache()

    static func bbox(_ code: String, _ o: Region.Outline) -> [Double] {
        cache.lock.lock(); defer { cache.lock.unlock() }
        if let b = cache.boxes[code] { return b }
        var b = [Double.infinity, .infinity, -Double.infinity, -Double.infinity]
        for p in o.polys { for v in p[0] {
            b[0] = min(b[0], v[0]); b[1] = min(b[1], v[1]); b[2] = max(b[2], v[0]); b[3] = max(b[3], v[1])
        } }
        cache.boxes[code] = b
        return b
    }

    /// The county a point is in, outside Wisconsin; near: else the nearest one.
    public static func county(_ st: String, lat: Double, lon: Double, near: Bool = false) -> String? {
        guard let cs = Rulebook.region.counties[st] else { return nil }
        for c in cs where inPolys(lon: lon, lat: lat, c.polys) { return c.name }
        guard near else { return nil }
        var best: String?, bd = Double.infinity
        for c in cs where nearest(lat: lat, lon: lon, c.polys, &bd) { best = c.name }
        return best
    }

    /// Which state (and county) a point is in. Wisconsin goes through its own
    /// county lookup, which snaps points on its lakes and rivers within 15 km;
    /// a point inside another state's outline wins over that snap; else snap
    /// to the nearest state with rules within 15 km.
    public static func locate(lat: Double, lon: Double) -> Whereabouts {
        let key = "\(lat),\(lon)"
        cache.lock.lock()
        if let w = cache.located[key] { cache.lock.unlock(); return w }
        cache.lock.unlock()
        let w = locateUncached(lat: lat, lon: lon)
        cache.lock.lock()
        if cache.located.count > 256 { cache.located.removeAll() }
        cache.located[key] = w
        cache.lock.unlock()
        return w
    }

    static func locateUncached(lat: Double, lon: Double) -> Whereabouts {
        let w = Locate.county(lat: lat, lon: lon)
        let wi = Whereabouts(state: "WI", inside: true, snapped: w.snapped, county: w.county, area: w.area)
        if w.inside && !w.snapped { return wi }
        let R = Rulebook.region
        // The state outlines are simplified to about a kilometre and the county
        // outlines to about 400 m, so along a border river a point can sit
        // inside the wrong outline, or two. Counties decide first: a state with
        // rules whose county holds the point. Then a state with rules whose
        // outline does, with its nearest county. A neighbour drawn for context last.
        func boxed(_ ab: String, _ s: Region.Outline, pad: Double = 0) -> Bool {
            let b = bbox(ab, s)
            return lon >= b[0] - pad && lon <= b[2] + pad && lat >= b[1] - pad && lat <= b[3] + pad
        }
        for ab in R.order where ab != "WI" && Rulebook.states[ab] != nil {
            if let s = R.states[ab], boxed(ab, s, pad: 0.02), let c = county(ab, lat: lat, lon: lon) {
                return Whereabouts(state: ab, inside: true, county: c)
            }
        }
        let hits = R.order.filter { ab in ab != "WI" && (R.states[ab].map { boxed(ab, $0) && inPolys(lon: lon, lat: lat, $0.polys) } ?? false) }
        if let ab = hits.first(where: { Rulebook.states[$0] != nil }) {
            return Whereabouts(state: ab, inside: true, county: county(ab, lat: lat, lon: lon, near: true))
        }
        if let ab = hits.first { return Whereabouts(state: ab, inside: true, county: nil) }
        if w.inside { return wi }
        var best: String?, bd = Double.infinity
        for ab in R.order where ab != "WI" && Rulebook.states[ab] != nil {
            if let s = R.states[ab], nearest(lat: lat, lon: lon, s.polys, &bd) { best = ab }
        }
        let km = bd.squareRoot() * 111
        if let best, km < 15 {
            return Whereabouts(state: best, inside: true, snapped: true, county: county(best, lat: lat, lon: lon, near: true))
        }
        return Whereabouts(state: nil, inside: false, km: km)
    }

    public struct ZoneHit: Equatable, Sendable {
        public let layer: String, label: String, unit: String, name: String
    }

    /// The official zones a point is in, outside Wisconsin (ND units, MI
    /// zones), Michigan's hours zone first.
    public static func zones(_ st: String, lat: Double, lon: Double) -> [ZoneHit] {
        var res: [ZoneHit] = []
        if st == "MI", let mi = Rulebook.states["MI"], let c = county("MI", lat: lat, lon: lon), let z = mi.miZone(c) {
            res.append(ZoneHit(layer: "mi_hours", label: "Hours zones", unit: "min hours zone", name: "\(z.id) +\(z.minutes)"))
        }
        for l in Rulebook.zones[st] ?? [] {
            if let f = l.features.first(where: { inPolys(lon: lon, lat: lat, $0.polys) }) {
                res.append(ZoneHit(layer: l.id, label: l.label, unit: l.unit, name: f.name))
            }
        }
        return res
    }

    /// Distance (km) from a Michigan point to the nearest county in another
    /// hours zone (the zone lines are county lines).
    public static func miLineKm(lat: Double, lon: Double, county: String) -> Double {
        guard let mi = Rulebook.states["MI"], let cs = Rulebook.region.counties["MI"] else { return .infinity }
        let z = mi.miZone(county)?.id
        var best = Double.infinity
        for co in cs where mi.miZone(co.name)?.id != z { _ = nearest(lat: lat, lon: lon, co.polys, &best) }
        return best.squareRoot() * 111
    }

    public struct SiteHit: Equatable, Sendable {
        public let id: String, name: String, county: String?, unit: String?
        /// May hold <b>.
        public let text: String
        /// nil for a closure (no hunting there at all, for this rule).
        public let closeMin: Int?
        /// False when on the land and in the window, but the rule skips today;
        /// nil when the rule names a time for the season, not the day (Illinois),
        /// or the date is outside the regulation year (which days isn't known).
        public let today: Bool?
    }

    /// Every property at a point with its own hours, whatever the rule or date
    /// (for the map's readout): name, unit, and its rule in words.
    public static func sitesAnyRule(_ st: String, lat: Double, lon: Double) -> [(name: String, unit: String?, text: String)] {
        guard let list = Rulebook.sites[st] else { return [] }
        let S = Rulebook.states[st]
        return list.compactMap { s in
            let b = s.bb
            guard lon >= b[0], lon <= b[2], lat >= b[1], lat <= b[3], inPolys(lon: lon, lat: lat, s.polys) else { return nil }
            return (s.name, s.unit, s.text ?? S?.siteRules[s.rule]?.text ?? "")
        }
    }

    /// Land at this point with its own hours for this rule on this date.
    public static func sites(_ st: String, rule: String, _ ymd: YMD, lat: Double, lon: Double) -> [SiteHit] {
        guard let S = Rulebook.states[st], let list = Rulebook.sites[st] else { return [] }
        let k = dayKey(ymd), dow = ymd.weekday, known = S.regs.holds(k)
        var res: [SiteHit] = []
        for s in list {
            guard let sr = S.siteRules[s.rule], sr.rules.contains(rule) else { continue }
            // a dated rule outside its regulation year still shows: the land keeps its own hours
            if known, let wins = sr.windows, !wins.contains(where: { k >= $0[0] && k <= $0[1] }) { continue }
            let b = s.bb
            guard lon >= b[0], lon <= b[2], lat >= b[1], lat <= b[3], inPolys(lon: lon, lat: lat, s.polys) else { continue }
            let today: Bool? = (sr.own ?? false) || !known ? nil : !((sr.weekdays ?? false) && (dow == 0 || dow == 6)) && !(sr.except ?? []).contains(k)
            res.append(SiteHit(id: s.id, name: s.name, county: s.county, unit: s.unit, text: s.text ?? sr.text ?? "",
                               closeMin: s.close ?? sr.close?.clock, today: today))
        }
        return res
    }

    /// The nearest town anywhere on the map (Wisconsin's list plus the other states').
    public static func nearestTown(lat: Double, lon: Double) -> (name: String, state: String, km: Double)? {
        let c = cos(lat * Sun.rad)
        var best: (String, String)?, bd = Double.infinity
        func see(_ n: String, _ s: String, _ la: Double, _ lo: Double) {
            let dx = (lo - lon) * c, dy = la - lat, d = dx * dx + dy * dy
            if d < bd { bd = d; best = (n, s) }
        }
        for p in Bundled.geo.places { see(p.name, "WI", p.lat, p.lon) }
        for (st, ts) in Rulebook.region.places { for t in ts { see(t.name, st, t.lat, t.lon) } }
        return best.map { ($0.0, $0.1, bd.squareRoot() * 111) }
    }
}
