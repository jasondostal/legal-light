import XCTest
@testable import HoursCore

/// The rule shapes added for the fifty-state build, on a made-up state
/// ("Shapeland", on Alaska's ground) that uses every one of them: zone-scoped
/// days and closes, seasons by place, a midday gap, dated days on a no-hours
/// rule, a midnight close, days with no sunrise, a clock line that follows no
/// county, and land rules with hunt days and their own opening and closing
/// times. The rulebook, its land and zones, and the web engine's answer for
/// every case come from ducktyping's scripts/shooting-hours-shapes.mjs by way
/// of tools/gen-data.mjs (Fixtures/shapes-cases.json.z).
final class ShapesTests: XCTestCase {
    struct Cases: Decodable {
        struct Z: Decodable { let layer: String; let name: String }
        struct H: Decodable {
            let lat, lon: Double; let county: String?; let zones: [Z]; let rule: String; let ymd: YMD
            let choices: [String: String]?
            let method: String?; let source: String?; let corr: Int?; let stricter: Bool?; let tableLabel: String?
            let none: Bool; let noSun: String?; let closed: Bool; let say: Bool; let why: String?; let tz: String?
            let openMin: Int?, closeMin: Int?, open: Double?, close: Double?
            let gap: [Int]?
            let fixedOpen: Bool, fixedClose: Bool
            let inSeason: Bool?
            let answer: String?, assumed: Bool?
        }
        struct Hit: Decodable { let id: String; let today: Bool?; let closed: Bool; let openMin: Int?; let closeMin: Int?; let text: String?; let tell: [String]?; let ownDates: Bool? }
        /// The season claim at a spot: the value, and the land that decided it (nil: the state's).
        struct Claim: Decodable { let lat, lon: Double; let county: String?; let zones: [Z]; let rule: String; let ymd: YMD; let inSeason: Bool?; let site: String?; let text: String? }
        struct S: Decodable { let lat, lon: Double; let county: String?; let zones: [Z]; let rule: String; let ymd: YMD; let choices: [String: String]?; let hits: [Hit] }
        let state: StateRules; let land: [Site]; let layers: [ZoneLayer]
        let hours: [H]; let sites: [S]; let claims: [Claim]
    }
    static let C = HoursCoreTests.fixture("shapes-cases", Cases.self)
    static let ZZ: StateRules = { var s = C.state; s.code = "ZZ"; return s }()
    static func hits(_ z: [Cases.Z]) -> [Locator.ZoneHit] { z.map { Locator.ZoneHit(layer: $0.layer, label: "", unit: "", name: $0.name) } }

    func testEveryShapeMatchesTheWebEngine() {
        let st = Self.ZZ
        var bad = 0, seen = Set<String>()
        for c in Self.C.hours {
            let r = st.rule(c.rule), zones = Self.hits(c.zones)
            XCTAssertEqual(r.id, c.rule)
            // the layer lookup finds the zones the web page found
            let found = Locator.zones(layers: Self.C.layers, lat: c.lat, lon: c.lon).map { "\($0.layer):\($0.name)" }
            XCTAssertEqual(found, c.zones.map { "\($0.layer):\($0.name)" })
            let day = LegalHours.day(st, r, c.ymd, lat: c.lat, lon: c.lon, area: .south, county: c.county, choices: c.choices, zones: zones)
            var ok = r.inSeason(c.ymd, county: c.county, zones: zones) == c.inSeason
            switch day {
            case .hours(let h)?:
                seen.insert(h.method == .table ? (h.stricter ? "table-strict" : "table-\(h.source.rawValue)") : h.gap != nil ? "gap" : h.closed ? "closed" : "hours")
                ok = ok && !c.none && c.noSun == nil && h.openMin == c.openMin && h.closeMin == c.closeMin && h.open.ms == c.open && h.close.ms == c.close
                    && h.closed == c.closed && h.say == c.say && h.why == c.why && h.fixedOpen == c.fixedOpen && h.fixedClose == c.fixedClose
                    && h.tzAbbrev == c.tz && h.answer?.value == c.answer && h.answer?.assumed == c.assumed
                    && (c.method == nil || h.method.rawValue == c.method) && (c.source == nil || h.source.rawValue == c.source)
                    && (c.corr == nil || h.corr == c.corr) && (c.stricter == nil || h.stricter == c.stricter) && h.tableLabel == c.tableLabel
                    && h.gap.map { [$0.fromMin, $0.toMin] } == c.gap
                if let g = h.gap { ok = ok && g.from == Central.toDate(c.ymd, minutes: g.fromMin) && g.to == Central.toDate(c.ymd, minutes: g.toMin) }
            case .none(let closed, let why, let say, let ans)?:
                seen.insert(closed ? "none-closed" : "none")
                ok = ok && c.none && c.noSun == nil && closed == c.closed && why == c.why && say == c.say && ans?.value == c.answer && ans?.assumed == c.assumed
            case .noSun(let p, let closed, let why, let say, let ans)?:
                seen.insert("noSun-" + p.rawValue)
                ok = ok && c.noSun == p.rawValue && closed == c.closed && why == c.why && say == c.say && ans?.value == c.answer && ans?.assumed == c.assumed
            case nil: ok = false
            }
            // the older entry point: a window or nothing
            let old = LegalHours.make(st, r, c.ymd, lat: c.lat, lon: c.lon, area: .south, county: c.county, choices: c.choices, zones: zones)
            ok = ok && (old != nil) == (!c.none)
            if !ok { bad += 1; if bad < 12 { XCTFail("\(c.rule) \(c.ymd) @\(c.lat),\(c.lon) \(c.choices ?? [:]): web \(c.openMin ?? -1)-\(c.closeMin ?? -1) none=\(c.none) noSun=\(c.noSun ?? "-") closed=\(c.closed) gap=\(c.gap ?? []) vs \(String(describing: day))") } }
        }
        XCTAssertEqual(bad, 0, "of \(Self.C.hours.count)")
        XCTAssertGreaterThan(Self.C.hours.count, 5000)
        XCTAssertEqual(seen, ["hours", "closed", "gap", "none", "none-closed", "noSun-night", "noSun-day", "table-table", "table-reference", "table-local", "table-strict"], "the cases reach every kind of day")
    }

    func testLandRulesMatchTheWebEngine() {
        let st = Self.ZZ
        var bad = 0, n = 0, shut = 0, opens = 0, lifted = 0, told = 0
        for c in Self.C.sites {
            let got = Locator.sites(st, Self.C.land, rule: c.rule, c.ymd, lat: c.lat, lon: c.lon, county: c.county, zones: Self.hits(c.zones), choices: c.choices)
            n += got.count
            shut += got.filter(\.closed).count; opens += got.filter { $0.openMin != nil }.count; lifted += got.filter { $0.today == false }.count
            told += got.filter { !$0.tell.isEmpty }.count
            // a day told on the land: every sentence, in order
            let a = got.map { "\($0.id)/\(String(describing: $0.today))/\($0.closed)/\(String(describing: $0.openMin))/\(String(describing: $0.closeMin))/\($0.text)/\($0.tell)/\($0.ownDates)" }
            let b = c.hits.map { "\($0.id)/\(String(describing: $0.today))/\($0.closed)/\(String(describing: $0.openMin))/\(String(describing: $0.closeMin))/\($0.text ?? "")/\($0.tell ?? [])/\($0.ownDates ?? false)" }
            if a != b { bad += 1; if bad < 12 { XCTFail("land \(c.rule) \(c.ymd) @\(c.lat),\(c.lon): web \(b) vs \(a)") } }
        }
        XCTAssertEqual(bad, 0, "of \(Self.C.sites.count)")
        XCTAssertGreaterThan(n, 2000)
        XCTAssertGreaterThan(shut, 50); XCTAssertGreaterThan(opens, 50); XCTAssertGreaterThan(lifted, 50)
        XCTAssertGreaterThan(told, 5, "land told days replayed")
    }

    /// The season claim at a spot (web: seasonClaim): own-dates land claims none, a unit open
    /// in its own dates claims in season, anything else is the state's answer.
    func testSeasonClaimMatchesTheWebEngine() {
        let st = Self.ZZ
        var bad = 0, none = 0, unit = 0, stale = 0
        for c in Self.C.claims {
            let got = Locator.seasonClaim(st, Self.C.land, rule: c.rule, c.ymd, lat: c.lat, lon: c.lon, county: c.county, zones: Self.hits(c.zones))
            if got.site != nil { if got.inSeason == nil { none += 1 } else { unit += 1 } }
            if got.text == Locator.staleText { stale += 1 }
            if got.inSeason != c.inSeason || got.site?.id != c.site || got.text != c.text {
                bad += 1; if bad < 12 { XCTFail("claim \(c.rule) \(c.ymd) @\(c.lat),\(c.lon): web \(String(describing: c.inSeason)) by \(c.site ?? "state") vs \(String(describing: got.inSeason)) by \(got.site?.id ?? "state")") }
            }
        }
        XCTAssertEqual(bad, 0, "of \(Self.C.claims.count)")
        XCTAssertGreaterThan(Self.C.claims.count, 5000)
        XCTAssertGreaterThan(none, 50); XCTAssertGreaterThan(unit, 20); XCTAssertGreaterThan(stale, 50)
        // in plain words: St. Paul's youth weekend before the Oct. 1 opener, the own-dates land over it, just off it
        let yd = Locator.seasonClaim(st, Self.C.land, rule: "birds", YMD(2026, 9, 26), lat: 57.12, lon: -170.28, county: "Delta", zones: [])
        XCTAssertEqual(yd.inSeason, true); XCTAssertEqual(yd.site?.id, "early")
        XCTAssertEqual(st.rule("birds").inSeason(YMD(2026, 9, 26), county: "Delta", zones: []), false)
        let over = Locator.seasonClaim(st, Self.C.land, rule: "birds", YMD(2026, 9, 26), lat: 57.12, lon: -170.24, county: "Delta", zones: [])
        XCTAssertNil(over.inSeason); XCTAssertEqual(over.site?.id, "own"); XCTAssertTrue(over.site!.ownDates)
        let off = Locator.seasonClaim(st, Self.C.land, rule: "birds", YMD(2026, 9, 26), lat: 57.12, lon: -170.4, county: "Delta", zones: [])
        XCTAssertEqual(off.inSeason, false); XCTAssertNil(off.site)
        // last year's windows: the land is not shut, and says its dates are not read
        let sh = Locator.sites(st, Self.C.land, rule: "birds", YMD(2026, 10, 17), lat: 57.4, lon: -170.28, county: "Delta", zones: []).first { $0.id == "stale" }!
        XCTAssertFalse(sh.closed); XCTAssertTrue(sh.ownDates); XCTAssertNil(sh.today); XCTAssertEqual(sh.text, Locator.staleText)
    }

    /// In plain words, against the system's own time-zone database.
    /// The countdown through a day shut in the middle, a no-hours rule's one windowed day,
    /// and an evening that is already tomorrow on the Central clock.
    func testStatusThroughGapsAndLateEvenings() {
        let st = Self.ZZ
        let anc = TimeZone(identifier: "America/Anchorage")!
        func at(_ y: Int, _ m: Int, _ d: Int, _ h: Int, _ min: Int = 0) -> Date {
            var cal = Calendar(identifier: .gregorian); cal.timeZone = anc
            return cal.date(from: DateComponents(year: y, month: m, day: d, hour: h, minute: min))!
        }
        func today(_ now: Date) -> YMD {
            var cal = Calendar(identifier: .gregorian); cal.timeZone = anc
            let c = cal.dateComponents([.year, .month, .day], from: now)
            return YMD(c.year!, c.month!, c.day!)
        }
        func status(_ rule: String, _ now: Date) -> HoursStatus? {
            HoursStatus.at(now, today: today(now)) { LegalHours.make(st, st.rule(rule), $0, lat: 61.2, lon: -149.9, area: .south, county: "Alpha") }
        }
        // Sunday, Nov. 8, with a firearm in Anchorage: shut 9:30 a.m. to 12:30 p.m.
        let day = LegalHours.make(st, st.rule("gun"), YMD(2026, 11, 8), lat: 61.2, lon: -149.9, area: .south, county: "Alpha")!
        XCTAssertTrue(day.splits); XCTAssertEqual(day.segments.count, 2)
        XCTAssertEqual(day.length, day.close.timeIntervalSince(day.open) - 3 * 3600, accuracy: 1)
        XCTAssertEqual(day.segments[0].open, day.open); XCTAssertEqual(day.segments[0].close, at(2026, 11, 8, 9, 30))
        XCTAssertEqual(day.segments[1].open, at(2026, 11, 8, 12, 30)); XCTAssertEqual(day.segments[1].close, day.close)
        let early = status("gun", at(2026, 11, 8, 6))!
        XCTAssertEqual(early.state, .before); XCTAssertEqual(early.target, day.open)
        let morning = status("gun", at(2026, 11, 8, 9))!
        XCTAssertEqual(morning.state, .open); XCTAssertEqual(morning.target, at(2026, 11, 8, 9, 30)); XCTAssertEqual(morning.hours.close, at(2026, 11, 8, 9, 30))
        let shut = status("gun", at(2026, 11, 8, 11))!
        XCTAssertEqual(shut.state, .before); XCTAssertEqual(shut.since, at(2026, 11, 8, 9, 30)); XCTAssertEqual(shut.target, at(2026, 11, 8, 12, 30))
        XCTAssertEqual(shut.dayWord(from: at(2026, 11, 8, 11)), "")
        let afternoon = status("gun", at(2026, 11, 8, 14))!
        XCTAssertEqual(afternoon.state, .open); XCTAssertEqual(afternoon.since, at(2026, 11, 8, 12, 30)); XCTAssertEqual(afternoon.target, day.close)
        let night = status("gun", at(2026, 11, 8, 22))!
        XCTAssertEqual(night.state, .after); XCTAssertEqual(night.hours.date, YMD(2026, 11, 9)); XCTAssertEqual(night.dayWord(from: at(2026, 11, 8, 22)), "tomorrow")
        // 10 p.m. in Anchorage is 1 a.m. Central, tomorrow there: a midnight close is still open, and it is still today
        let late = status("late", at(2026, 10, 20, 22))!
        XCTAssertEqual(late.state, .open); XCTAssertEqual(late.hours.date, YMD(2026, 10, 20)); XCTAssertEqual(late.target, at(2026, 10, 21, 0))
        XCTAssertEqual(Central.today(at(2026, 10, 20, 22)), YMD(2026, 10, 21))
        // a no-hours rule's one windowed day (sunrise opener, Oct. 25): counted, with no day before it to count from
        let opener = status("fur", at(2026, 10, 25, 5))!
        XCTAssertEqual(opener.state, .before); XCTAssertEqual(opener.hours.date, YMD(2026, 10, 25))
        XCTAssertNil(status("fur", at(2026, 10, 24, 12)))
    }

    func testKnownAnswers() {
        let st = Self.ZZ
        func clock(_ d: Date, _ id: String) -> String { Fmt.time(d, tz: TimeZone(identifier: id)!) }
        let north = [Locator.ZoneHit(layer: "zz_units", label: "", unit: "", name: "North")]
        // Adak keeps the Hawaii-Aleutian clock; St. Paul, further west but not Aleutian, keeps Alaska's
        XCTAssertEqual(st.clockZone(county: nil, lat: 51.88, lon: -176.66), .HAT)
        XCTAssertEqual(st.clockZone(county: nil, lat: 52.9, lon: 172.9), .HAT)
        XCTAssertEqual(st.clockZone(county: nil, lat: 57.12, lon: -170.28), .AKT)
        XCTAssertEqual(st.clockZone(county: nil), .AKT)
        // Sunday with a firearm in Anchorage: shut 9:30 a.m. to 12:30 p.m.
        let sun = LegalHours.make(st, st.rule("gun"), YMD(2026, 11, 8), lat: 61.2, lon: -149.9, area: .south, county: "Alpha")!
        XCTAssertEqual(clock(sun.gap!.from, "America/Anchorage"), "9:30 a.m."); XCTAssertEqual(clock(sun.gap!.to, "America/Anchorage"), "12:30 p.m.")
        XCTAssertFalse(sun.closed); XCTAssertEqual(sun.tzAbbrev, "AKT")
        XCTAssertNil(LegalHours.make(st, st.rule("gun"), YMD(2026, 11, 8), lat: 61.2, lon: -149.9, area: .south, county: "Alpha", choices: ["weapon": "archery"])!.gap)
        // Utqiagvik: the last sunrise is Nov. 18; from Nov. 19 there is no legal time for a sun rule
        XCTAssertNotNil(LegalHours.make(st, st.rule("birds"), YMD(2026, 11, 18), lat: 71.29, lon: -156.79, area: .south, county: "Gamma", zones: north))
        guard case .noSun(.night, closed: true, _, _, _)? = LegalHours.day(st, st.rule("birds"), YMD(2026, 11, 19), lat: 71.29, lon: -156.79, area: .south, county: "Gamma", zones: north) else { return XCTFail("Nov. 19 in Utqiagvik has no sunrise") }
        guard case .noSun(.day, closed: false, _, _, _)? = LegalHours.day(st, st.rule("birds"), YMD(2027, 6, 23), lat: 71.29, lon: -156.79, area: .south, county: "Gamma", zones: north) else { return XCTFail("June 23 in Utqiagvik has no sunset") }
        // a rule that is all clock keeps its times in the dark
        let chase = LegalHours.make(st, st.rule("chase"), YMD(2026, 12, 21), lat: 71.29, lon: -156.79, area: .south, county: "Gamma")!
        XCTAssertEqual(clock(chase.open, "America/Anchorage"), "4:00 a.m."); XCTAssertEqual(clock(chase.close, "America/Anchorage"), "10:00 p.m.")
        // midnight close: the start of the next day on the Anchorage clock
        let late = LegalHours.make(st, st.rule("late"), YMD(2026, 10, 30), lat: 61.2, lon: -149.9, area: .south, county: "Alpha")!
        XCTAssertEqual(clock(late.close, "America/Anchorage"), "12:00 a.m.")
        XCTAssertEqual(Central.parts(late.close.addingTimeInterval(-3 * 3600)).ymd, YMD(2026, 10, 31))
        // a no-hours rule: sunrise opener, shut days
        let opener = LegalHours.make(st, st.rule("fur"), YMD(2026, 10, 25), lat: 61.2, lon: -149.9, area: .south, county: "Alpha")!
        XCTAssertEqual(opener.open.timeIntervalSince(Sun.times(YMD(2026, 10, 25), lat: 61.2, lon: -149.9).sunrise!), 0, accuracy: 31)
        guard case .none(closed: true, let why?, say: true, _)? = LegalHours.day(st, st.rule("fur"), YMD(2026, 11, 24), lat: 61.2, lon: -149.9, area: .south, county: "Alpha") else { return XCTFail("fur is shut Nov. 24") }
        XCTAssertTrue(why.contains("Nov. 23-25"))
        XCTAssertNil(LegalHours.make(st, st.rule("fur"), YMD(2026, 11, 24), lat: 61.2, lon: -149.9, area: .south, county: "Alpha"))
        // land: Thursday is not a hunt day, Thanksgiving is
        let thu = Locator.sites(st, Self.C.land, rule: "birds", YMD(2026, 10, 8), lat: 61.2, lon: -149.9, county: "Alpha").first { $0.id == "days" }!
        XCTAssertTrue(thu.closed)
        let tg = Locator.sites(st, Self.C.land, rule: "birds", YMD(2026, 11, 26), lat: 61.2, lon: -149.9, county: "Alpha").first { $0.id == "days" }!
        XCTAssertFalse(tg.closed); XCTAssertEqual(clock(Central.toDate(YMD(2026, 11, 26), minutes: tg.closeMin!), "America/Anchorage"), "12:00 p.m.")
    }
}
