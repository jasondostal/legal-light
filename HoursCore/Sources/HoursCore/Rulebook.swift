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
    case CT, ET, MT, PT, AKT, HAT, MST, HST
    /// Standard offset from UTC in minutes, and whether the clock changes for daylight time.
    /// The six federal zones change on the same two nights, so each sits a fixed distance
    /// from Central all year; MST (Arizona) and HST (Hawaii) never change.
    var std: (off: Int, dst: Bool) {
        switch self {
        case .CT: return (-360, true)
        case .ET: return (-300, true)
        case .MT: return (-420, true)
        case .PT: return (-480, true)
        case .AKT: return (-540, true)
        case .HAT: return (-600, true)
        case .MST: return (-420, false)
        case .HST: return (-600, false)
        }
    }
    /// Minutes this clock runs ahead of Central on `ymd` (negative: behind), read at
    /// Central noon, after any change that morning. Same rule as the web engine's tzShift.
    func shift(on ymd: YMD) -> Int {
        let s = std
        if s.dst { return s.off + 360 }
        return s.off - Central.offsetMinutes(at: Central.toDate(ymd, minutes: 720))
    }
    public var timeZone: TimeZone {
        switch self {
        case .CT: return Central.zone
        case .ET: return TimeZone(identifier: "America/Detroit")!
        case .MT: return TimeZone(identifier: "America/Denver")!
        case .PT: return TimeZone(identifier: "America/Los_Angeles")!
        case .AKT: return TimeZone(identifier: "America/Anchorage")!
        case .HAT: return TimeZone(identifier: "America/Adak")!
        case .MST: return TimeZone(identifier: "America/Phoenix")!
        case .HST: return TimeZone(identifier: "Pacific/Honolulu")!
        }
    }
    /// "Central", "Eastern", "Mountain", ...
    public var name: String {
        switch self {
        case .CT: return "Central"
        case .ET: return "Eastern"
        case .MT: return "Mountain"
        case .PT: return "Pacific"
        case .AKT: return "Alaska"
        case .HAT: return "Hawaii-Aleutian"
        case .MST: return "Mountain Standard"
        case .HST: return "Hawaii"
        }
    }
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
        // the zone itself when it is one of ours (Arizona and Denver agree all winter), else whichever clock reads the same
        return allCases.first { $0.timeZone.identifier == tz.identifier } ?? allCases.first { $0.timeZone.secondsFromGMT(for: d) == off }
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
    func minutes(rise: Int, set: Int, zone: ClockZone = .CT, on ymd: YMD) -> Int {
        if let clock { return clock - (tz ?? zone).shift(on: ymd) }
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
///
/// It can also hold only inside a feature of an official zone layer (`zone`:
/// the layer's id, then feature names) or outside one (`exceptZone`), and it
/// can shut the middle of the day (`gap`: North Carolina's Sunday-morning
/// firearms closure).
struct Adjust: Decodable, Hashable, Sendable {
    let on: Int?, from: Int?, to: Int?
    let days: [Int]?
    let counties: [String]?, exceptCounties: [String]?
    let zone: [String]?, exceptZone: [String]?
    let open: Bound?, close: Bound?
    let gap: [Bound]?
    let why: String?
    let closed: Bool?
    let when: String?
    /// On land (a site rule's dated day): the rule is lifted for the day.
    let off: Bool?
    /// On a `'hours'`-table rule: `[openDelta, closeDelta]` minutes added to the table row.
    let tableOff: [Int]?

    /// No dates on it and tied to an answer: the standing rule for that
    /// answer (Missouri's public-land turkey close), not a dated one.
    var standing: Bool { when != nil && on == nil && from == nil && to == nil && days == nil }

    func holds(_ k: Int, weekday: Int, county: String?, answer: String?, zones: [Locator.ZoneHit]? = nil) -> Bool {
        if let when, when != answer { return false }
        return holds(k, weekday: weekday, county: county, zones: zones)
    }

    func holds(_ k: Int, weekday: Int, county: String?, zones: [Locator.ZoneHit]? = nil) -> Bool {
        onDay(k, weekday: weekday) && Place.holds(counties: counties, exceptCounties: exceptCounties, zone: zone, exceptZone: exceptZone, county: county, zones: zones)
    }

    /// Does it fall on this day: `on` one day, `from`/`to` a span, `days` its weekdays.
    func onDay(_ k: Int, weekday: Int) -> Bool {
        if let on { if k != on { return false } }
        else if (from.map { k < $0 } ?? false) || (to.map { k > $0 } ?? false) { return false }
        if let days, !days.contains(weekday) { return false }
        return true
    }
}

/// Where a dated entry or a season holds: whole counties, or a feature of an
/// official zone layer. Without the point's zones a `zone` entry does not hold.
enum Place {
    static func inZone(_ z: [String], _ zones: [Locator.ZoneHit]?) -> Bool {
        guard let zones, let layer = z.first else { return false }
        return zones.contains { $0.layer == layer && z.dropFirst().contains($0.name) }
    }
    static func holds(counties: [String]?, exceptCounties: [String]?, zone: [String]?, exceptZone: [String]?, county: String?, zones: [Locator.ZoneHit]?) -> Bool {
        if let counties, !(county.map(counties.contains) ?? false) { return false }
        if let exceptCounties, county.map(exceptCounties.contains) ?? false { return false }
        if let zone, !inZone(zone, zones) { return false }
        if let exceptZone, inZone(exceptZone, zones) { return false }
        return true
    }
}

/// Season windows that hold in one part of a state (a rule's `seasonBy`).
struct SeasonBy: Decodable, Hashable, Sendable {
    let counties: [String]?, exceptCounties: [String]?
    let zone: [String]?, exceptZone: [String]?
    let season: [[Int]]
    var placed: Bool { counties != nil || exceptCounties != nil || zone != nil || exceptZone != nil }
    enum K: String, CodingKey { case counties, exceptCounties, zone, exceptZone, season }
    init(from d: Decoder) throws {
        let c = try d.container(keyedBy: K.self)
        counties = try c.decodeIfPresent([String].self, forKey: .counties)
        exceptCounties = try c.decodeIfPresent([String].self, forKey: .exceptCounties)
        zone = try c.decodeIfPresent([String].self, forKey: .zone)
        exceptZone = try c.decodeIfPresent([String].self, forKey: .exceptZone)
        // `[]` is an empty list of spans (no season here: the web's inSeason is false), not one span with no dates
        if let one = try? c.decode([Int].self, forKey: .season) { season = one.isEmpty ? [] : [one] } else { season = try c.decode([[Int]].self, forKey: .season) }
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
    /// Seasons that differ by place, first match wins; with it `season` is unused.
    let seasonBy: [SeasonBy]?
    /// Dated overrides, first match wins.
    let adjust: [Adjust]
    /// Days open as usual but not to everyone (a youth-only day): dated and
    /// placed like `adjust`, carrying only `why`. They never change the times.
    let tell: [Adjust]
    /// The state's regulation year (set when the rulebook loads).
    var regs: Regs?
    let isNone: Bool
    /// A warning that depends on the land (state sites), not the date. May hold <b>.
    public let site: String?
    let table: String?, tableSpec: String?, tableOff: [Int]?, deerTable: Bool
    /// The state's site layer covers this rule's land warning (Illinois
    /// waterfowl): on a known site, its own line replaces `site`.
    public let siteKnown: Bool
    /// The question this rule asks the hunter (an id in the state's `choices`).
    public let choice: String?
    /// The kinds of pick this rule is the right landing place for when a pick
    /// carries in from another state (Texas's own goose rule takes "geese").
    public let takes: [String]
    /// The kind a pick made on this rule carries into other states, in place of
    /// `kind` (Texas's goose rule carries as "geese"). Matching only.
    public let carriesAs: String?

    enum K: String, CodingKey { case id, kind, short, rule, note, wi, open, close, season, seasonBy, adjust, tell, none, site, table, tableSpec, tableOff, deerTable, siteKnown, choice, takes, carriesAs = "as" }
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
        if let one = try? c.decode([Int].self, forKey: .season) { season = one.isEmpty ? [] : [one] }
        else { season = try c.decodeIfPresent([[Int]].self, forKey: .season) }
        seasonBy = try c.decodeIfPresent([SeasonBy].self, forKey: .seasonBy)
        isNone = try c.decodeIfPresent(Bool.self, forKey: .none) ?? false
        site = try c.decodeIfPresent(String.self, forKey: .site)
        table = try c.decodeIfPresent(String.self, forKey: .table)
        tableSpec = try c.decodeIfPresent(String.self, forKey: .tableSpec)
        tableOff = try c.decodeIfPresent([Int].self, forKey: .tableOff)
        deerTable = try c.decodeIfPresent(Bool.self, forKey: .deerTable) ?? false
        adjust = try c.decodeIfPresent([Adjust].self, forKey: .adjust) ?? []
        tell = try c.decodeIfPresent([Adjust].self, forKey: .tell) ?? []
        siteKnown = try c.decodeIfPresent(Bool.self, forKey: .siteKnown) ?? false
        choice = try c.decodeIfPresent(String.self, forKey: .choice)
        takes = try c.decodeIfPresent([String].self, forKey: .takes) ?? []
        carriesAs = try c.decodeIfPresent(String.self, forKey: .carriesAs)
    }

    /// No shooting hours at all (coyote, fox, raccoon).
    public var none: Bool { isNone }
    var wiRules: RuleSet? { wi.flatMap(RuleSet.init(rawValue:)) }
    /// The rule in words: "30 minutes before sunrise to sunset".
    public var rule: String {
        if let ruleText { return ruleText }
        return wiRules.map { $0.rule.prefix(1).lowercased() + $0.rule.dropFirst() } ?? ""
    }
    public var hasSeason: Bool { season != nil || seasonBy != nil }
}

public struct StateRules: Decodable, Sendable {
    public enum Method: String, Decodable, Sendable { case wi, local, bismarck, mitable, meridian, table }
    /// Unified printed-table specification (`tableBook` in states.json), usable
    /// at state or per-rule level across daily and date-span tables, sun or
    /// pre-offset hours, column/offset selectors, fallbacks and stricter-of-two.
    struct TableSpec: Decodable, Sendable {
        struct Selector: Decodable, Sendable {
            let col: String?, min: Int?, label: String?
        }
        struct ZoneSel: Decodable, Sendable {
            let layer: String, name: String, col: String?, min: Int?, label: String?
        }
        struct MeridianBand: Decodable, Sendable {
            let westOf: Double, min: Int, label: String?
        }
        struct MilesWest: Decodable, Sendable {
            let lat: Double, lon: Double, milesPerMin: Double
        }
        struct NearestTown: Decodable, Sendable {
            let name: String, lat: Double, lon: Double, col: String
        }
        struct CombineOn: Decodable, Sendable {
            let from: Int, to: Int, combine: String
        }
        struct Col: Decodable, Sendable {
            let label: String?, tz: ClockZone?, min: Int?, ref: Ref?
            let startDay: Int?
            let a: [Int?]?, b: [Int?]?
            let spans: [[Int]]?
            let fixes: [Int: (Int, Int)]
            let combineOn: [CombineOn]?

            enum CK: String, CodingKey { case label, tz, min, ref, start, a, b, spans, fixes, combineOn }
            init(from d: Decoder) throws {
                let c = try d.container(keyedBy: CK.self)
                label = try c.decodeIfPresent(String.self, forKey: .label)
                tz = try c.decodeIfPresent(ClockZone.self, forKey: .tz)
                min = try c.decodeIfPresent(Int.self, forKey: .min)
                ref = try c.decodeIfPresent(Ref.self, forKey: .ref)
                startDay = try c.decodeIfPresent(Double.self, forKey: .start).map { Int(($0 / Central.dayMs).rounded()) }
                let parse = { (s: String?) -> [Int?]? in
                    guard let s else { return nil }
                    return s.split(separator: " ").map { $0 == "-" ? nil : Int($0) }
                }
                a = parse(try c.decodeIfPresent(String.self, forKey: .a))
                b = parse(try c.decodeIfPresent(String.self, forKey: .b))
                spans = try c.decodeIfPresent([[Int]].self, forKey: .spans)
                var fx: [Int: (Int, Int)] = [:]
                for (k, v) in try c.decodeIfPresent([String: [Int]].self, forKey: .fixes) ?? [:] where v.count == 2 {
                    if let n = Int(k) { fx[n] = (v[0], v[1]) }
                }
                fixes = fx
                combineOn = try c.decodeIfPresent([CombineOn].self, forKey: .combineOn)
            }

            func row(_ ymd: YMD, key k: Int) -> (Int, Int)? {
                if let f = fixes[k] { return f }
                if let spans {
                    for sp in spans where sp.count >= 4 && k >= sp[0] && k <= sp[1] { return (sp[2], sp[3]) }
                    return nil
                }
                if let startDay, let a, let b {
                    let i = Central.utcDays(ymd.y, ymd.m, ymd.d) - startDay
                    if i >= 0, i < a.count, i < b.count, let av = a[i], let bv = b[i] { return (av, bv) }
                }
                return nil
            }
        }

        let label: String
        let kind: String // "sun" or "hours"
        let tz: ClockZone?
        let combine: String?
        let outside: String?
        let ref: Ref?
        let defaultCol: String?
        let byChoice: [String: Selector]?
        let byZone: [ZoneSel]?
        let byCounty: [String: String] // county -> colKey
        let meridians: [MeridianBand]?
        let milesWest: MilesWest?
        let nearest: [NearestTown]?
        let cols: [String: Col]

        enum TK: String, CodingKey { case label, kind, tz, combine, outside, ref, defaultCol, byChoice, byZone, byCounty, meridians, milesWest, nearest, cols }
        init(from d: Decoder) throws {
            let c = try d.container(keyedBy: TK.self)
            label = try c.decode(String.self, forKey: .label)
            kind = try c.decodeIfPresent(String.self, forKey: .kind) ?? "sun"
            tz = try c.decodeIfPresent(ClockZone.self, forKey: .tz)
            combine = try c.decodeIfPresent(String.self, forKey: .combine)
            outside = try c.decodeIfPresent(String.self, forKey: .outside)
            ref = try c.decodeIfPresent(Ref.self, forKey: .ref)
            defaultCol = try c.decodeIfPresent(String.self, forKey: .defaultCol)
            byChoice = try c.decodeIfPresent([String: Selector].self, forKey: .byChoice)
            byZone = try c.decodeIfPresent([ZoneSel].self, forKey: .byZone)
            var bc: [String: String] = [:]
            for (colKey, list) in try c.decodeIfPresent([String: String].self, forKey: .byCounty) ?? [:] {
                for county in list.split(separator: "|") { bc[String(county)] = colKey }
            }
            byCounty = bc
            meridians = try c.decodeIfPresent([MeridianBand].self, forKey: .meridians)
            milesWest = try c.decodeIfPresent(MilesWest.self, forKey: .milesWest)
            nearest = try c.decodeIfPresent([NearestTown].self, forKey: .nearest)
            cols = try c.decodeIfPresent([String: Col].self, forKey: .cols) ?? [:]
        }

        func select(lat: Double, lon: Double, county: String?, zones: [Locator.ZoneHit]?, answer: String?) -> (key: String?, col: Col?, corr: Int, label: String?) {
            var colKey: String?
            var corr = 0
            var selLabel: String?
            if let answer, let e = byChoice?[answer] {
                if let c = e.col { colKey = c }
                if let m = e.min { corr += m }
                if let l = e.label { selLabel = l }
            }
            if colKey == nil, let byZone, let zones, !zones.isEmpty {
                for e in byZone where zones.contains(where: { $0.layer == e.layer && $0.name == e.name }) {
                    if let c = e.col { colKey = c }
                    if let m = e.min { corr += m }
                    if let l = e.label { selLabel = l }
                    break
                }
            }
            if colKey == nil, let county, let c = byCounty[county] { colKey = c }
            if colKey == nil, let nearest, !nearest.isEmpty {
                let c = cos(lat * Sun.rad)
                var best: NearestTown?, bd = Double.infinity
                for e in nearest {
                    let dx = (e.lon - lon) * c, dy = e.lat - lat, d = dx * dx + dy * dy
                    if d < bd { bd = d; best = e }
                }
                if let best { colKey = best.col; if selLabel == nil { selLabel = best.name } }
            }
            if colKey == nil {
                if let defaultCol { colKey = defaultCol }
                else if cols.count == 1 { colKey = cols.keys.first }
            }
            if let meridians, !meridians.isEmpty {
                let w = -lon
                let hit = meridians.first { w < $0.westOf } ?? meridians.last!
                corr += hit.min
                if selLabel == nil, let l = hit.label { selLabel = l }
            }
            if let mw = milesWest {
                let miles = (mw.lon - lon) * 69.17 * cos(mw.lat * Sun.rad)
                corr += jsRound(miles / mw.milesPerMin)
            }
            let col = colKey.flatMap { cols[$0] }
            if let m = col?.min { corr += m }
            return (colKey, col, corr, selLabel ?? col?.label)
        }

        func combineFor(_ col: Col?, key k: Int) -> String? {
            if let list = col?.combineOn, let hit = list.first(where: { k >= $0.from && k <= $0.to }) { return hit.combine }
            return combine
        }
    }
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
        let zone: ClockZone
        func row(_ ymd: YMD) -> (Int, Int)? {
            let t = Central.utcDays(ymd.y, ymd.m, ymd.d)
            guard t >= startDay, t <= endDay else { return nil }
            let i = t < sundayDay ? 0 : 1 + (t - sundayDay) / 7
            guard i < begin.count, i < end.count else { return nil }
            let shift = zone.shift(on: ymd)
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
        /// The land's own opening time (a clock time or a sun bound).
        let open: Bound?
        /// The times hold only on these weekdays; the weekdays this game may be hunted there at all.
        let days: [Int]?, huntDays: [Int]?
        /// Dated days, first match wins, read before `huntDays`.
        let adjust: [Adjust]?
        /// The rule holds only for one answer (`when`) to a question the state asks (`choice`).
        let choice: String?, when: String?
        /// Outside its `windows` the land is shut to this game (a unit that hunts only in its own
        /// dates), where a rule without it simply stops applying and the statewide hours stand.
        let shutOutside: Bool?
        /// The land sets its own season dates for this game and they have not been read for this
        /// season: `text` says so, and the season claim there is none (`Locator.seasonClaim`).
        let ownDates: Bool?
        /// The rule's `windows` are this game's own season on the land, so a day inside them is in
        /// season there whatever the statewide season says. Without it the windows may be the land's
        /// open span for several games, and the season claim stays the state's.
        let claims: Bool?
        /// Days open as usual on the land but not to everyone (a youth-only day on one area):
        /// dated like `adjust`, carrying only `why`. They never change the land's times.
        let tell: [Adjust]?
        /// Calendar day-of-month parity: "odd" or "even" (Overton / Key Pittman WMAs).
        let parity: String?

        /// The words told on the land that day: every `tell` entry on it, in order.
        func told(_ k: Int, weekday: Int) -> [String] {
            (tell ?? []).filter { $0.onDay(k, weekday: weekday) }.compactMap(\.why)
        }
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
    /// A clock line that follows no county: [west, south, east, north] boxes on another clock (Alaska's Aleutians).
    let tzBoxes: [(zone: ClockZone, box: [Double])]
    /// Polygon clock zones, checked against official zone layers before `tzBoxes` and `tzCounties`.
    let tzZones: [(zone: ClockZone, match: [String])]
    /// Why, in a sentence (may hold <b>).
    public let tzSplitNote: String?
    let siteRules: [String: SiteRule]
    let tableBook: [String: TableSpec]
    let defaultTable: String?

    enum K: String, CodingKey { case name, method, regs, home, fidelityText, stateNote, rules, sources, ref, table, tables, tableBook, defaultTable, zoneMin, zoneCounties, tz, tzCounties, tzSplit, tzSplitNote, siteRules, band, choices, tzBoxes, tzZones }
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
                weekTable = WeekTable(startDay: day(t.start), sundayDay: day(sunday), endDay: day(end), begin: ints(t.begin), end: ints(t.end_), zone: t.tz ?? .CT)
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
        var boxes: [(zone: ClockZone, box: [Double])] = []
        for (z, list) in try c.decodeIfPresent([String: [[Double]]].self, forKey: .tzBoxes) ?? [:] {
            guard let zone = ClockZone(rawValue: z) else { throw DecodingError.dataCorruptedError(forKey: .tzBoxes, in: c, debugDescription: "unknown clock zone \(z)") }
            for b in list where b.count == 4 { boxes.append((zone, b)) }
        }
        tzBoxes = boxes
        var tzz: [(zone: ClockZone, match: [String])] = []
        let rawTzZones = try c.decodeIfPresent([String: [[String]]].self, forKey: .tzZones) ?? [:]
        for z in ClockZone.allCases {
            for m in rawTzZones[z.rawValue] ?? [] { tzz.append((z, m)) }
        }
        tzZones = tzz
        tzSplitNote = try c.decodeIfPresent(String.self, forKey: .tzSplitNote)
        siteRules = try c.decodeIfPresent([String: SiteRule].self, forKey: .siteRules) ?? [:]
        tableBook = try c.decodeIfPresent([String: TableSpec].self, forKey: .tableBook) ?? [:]
        defaultTable = try c.decodeIfPresent(String.self, forKey: .defaultTable)
    }

    func tableSpec(for rule: HuntRule) -> TableSpec? {
        guard !tableBook.isEmpty, rule.tableSpec != "local" else { return nil }
        guard let id = rule.tableSpec ?? defaultTable else { return nil }
        return tableBook[id]
    }

    /// The rule with this id, or the state's first.
    public func rule(_ id: String?) -> HuntRule {
        rules.first { $0.id == id } ?? rules[0]
    }

    /// The rule here closest to one picked in another state: same id; then by the
    /// kind the pick carries (`carry`, the picked rule's `as`, else its `kind`): a
    /// rule that `takes` that kind, else the same kind, else geese/teal/crane fall
    /// back to waterfowl.
    public func match(id: String, kind: String, carry: String? = nil) -> HuntRule {
        if let r = rules.first(where: { $0.id == id }) { return r }
        return rule(ofKind: carry ?? kind) ?? rules[0]
    }
    /// The rule here for a kind of game: the one that `takes` it, one of that kind, or its fallback.
    func rule(ofKind kind: String) -> HuntRule? {
        if let r = rules.first(where: { $0.takes.contains(kind) }) { return r }
        if let r = rules.first(where: { $0.kind == kind }) { return r }
        if ["geese", "teal", "crane"].contains(kind), let r = rules.first(where: { $0.kind == "waterfowl" }) { return r }
        return nil
    }

    /// What a rule asks the hunter, if anything.
    public func choice(for rule: HuntRule) -> (id: String, choice: Choice)? {
        guard let id = rule.choice, let c = choices[id], !c.options.isEmpty else { return nil }
        return (id, c)
    }
    /// The answer in force for a rule: the hunter's, or the first option until they give one.
    public func answer(for rule: HuntRule, given: [String: String]?) -> Answer? { answer(to: rule.choice, given: given) }
    /// The answer in force to a question by its id.
    public func answer(to id: String?, given: [String: String]?) -> Answer? {
        guard let id, let c = choices[id], !c.options.isEmpty else { return nil }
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

    /// The clock a place keeps: the state's, unless a zone polygon, box, or county puts it on another.
    public func clockZone(county: String?, lat: Double? = nil, lon: Double? = nil, zones: [Locator.ZoneHit]? = nil) -> ClockZone {
        if let zones, !zones.isEmpty { for z in tzZones where Place.inZone(z.match, zones) { return z.zone } }
        if let lat, let lon { for b in tzBoxes where lon >= b.box[0] && lon <= b.box[2] && lat >= b.box[1] && lat <= b.box[3] { return b.zone } }
        if let county { for z in ClockZone.allCases where tzCounties[z]?.contains(county) ?? false { return z } }
        return tz
    }
    /// Does the state keep two clocks (Michigan, Indiana, South Dakota, Nevada)?
    public var keepsTwoClocks: Bool { !tzCounties.isEmpty || !tzZones.isEmpty }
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
    public var keptZones: [ClockZone] {
        [tz] + ClockZone.allCases.filter { z in z != tz && (tzCounties[z] != nil || tzZones.contains { $0.zone == z }) }
    }
    /// The clock the hours are shown on: the county's, except where the line
    /// splits the county, and there the hunter's pick (`split`) when it is
    /// one of the state's. Only the reading changes; the rules there never
    /// depend on it.
    public func shownZone(county: String?, split: ClockZone? = nil, lat: Double? = nil, lon: Double? = nil, zones: [Locator.ZoneHit]? = nil) -> ClockZone {
        if let split, isSplit(county: county), keptZones.contains(split) { return split }
        return clockZone(county: county, lat: lat, lon: lon, zones: zones)
    }
    /// The same, as a time zone to show the hours in.
    public func displayZone(county: String?, split: ClockZone? = nil, lat: Double? = nil, lon: Double? = nil, zones: [Locator.ZoneHit]? = nil) -> TimeZone { shownZone(county: county, split: split, lat: lat, lon: lon, zones: zones).timeZone }
}

/// Tribal land: the Bureau of Indian Affairs' outer boundaries of reservations and trust land
/// (tribal.json). A warning beside the hours, never a change to them: inside a boundary the tribe's
/// rules govern tribal and trust land, and the state's still bind the other land there.
public struct TribalLand: Decodable, Sendable {
    public struct Area: Decodable, Sendable {
        public let name: String
        public let bb: [Double]
        private let packed: Region.PackedOutline
        public var polys: [[Ring]] { packed.polys }
        enum CodingKeys: String, CodingKey { case name, bb, packed = "p" }
    }
    public let source: String
    public let read: String
    public let areas: [Area]
}

public struct Region: Decodable, Sendable {
    public struct Outline: Decodable, Sendable { public let name: String; public let polys: [[Ring]] }
    /// A county: its outline arrives packed (`p` in region.json) and is unpacked the first time it is read.
    public struct County: Decodable, Sendable {
        public let name: String
        public let at: [Double]
        private let packed: PackedOutline
        public var polys: [[Ring]] { packed.polys }
        enum CodingKeys: String, CodingKey { case name, at, packed = "p" }
    }
    /// An outline as the region file packs it: polygons split by "|", rings by ";", each ring a run
    /// of integers, lon then lat in 1/10,000 of a degree, the first pair absolute and the rest steps
    /// from the vertex before (scripts/gen-shooting-hours-region.py in ducktyping).
    final class PackedOutline: Decodable, @unchecked Sendable {
        private let text: String
        private let lock = NSLock()
        private var cache: [[Ring]]?
        init(from d: Decoder) throws { text = try d.singleValueContainer().decode(String.self) }
        /// An outline that arrived already unpacked (a test fixture's).
        init(polys: [[Ring]]) { text = ""; cache = polys }
        var polys: [[Ring]] {
            lock.lock(); defer { lock.unlock() }
            if let cache { return cache }
            let v = Self.unpack(text); cache = v
            return v
        }
        static func unpack(_ s: String) -> [[Ring]] {
            s.split(separator: "|").map { poly in
                poly.split(separator: ";").map { ring in
                    var x = 0, y = 0, out: Ring = [], odd = false, held = 0
                    for n in ring.split(separator: ",") {
                        let v = Int(n) ?? 0
                        if odd { x += held; y += v; out.append([Double(x) / 10000, Double(y) / 10000]) } else { held = v }
                        odd.toggle()
                    }
                    return out
                }
            }
        }
    }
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
    /// County outlines, a file per state (Data/counties/XX.json).
    public let counties = ByState<[County]>("counties")
    public let places: [String: [Town]]
    enum CodingKeys: String, CodingKey { case order, states, places }
}

/// Data kept a file per state (Data/<kind>/XX.json) and read the first time that state is asked
/// for. A spot only ever needs its own state and the ones it borders, and the widget has little
/// memory to spare: it must not hold forty states of outlines to show one time. Walking the whole
/// thing (`for (st, v) in …`) reads every file, which only a search index or a test should do.
public final class ByState<T: Decodable & Sendable>: Sequence, @unchecked Sendable {
    private let kind: String
    private let lock = NSLock()
    private var cache: [String: T?] = [:]
    init(_ kind: String) { self.kind = kind }

    /// The states that have a file.
    public private(set) lazy var codes: [String] = {
        (Bundle.module.urls(forResourcesWithExtension: "json", subdirectory: "Data/\(kind)") ?? [])
            .map { $0.deletingPathExtension().lastPathComponent }.sorted()
    }()

    public subscript(st: String) -> T? {
        lock.lock(); defer { lock.unlock() }
        if let hit = cache[st] { return hit }
        var v: T?
        if let url = Bundle.module.url(forResource: st, withExtension: "json", subdirectory: "Data/\(kind)") {
            let decoder = JSONDecoder(); decoder.userInfo[.outlines] = OutlineShelf()
            guard let data = try? Data(contentsOf: url), let d = try? decoder.decode(T.self, from: data)
            else { fatalError("HoursCore: bundled \(kind)/\(st).json malformed") }
            v = d
        }
        cache[st] = .some(v)
        return v
    }

    public func makeIterator() -> AnyIterator<(String, T)> {
        lock.lock(); let all = codes; lock.unlock()
        var i = all.makeIterator()
        return AnyIterator { while let st = i.next() { if let v = self[st] { return (st, v) } }; return nil }
    }
}

public struct ZoneLayer: Decodable, Sendable {
    /// A zone: its outline arrives packed (`p`) in the app's files, and plain (`polys`) in a test fixture.
    public struct Feature: Decodable, Sendable {
        public let name: String, at: [Double]
        private let packed: Region.PackedOutline
        public var polys: [[Ring]] { packed.polys }
        enum CodingKeys: String, CodingKey { case name, at, p, polys }
        public init(from d: Decoder) throws {
            let c = try d.container(keyedBy: CodingKeys.self)
            name = try c.decode(String.self, forKey: .name); at = try c.decode([Double].self, forKey: .at)
            if let p = try c.decodeIfPresent(Region.PackedOutline.self, forKey: .p) { packed = p }
            else { packed = Region.PackedOutline(polys: try c.decode([[Ring]].self, forKey: .polys)) }
        }
    }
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
    /// The outline arrives packed (`p`, as a county's does) and is unpacked the first time a point
    /// falls in the site's box: most of a state's land is never looked at.
    private let packed: Region.PackedOutline
    public var polys: [[Ring]] { packed.polys }
    public let bb: [Double]
    enum CodingKeys: String, CodingKey { case id, rule, name, county, unit, close, text, p, polys, bb, like }
    public init(from d: Decoder) throws {
        let c = try d.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id); rule = try c.decode(String.self, forKey: .rule); name = try c.decode(String.self, forKey: .name)
        county = try c.decodeIfPresent(String.self, forKey: .county); unit = try c.decodeIfPresent(String.self, forKey: .unit)
        close = try c.decodeIfPresent(Int.self, forKey: .close); text = try c.decodeIfPresent(String.self, forKey: .text)
        bb = try c.decode([Double].self, forKey: .bb)
        // land under several rules is one outline under several records: the file writes the outline
        // once, and a later record names the first with `like` (tools/gen-data.mjs)
        let shelf = d.userInfo[.outlines] as? OutlineShelf
        if let like = try c.decodeIfPresent(String.self, forKey: .like) {
            guard let o = shelf?.byId[like] else {
                throw DecodingError.dataCorruptedError(forKey: .like, in: c, debugDescription: "site \(id): no outline named \(like) before it")
            }
            packed = o
        } else if let p = try c.decodeIfPresent(Region.PackedOutline.self, forKey: .p) { packed = p }
        else { packed = Region.PackedOutline(polys: try c.decode([[Ring]].self, forKey: .polys)) }
        shelf?.byId[id] = packed
    }
}

/// The outlines read so far from the file being decoded, by site id.
final class OutlineShelf: @unchecked Sendable { var byId: [String: Region.PackedOutline] = [:] }
extension CodingUserInfoKey { static let outlines = CodingUserInfoKey(rawValue: "HoursCore.outlines")! }

public enum Rulebook {
    struct File: Decodable { let order: [String]; let states: [String: StateRules]; let nextOrder: [String]?; let next: [String: StateRules]? }
    static let file: File = Bundled.json("states", as: File.self)
    /// WI, MN, ND, IL, MI, IA, SD, IN, OH, MO, NE, KY, PA.
    public static let order: [String] = file.order + (preview ? nextOrder : [])
    public static let states: [String: StateRules] = coded(file.states).merging(preview ? next : [:]) { live, _ in live }
    /// A debug build launched with -next offers the drafted states too, to look at them before they go live.
    static let preview: Bool = {
        #if DEBUG
        return CommandLine.arguments.contains("-next")
        #else
        return false
        #endif
    }()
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
    /// Official zone layers, a file per state (Data/zones/XX.json).
    public static let zones = ByState<[ZoneLayer]>("zones")
    /// Land with its own hours, a file per state (Data/sites/XX.json).
    public static let sites = ByState<[Site]>("sites")
    public static let tribal: TribalLand = Bundled.json("tribal", as: TribalLand.self)

    public static func state(_ code: String?) -> StateRules? { code.flatMap { states[$0] } }

    /// A county as a hunter there calls it: "Wake Co.", "Caddo Parish" in Louisiana; Alaska's boroughs
    /// and census areas and Virginia's independent cities ("Richmond city") go by their names alone.
    public static func countyLabel(_ name: String, in st: String?) -> String {
        if st == "LA" { return name + " Parish" }
        if st == "AK" || name.hasSuffix(" city") { return name }
        return name + " Co."
    }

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
    func adjust(_ ymd: YMD, county: String? = nil, answer: String? = nil, zones: [Locator.ZoneHit]? = nil) -> Adjust? {
        let k = dayKey(ymd)
        guard !adjust.isEmpty else { return nil }
        let known = regs?.holds(k) ?? true, dow = ymd.weekday
        return adjust.first { (known || $0.standing) && $0.holds(k, weekday: dow, county: county, answer: answer, zones: zones) }
    }

    /// What is told on a day: every `tell` entry that holds there, in order.
    /// Nothing outside the regulation year.
    func told(_ ymd: YMD, county: String?, zones: [Locator.ZoneHit]?) -> String? {
        guard !tell.isEmpty else { return nil }
        let k = dayKey(ymd)
        guard regs?.holds(k) ?? true else { return nil }
        let dow = ymd.weekday
        let said = tell.filter { $0.holds(k, weekday: dow, county: county, zones: zones) }.compactMap(\.why)
        return said.isEmpty ? nil : said.joined(separator: " ")
    }
    /// A day's words: what is told first, then the override's reason.
    static func words(_ told: String?, _ why: String?) -> String? {
        guard let told else { return why }
        return why.map { told + " " + $0 } ?? told
    }

    /// Is the date inside this rule's season? nil when the rule has no season
    /// dates, and nil outside the regulation year: another year's dates aren't
    /// known, which is not the same as closed.
    ///
    /// A rule whose seasons differ by place (`seasonBy`) needs the place: the
    /// county and the official zones at the point. Without one that an entry
    /// holds at, no season is claimed.
    public func inSeason(_ ymd: YMD, county: String? = nil, zones: [Locator.ZoneHit]? = nil) -> Bool? {
        guard let season = season(county: county, zones: zones) else { return nil }
        let k = dayKey(ymd)
        guard regs?.holds(k) ?? true else { return nil }
        return season.contains { k >= $0[0] && k <= $0[1] }
    }
    /// Does anything in this rule depend on an official zone?
    var usesZones: Bool { (adjust ?? []).contains { $0.zone != nil || $0.exceptZone != nil } || tell.contains { $0.zone != nil || $0.exceptZone != nil } || (seasonBy ?? []).contains { $0.zone != nil || $0.exceptZone != nil } }
    /// The season windows at a place: the rule's one season, or the first `seasonBy` entry that holds there.
    func season(county: String?, zones: [Locator.ZoneHit]?) -> [[Int]]? {
        guard let seasonBy else { return season }
        let known = county != nil || zones != nil
        for e in seasonBy {
            if e.placed && !known { continue }
            if Place.holds(counties: e.counties, exceptCounties: e.exceptCounties, zone: e.zone, exceptZone: e.exceptZone, county: county, zones: zones) { return e.season }
        }
        return nil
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
    public internal(set) var openMin: Int, closeMin: Int
    public internal(set) var open: Date, close: Date
    /// A clock time, not the sun (an opener, a 2 p.m. close).
    public internal(set) var fixedOpen: Bool, fixedClose: Bool
    /// Why today differs from the usual rule. May hold <b>.
    public internal(set) var why: String?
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
    /// A stretch in the middle of the day that is shut (North Carolina's Sunday-morning
    /// firearms closure), in minutes after Central midnight like `openMin`.
    public var gap: Gap?
    public struct Gap: Equatable, Sendable {
        public let fromMin: Int, toMin: Int
        public let from: Date, to: Date
    }
    /// The day's sunrise and sunset as the state's method reads them (sun-method states only).
    var riseMin: Int?, setMin: Int?
    /// Unified table details (`method == .table`): display label, reference name (on fallback), and whether stricter-of-two applied.
    public var tableLabel: String?
    public var refName: String?
    public var stricter = false

    /// What a rule comes to on a day at a place.
    public enum Day: Sendable {
        /// A window. A shut day is one too (`closed`), its times for reference only.
        case hours(LegalHours)
        /// No shooting hours for this game. `closed`: shut today all the same; `why` may hold <b>.
        case none(closed: Bool, why: String?, say: Bool, answer: StateRules.Answer?)
        /// The sun does not rise (`night`) or set (`day`) here today and the rule needs it:
        /// no times. A day with no sunrise is `closed`.
        case noSun(Sun.Polar, closed: Bool, why: String?, say: Bool, answer: StateRules.Answer?)

        public var hours: LegalHours? { if case .hours(let h) = self { return h }; return nil }
    }

    public static func == (a: LegalHours, b: LegalHours) -> Bool {
        a.date == b.date && a.state == b.state && a.rule.id == b.rule.id && a.open == b.open && a.close == b.close && a.closed == b.closed && a.answer == b.answer
    }

    /// Legal time in the day, less any stretch shut through the middle.
    public var length: TimeInterval { close.timeIntervalSince(open) - (splits ? gap!.to.timeIntervalSince(gap!.from) : 0) }
    /// Does a shut stretch cut this window in two?
    public var splits: Bool { gap.map { !closed && $0.from > open && $0.to < close } ?? false }
    /// The windows to count through: the day itself, or its two halves on a day shut through
    /// the middle (North Carolina's Sunday mornings). Each half is a window of its own, so a
    /// countdown runs to the shut stretch and then to the reopening.
    public var segments: [LegalHours] {
        guard splits, let g = gap else { return [self] }
        var a = self, b = self
        a.close = g.from; a.closeMin = g.fromMin; a.fixedClose = true
        b.open = g.to; b.openMin = g.toMin; b.fixedOpen = true
        return [a, b]
    }
    public var isDST: Bool { Central.isDST(at: Central.toDate(date, minutes: 720)) }
    /// The clock these hours are read on.
    public var clockZone: ClockZone { ClockZone.allCases.first { $0.timeZone == tz } ?? .CT }
    /// "CT" / "ET" / "MT".
    public var tzAbbrev: String { clockZone.rawValue }

    /// Legal hours for rule `rule` of state `st` at (lat, lon) on ymd. nil for
    /// a no-hours rule, or Michigan without a county.
    public static func make(_ st: StateRules, _ rule: HuntRule, _ ymd: YMD, lat: Double, lon: Double,
                            area: Area, county: String?, splitClock: ClockZone? = nil, choices: [String: String]? = nil,
                            zones: [Locator.ZoneHit]? = nil) -> LegalHours? {
        day(st, rule, ymd, lat: lat, lon: lon, area: area, county: county, splitClock: splitClock, choices: choices, zones: zones)?.hours
    }

    /// The whole answer for a day: a window, no hours for this game (shut or not), or no
    /// sun to measure from. nil only for Michigan without a county. `zones` are the
    /// official zones at the point (`Locator.zones`), for rules that hold inside one.
    public static func day(_ st: StateRules, _ rule: HuntRule, _ ymd: YMD, lat: Double, lon: Double,
                           area: Area, county: String?, splitClock: ClockZone? = nil, choices: [String: String]? = nil,
                           zones: [Locator.ZoneHit]? = nil) -> Day? {
        let tabled = st.method == .wi || st.method == .mitable
        if rule.none {
            // a no-hours rule's dated days: shut, or given a window for the day, which the sun path works out
            let np = st.answer(for: rule, given: choices)
            let na = rule.adjust(ymd, county: county, answer: np?.value, zones: zones)
            if tabled || na == nil || (na?.open == nil && na?.close == nil) {
                let closed = na?.closed ?? false
                let told = closed ? nil : rule.told(ymd, county: county, zones: zones)
                return .none(closed: closed, why: HuntRule.words(told, na?.why), say: closed || na?.why != nil || told != nil, answer: np)
            }
        }
        // Wisconsin's table rules ask nothing and take no county; Michigan's table path applies no overrides (as the web page's does not)
        let answer = tabled ? nil : st.answer(for: rule, given: choices)
        let adj = st.method == .mitable ? nil : st.method == .wi ? rule.adjust(ymd) : rule.adjust(ymd, county: county, answer: answer?.value, zones: zones)
        let closed = adj?.closed ?? false
        let told = closed ? nil : rule.told(ymd, county: county, zones: zones)
        let say = (adj.map { ($0.closed ?? false) || $0.open != nil || $0.close != nil || (st.method != .wi && ($0.gap != nil || $0.when != nil || $0.tableOff != nil)) } ?? false) || told != nil
        var polar: Sun.Polar?
        guard var h = base(st, rule, ymd, lat: lat, lon: lon, area: area, county: county, splitClock: splitClock, adj: adj, answer: answer?.value, zones: zones, polar: &polar) else {
            if let polar { return .noSun(polar, closed: polar == .night || closed, why: HuntRule.words(told, adj?.why), say: say, answer: answer) }
            return nil
        }
        h.closed = closed
        h.say = say
        h.why = HuntRule.words(told, h.why)
        h.answer = answer
        return .hours(h)
    }

    /// `polar` comes back set, with no hours, when the day's rule needs a sun that does not rise or set.
    private static func base(_ st: StateRules, _ rule: HuntRule, _ ymd: YMD, lat: Double, lon: Double,
                             area: Area, county: String?, splitClock: ClockZone?, adj: Adjust?, answer: String?, zones: [Locator.ZoneHit]?, polar: inout Sun.Polar?) -> LegalHours? {
        let sun = Sun.times(ymd, lat: lat, lon: lon)
        let reg = st.regs.standing(ymd), zone = st.clockZone(county: county, lat: lat, lon: lon, zones: zones)
        if let T = st.tableSpec(for: rule) {
            return tableBase(st, rule, T, ymd, lat: lat, lon: lon, county: county, splitClock: splitClock, adj: adj, answer: answer, zones: zones, sun: sun, reg: reg, zone: zone, polar: &polar)
        }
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
                om = rule.open!.minutes(rise: rise, set: set, zone: zone, on: ymd); cm = rule.close!.minutes(rise: rise, set: set, zone: zone, on: ymd); src = .local
            }
            return LegalHours(date: ymd, state: st.code, rule: rule, method: .mitable, source: src,
                              openMin: om, closeMin: cm,
                              open: Central.toDate(ymd, minutes: om), close: Central.toDate(ymd, minutes: cm),
                              fixedOpen: false, fixedClose: false, why: nil, site: rule.site, reg: reg,
                              wi: nil, miZone: z.id, miZoneMinutes: z.minutes, corr: 0, county: county,
                              tz: st.displayZone(county: county, split: splitClock, zones: zones), localSun: sun,
                              localOpen: sun.sunrise?.addingTimeInterval(Double(rule.open?.off ?? 0) * 60),
                              localClose: sun.sunset?.addingTimeInterval(Double(rule.close?.off ?? 0) * 60))
        case .bismarck, .local, .meridian, .table:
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
                // counted from this day's midnight, so an Alaska or Hawaii sunset past Central midnight does not wrap
                rise = sun.sunrise.map { Central.minutes(on: ymd, $0) } ?? 0; set = sun.sunset.map { Central.minutes(on: ymd, $0) } ?? 0
                src = .local
            }
            // a no-hours rule given a window for the day runs midnight to midnight where the entry is silent
            let o = adj?.open ?? rule.open ?? Bound(clock: 0), c = adj?.close ?? rule.close ?? Bound(clock: 1440)
            let gap = (adj?.gap).flatMap { $0.count == 2 ? $0 : nil }
            if src == .local, let p = sun.polar, o.sun != nil || c.sun != nil || (gap?.contains { $0.sun != nil } ?? false) {
                polar = p
                return nil
            }
            let om = o.minutes(rise: rise, set: set, zone: zone, on: ymd), cm = c.minutes(rise: rise, set: set, zone: zone, on: ymd)
            let lob = rule.open ?? o, lcb = rule.close ?? c
            let lo = lob.clock != nil ? 0 : (lob.off ?? 0)
            let lc = lcb.clock != nil ? 0 : (lcb.off ?? 0)
            var h = LegalHours(date: ymd, state: st.code, rule: rule, method: st.method == .table ? .local : st.method, source: src,
                              openMin: om, closeMin: cm,
                              open: Central.toDate(ymd, minutes: om), close: Central.toDate(ymd, minutes: cm),
                              fixedOpen: o.clock != nil, fixedClose: c.clock != nil, why: adj?.why, site: rule.site, reg: reg,
                              wi: nil, miZone: nil, miZoneMinutes: 0, corr: corr, county: county,
                              tz: st.displayZone(county: county, split: splitClock, lat: lat, lon: lon, zones: zones),
                              localSun: sun,
                              localOpen: sun.sunrise?.addingTimeInterval(Double(lo) * 60),
                              localClose: sun.sunset?.addingTimeInterval(Double(lc) * 60))
            if let gap {
                let a = gap[0].minutes(rise: rise, set: set, zone: zone, on: ymd), b = gap[1].minutes(rise: rise, set: set, zone: zone, on: ymd)
                h.gap = Gap(fromMin: a, toMin: b, from: Central.toDate(ymd, minutes: a), to: Central.toDate(ymd, minutes: b))
            }
            h.riseMin = rise; h.setMin = set
            return h
        }
    }

    private static func tableBase(_ st: StateRules, _ rule: HuntRule, _ T: StateRules.TableSpec, _ ymd: YMD,
                                  lat: Double, lon: Double, county: String?, splitClock: ClockZone?,
                                  adj: Adjust?, answer: String?, zones: [Locator.ZoneHit]?,
                                  sun: Sun.Times, reg: Regs.Standing, zone: ClockZone, polar: inout Sun.Polar?) -> LegalHours? {
        let k = dayKey(ymd)
        let sel = T.select(lat: lat, lon: lon, county: county, zones: zones, answer: answer)
        let col = sel.col
        var corr = sel.corr
        let row = col?.row(ymd, key: k)
        let o = adj?.open ?? rule.open ?? Bound(clock: 0), c = adj?.close ?? rule.close ?? Bound(clock: 1440)
        let gap = (adj?.gap).flatMap { $0.count == 2 ? $0 : nil }
        let localRise = sun.sunrise.map { Central.minutes(on: ymd, $0) }
        let localSet = sun.sunset.map { Central.minutes(on: ymd, $0) }
        let tableLabel = T.label + (sel.label.map { " (\($0))" } ?? "")
        let combine = row != nil ? T.combineFor(col, key: k) : nil

        var om = 0, cm = 0, src: Source = .local, refName: String? = nil
        var riseMin: Int? = nil, setMin: Int? = nil
        var fixedOpen = false, fixedClose = false, stricter = false
        var gapVal: Gap? = nil

        if let row {
            src = .table
            let colTz = col?.tz ?? T.tz ?? st.tz
            let shift = colTz.shift(on: ymd)
            let tA = row.0 + corr - shift, tB = row.1 + corr - shift
            if T.kind == "hours" {
                let dOpen = (rule.tableOff?[0] ?? 0) + (adj?.tableOff?[0] ?? 0)
                let dClose = (rule.tableOff?[1] ?? 0) + (adj?.tableOff?[1] ?? 0)
                om = adj?.open.map { $0.minutes(rise: localRise ?? 0, set: localSet ?? 0, zone: zone, on: ymd) } ?? (tA + dOpen)
                cm = adj?.close.map { $0.minutes(rise: localRise ?? 0, set: localSet ?? 0, zone: zone, on: ymd) } ?? (tB + dClose)
                fixedOpen = adj?.open?.clock != nil
                fixedClose = adj?.close?.clock != nil
                if let combine, sun.polar == nil, let lr = localRise, let ls = localSet {
                    stricter = true
                    if combine == "stricter", !fixedOpen, let ro = rule.open, ro.clock == nil {
                        om = max(om, ro.minutes(rise: lr, set: ls, zone: zone, on: ymd))
                    }
                    if (combine == "stricter" || combine == "stricterClose"), !fixedClose, let rc = rule.close, rc.clock == nil {
                        cm = min(cm, rc.minutes(rise: lr, set: ls, zone: zone, on: ymd))
                    }
                }
                riseMin = localRise; setMin = localSet
                if let gap {
                    let a = gap[0].minutes(rise: localRise ?? 0, set: localSet ?? 0, zone: zone, on: ymd)
                    let b = gap[1].minutes(rise: localRise ?? 0, set: localSet ?? 0, zone: zone, on: ymd)
                    gapVal = Gap(fromMin: a, toMin: b, from: Central.toDate(ymd, minutes: a), to: Central.toDate(ymd, minutes: b))
                }
            } else {
                let rise = tA, set = tB
                om = o.minutes(rise: rise, set: set, zone: zone, on: ymd)
                cm = c.minutes(rise: rise, set: set, zone: zone, on: ymd)
                fixedOpen = o.clock != nil; fixedClose = c.clock != nil
                if let combine, sun.polar == nil, let lr = localRise, let ls = localSet {
                    stricter = true
                    if combine == "stricter", !fixedOpen { om = max(om, o.minutes(rise: lr, set: ls, zone: zone, on: ymd)) }
                    if (combine == "stricter" || combine == "stricterClose"), !fixedClose { cm = min(cm, c.minutes(rise: lr, set: ls, zone: zone, on: ymd)) }
                    riseMin = combine == "stricter" ? max(rise, lr) : rise
                    setMin = min(set, ls)
                } else {
                    riseMin = rise; setMin = set
                }
                if let gap {
                    let a = gap[0].minutes(rise: riseMin ?? 0, set: setMin ?? 0, zone: zone, on: ymd)
                    let b = gap[1].minutes(rise: riseMin ?? 0, set: setMin ?? 0, zone: zone, on: ymd)
                    gapVal = Gap(fromMin: a, toMin: b, from: Central.toDate(ymd, minutes: a), to: Central.toDate(ymd, minutes: b))
                }
            }
        } else if T.outside == "reference", let ref = col?.ref ?? T.ref {
            refName = ref.name
            let rs = Sun.times(ymd, lat: ref.lat, lon: ref.lon)
            let rRise = (rs.sunrise.map { Central.minutes(on: ymd, $0) } ?? 0) + corr
            let rSet = (rs.sunset.map { Central.minutes(on: ymd, $0) } ?? 0) + corr
            src = .reference
            om = o.minutes(rise: rRise, set: rSet, zone: zone, on: ymd)
            cm = c.minutes(rise: rRise, set: rSet, zone: zone, on: ymd)
            fixedOpen = o.clock != nil; fixedClose = c.clock != nil
            riseMin = rRise; setMin = rSet
            if let gap {
                let a = gap[0].minutes(rise: rRise, set: rSet, zone: zone, on: ymd)
                let b = gap[1].minutes(rise: rRise, set: rSet, zone: zone, on: ymd)
                gapVal = Gap(fromMin: a, toMin: b, from: Central.toDate(ymd, minutes: a), to: Central.toDate(ymd, minutes: b))
            }
        } else {
            src = .local; corr = 0
            if let p = sun.polar, o.sun != nil || c.sun != nil || (gap?.contains { $0.sun != nil } ?? false) {
                polar = p
                return nil
            }
            let lr = localRise ?? 0, ls = localSet ?? 0
            om = o.minutes(rise: lr, set: ls, zone: zone, on: ymd)
            cm = c.minutes(rise: lr, set: ls, zone: zone, on: ymd)
            fixedOpen = o.clock != nil; fixedClose = c.clock != nil
            riseMin = localRise; setMin = localSet
            if let gap {
                let a = gap[0].minutes(rise: lr, set: ls, zone: zone, on: ymd)
                let b = gap[1].minutes(rise: lr, set: ls, zone: zone, on: ymd)
                gapVal = Gap(fromMin: a, toMin: b, from: Central.toDate(ymd, minutes: a), to: Central.toDate(ymd, minutes: b))
            }
        }

        let lob = rule.open ?? o, lcb = rule.close ?? c
        let lo = lob.clock != nil ? 0 : (lob.off ?? 0)
        let lc = lcb.clock != nil ? 0 : (lcb.off ?? 0)
        var h = LegalHours(date: ymd, state: st.code, rule: rule, method: .table, source: src,
                           openMin: om, closeMin: cm,
                           open: Central.toDate(ymd, minutes: om), close: Central.toDate(ymd, minutes: cm),
                           fixedOpen: fixedOpen, fixedClose: fixedClose, why: adj?.why, site: rule.site, reg: reg,
                           wi: nil, miZone: nil, miZoneMinutes: 0, corr: corr, county: county,
                           tz: st.displayZone(county: county, split: splitClock, lat: lat, lon: lon, zones: zones),
                           localSun: sun,
                           localOpen: sun.sunrise?.addingTimeInterval(Double(lo) * 60),
                           localClose: sun.sunset?.addingTimeInterval(Double(lc) * 60))
        h.gap = gapVal
        h.riseMin = riseMin; h.setMin = setMin
        h.tableLabel = tableLabel; h.refName = refName; h.stricter = stricter
        return h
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

    /// Squared distance from a point to the nearest edge of the outer rings of `polys`, in degrees
    /// with longitude scaled by cos(lat). Edges, not corners: a surveyed county line is one straight
    /// edge many kilometres long. The web engine's edgeD2, operation for operation.
    static func edgeD2(lat: Double, lon: Double, _ polys: [[Ring]], cosLat c: Double) -> Double {
        var best = Double.infinity
        for p in polys {
            guard let ring = p.first, !ring.isEmpty else { continue }
            var ax = (ring[0][0] - lon) * c, ay = ring[0][1] - lat
            for i in 1..<max(1, ring.count) {
                let bx = (ring[i][0] - lon) * c, by = ring[i][1] - lat
                let vx = bx - ax, vy = by - ay, L = vx * vx + vy * vy
                var t = L > 0 ? -(ax * vx + ay * vy) / L : 0
                if t < 0 { t = 0 } else if t > 1 { t = 1 }
                let dx = ax + t * vx, dy = ay + t * vy, d = dx * dx + dy * dy
                if d < best { best = d }
                ax = bx; ay = by
            }
        }
        return best
    }
    /// Is this outline nearer than `best`? Updates `best` when it is.
    static func nearest(lat: Double, lon: Double, _ polys: [[Ring]], _ best: inout Double) -> Bool {
        let d = edgeD2(lat: lat, lon: lon, polys, cosLat: cos(lat * Sun.rad))
        if d < best { best = d; return true }
        return false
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
        return res + zones(layers: Rulebook.zones[st] ?? [], lat: lat, lon: lon)
    }
    /// The tribal land a point is inside, by name; where two overlap (Hopi inside Navajo) the smaller.
    public static func tribal(lat: Double, lon: Double) -> String? {
        var best: String?, size = Double.infinity
        for a in Rulebook.tribal.areas {
            let b = a.bb
            guard lon >= b[0], lon <= b[2], lat >= b[1], lat <= b[3] else { continue }
            let s = (b[2] - b[0]) * (b[3] - b[1])
            guard s < size, inPolys(lon: lon, lat: lat, a.polys) else { continue }
            best = a.name; size = s
        }
        return best
    }
    /// The feature of each layer that holds the point.
    static func zones(layers: [ZoneLayer], lat: Double, lon: Double) -> [ZoneHit] {
        layers.compactMap { l in
            l.features.first(where: { inPolys(lon: lon, lat: lat, $0.polys) }).map { ZoneHit(layer: l.id, label: l.label, unit: l.unit, name: $0.name) }
        }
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
        /// Does the land's rule hold on this day? False when it skips the day (the
        /// land keeps statewide hours); nil when the rule names a time for the
        /// season, not the day (older sites), or the date is outside the regulation
        /// year (which days isn't known).
        public let today: Bool?
        /// Not a hunt day there for this game.
        public let closed: Bool
        /// The land's own opening and closing time that day, in minutes after Central
        /// midnight like `LegalHours.openMin`; nil where it sets none. (An older site's
        /// `closeMin` is its own number and is not for display.)
        public let openMin: Int?, closeMin: Int?
        /// The answer this rule was shown for, when it holds for one answer only.
        public let answer: StateRules.Answer?
        /// Said on the land today (a youth-only day on one area): every told
        /// entry that holds, in order; empty on other days and on a closed one.
        /// The times and `closed` are as on any other day. May hold <b>.
        public let tell: [String]
        /// The land sets its own season dates for this game and they have not been read
        /// (an `ownDates` rule, or a dated one whose windows all miss the regulation year).
        public let ownDates: Bool
    }

    /// The fixed sentence on land whose dated windows all miss the regulation year (web: STALE_TEXT).
    public static let staleText = "it hunts on its own season dates, and this season\u{2019}s have not been read; check its page before you go"

    /// The season claim at a spot (web: seasonClaim): the statewide `inSeason`, unless land
    /// the hunter stands on decides it.
    public struct SeasonClaim: Equatable, Sendable {
        /// true in season, false out, nil no season claimed.
        public let inSeason: Bool?
        /// The land that decided it; nil when the claim is the state's.
        public let site: SiteHit?
        /// The land's sentence when the land decided it. May hold <b>.
        public var text: String? { site?.text }
    }

    /// The season claim at a spot for a rule on a date. In this order: a hit from land that
    /// sets its own dates (`ownDates`, or windows all in another year) claims no season, by
    /// that land; a hit from a `windows` + `shutOutside` rule, open today inside one of its
    /// windows, claims in season, by that land, whatever the statewide season says; anything
    /// else is the statewide answer (a site shut today shows its closure line, the claim stays
    /// the state's). The first hit in the land list decides within each kind. Outside the
    /// regulation year it is the statewide answer. Arguments as `sites`.
    public static func seasonClaim(_ st: String, rule: String, _ ymd: YMD, lat: Double, lon: Double,
                                   county: String? = nil, zones: [ZoneHit]? = nil, choices: [String: String]? = nil) -> SeasonClaim? {
        guard let S = Rulebook.states[st] else { return nil }
        return seasonClaim(S, Rulebook.sites[st] ?? [], rule: rule, ymd, lat: lat, lon: lon, county: county, zones: zones, choices: choices)
    }

    static func seasonClaim(_ S: StateRules, _ list: [Site], rule: String, _ ymd: YMD, lat: Double, lon: Double,
                            county: String? = nil, zones: [ZoneHit]? = nil, choices: [String: String]? = nil) -> SeasonClaim {
        let state = SeasonClaim(inSeason: S.rule(rule).inSeason(ymd, county: county, zones: zones), site: nil)
        let k = dayKey(ymd)
        guard S.regs.holds(k) else { return state }
        let found = siteHits(S, list, rule: rule, ymd, lat: lat, lon: lon, county: county, zones: zones, choices: choices)
        if let h = found.first(where: { $0.hit.ownDates }) { return SeasonClaim(inSeason: nil, site: h.hit) }
        for (hit, sr) in found where !hit.closed && (sr.shutOutside ?? false) && (sr.claims ?? false) {
            if let w = sr.windows, w.contains(where: { k >= $0[0] && k <= $0[1] }) { return SeasonClaim(inSeason: true, site: hit) }
        }
        return state
    }

    /// A dated rule none of whose windows touches the regulation year: its dates were not read for this season.
    static func staleWindows(_ sr: StateRules.SiteRule, _ g: Regs) -> Bool {
        guard let w = sr.windows, !w.isEmpty else { return false }
        return !w.contains { $0[0] <= g.through && $0[1] >= g.from }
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

    /// Land at this point with its own hours for this rule on this date: warnings beside
    /// the headline time, never the headline itself. Pass the county, the official zones
    /// and the hunter's answers as for `LegalHours.day`. The web engine's sitesAt.
    public static func sites(_ st: String, rule: String, _ ymd: YMD, lat: Double, lon: Double,
                             county: String? = nil, zones: [ZoneHit]? = nil, choices: [String: String]? = nil) -> [SiteHit] {
        guard let S = Rulebook.states[st], let list = Rulebook.sites[st] else { return [] }
        return sites(S, list, rule: rule, ymd, lat: lat, lon: lon, county: county, zones: zones, choices: choices)
    }

    static func sites(_ S: StateRules, _ list: [Site], rule: String, _ ymd: YMD, lat: Double, lon: Double,
                      county: String? = nil, zones: [ZoneHit]? = nil, choices: [String: String]? = nil) -> [SiteHit] {
        siteHits(S, list, rule: rule, ymd, lat: lat, lon: lon, county: county, zones: zones, choices: choices).map(\.hit)
    }

    /// `sites`, with the site rule behind each hit.
    static func siteHits(_ S: StateRules, _ list: [Site], rule: String, _ ymd: YMD, lat: Double, lon: Double,
                         county: String? = nil, zones: [ZoneHit]? = nil, choices: [String: String]? = nil) -> [(hit: SiteHit, sr: StateRules.SiteRule)] {
        let k = dayKey(ymd), dow = ymd.weekday, known = S.regs.holds(k)
        let zone = S.clockZone(county: county, lat: lat, lon: lon, zones: zones)
        var sunAt: (Int, Int)??
        func at(_ b: Bound) -> Int? {
            if let clock = b.clock { return clock - (b.tz ?? zone).shift(on: ymd) }
            if sunAt == nil {
                let day = LegalHours.day(S, S.rule(rule), ymd, lat: lat, lon: lon, area: .south, county: county, choices: choices, zones: zones)
                if let h = day?.hours, let rise = h.riseMin, let set = h.setMin { sunAt = .some((rise, set)) }
                else if S.rule(rule).none, let day, { if case .noSun = day { return false }; return true }() {
                    // game with no hours of its own has no window to borrow the sun from: read it at the spot
                    let sn = Sun.times(ymd, lat: lat, lon: lon)
                    if sn.polar == nil, let r = sn.sunrise, let s = sn.sunset { sunAt = .some((Central.minutes(on: ymd, r), Central.minutes(on: ymd, s))) }
                    else { sunAt = .some(nil) }
                } else { sunAt = .some(nil) }
            }
            guard let (rise, set) = sunAt ?? nil else { return nil }
            return (b.sun == "rise" ? rise : set) + (b.off ?? 0)
        }
        var res: [(hit: SiteHit, sr: StateRules.SiteRule)] = []
        for s in list {
            guard let sr = S.siteRules[s.rule], sr.rules.contains(rule) else { continue }
            // last year's dates on land shut outside them: not shut, its dates not known (web: staleWindows)
            let stale = known && (sr.shutOutside ?? false) && staleWindows(sr, S.regs)
            let ownDates = (sr.ownDates ?? false) || stale
            // a dated rule outside its regulation year still shows: the land keeps its own hours
            let outside = !stale && known && (sr.windows.map { !$0.contains(where: { k >= $0[0] && k <= $0[1] }) } ?? false)
            if outside && !(sr.shutOutside ?? false) { continue }
            var pick: StateRules.Answer?
            if let when = sr.when {
                pick = S.answer(to: sr.choice, given: choices)
                if pick?.value != when { continue }
            }
            let b = s.bb
            guard lon >= b[0], lon <= b[2], lat >= b[1], lat <= b[3], inPolys(lon: lon, lat: lat, s.polys) else { continue }
            let text = stale ? Locator.staleText : s.text ?? sr.text ?? ""
            if sr.own ?? false {
                res.append((SiteHit(id: s.id, name: s.name, county: s.county, unit: s.unit, text: text, today: nil, closed: false, openMin: nil, closeMin: s.close, answer: pick,
                                    tell: known && !outside && !stale ? sr.told(k, weekday: dow) : [], ownDates: ownDates), sr))
                continue
            }
            var a: Adjust?, off = false, closed = false, today: Bool?, told: [String] = []
            if outside { closed = true; today = true }
            else if known && !stale {
                a = sr.adjust?.first { $0.onDay(k, weekday: dow) }
                off = (a?.off ?? false) || ((sr.weekdays ?? false) && (dow == 0 || dow == 6)) || (sr.days.map { !$0.contains(dow) } ?? false) || (sr.except ?? []).contains(k)
                let parityClosed = sr.parity.map { (ymd.d % 2 == 1) != ($0 == "odd") } ?? false
                closed = !off && (a != nil ? (a?.closed ?? false) : ((sr.huntDays.map { !$0.contains(dow) } ?? false) || parityClosed))
                today = !off
                if !closed { told = sr.told(k, weekday: dow) }
            }
            var om: Int?, cm: Int?
            if !off && !closed {
                if let o = a?.open ?? sr.open { om = at(o) }
                if let c = a?.close ?? sr.close { cm = at(c) }
                else if let c = s.close { cm = c - zone.shift(on: ymd) } // an older site's own clock time
            }
            res.append((SiteHit(id: s.id, name: s.name, county: s.county, unit: s.unit, text: text, today: today, closed: closed, openMin: om, closeMin: cm, answer: pick, tell: told, ownDates: ownDates), sr))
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
