import XCTest
@testable import HoursCore

/// The multi-state rulebook against the ducktyping web page's own answers
/// (Fixtures/states-cases.json, from tools/gen-data.mjs): which state and
/// county a point is in, every rule's hours in all thirteen states over dates
/// that cross every printed table's edges, the openers and DST, Wisconsin's
/// land with its own hours, and carrying a pick across a state line.
final class StatesTests: XCTestCase {
    struct Cases: Decodable {
        struct W: Decodable { let lat, lon: Double; let state: String?; let inside, snapped: Bool; let county: String?; let area: String?; let km: Double?; let zones: [String]; let miLine: Double? }
        struct H: Decodable {
            let lat, lon: Double; let st: String; let rule: String; let ymd: YMD
            let `nil`: Bool?, none: Bool?
            let county: String?, area: String?
            let openMin: Int?, closeMin: Int?, open: Double?, close: Double?
            let source: String?, method: String?, fixedOpen: Bool?, fixedClose: Bool?
            let why: String?, site: String?, tz: String?, zone: String?, corr: Int?
            let inSeason: Bool?
            let reg: String?
            let sites: [String]?
            /// The season claim where land decides it, as on a land case (pinned cases only).
            let claim: String?
            /// A shut day, a reason worth showing, the answers given, and the answer in force.
            let closed: Bool?, say: Bool?, choices: [String: String]?, answer: String?, assumed: Bool?
            /// A stretch shut in the middle of the day; a day with no sun to measure from.
            let gap: [Int]?, noSun: String?
            func agrees(_ h: LegalHours) -> Bool {
                h.closed == (closed ?? false) && h.say == (say ?? false) && h.answer?.value == answer && h.answer?.assumed == assumed
                    && h.gap.map { [$0.fromMin, $0.toMin] } == gap
            }
            /// A day with no window: no hours for this game (shut or not), or no sun.
            func agrees(_ day: LegalHours.Day?) -> Bool {
                switch day {
                case .none(let shut, let reason, let worth, let ans)?:
                    return noSun == nil && shut == (closed ?? false) && reason == why && worth == (say ?? false) && ans?.value == answer && ans?.assumed == assumed
                case .noSun(let p, let shut, let reason, let worth, let ans)?:
                    return noSun == p.rawValue && shut == (closed ?? false) && reason == why && worth == (say ?? false) && ans?.value == answer && ans?.assumed == assumed
                default: return false
                }
            }
        }
        struct SHit: Decodable { let id: String; let today: Bool?; let closed: Bool?; let openMin: Int?; let closeMin: Int?; let text: String; let tell: [String]?; let ownDates: Bool? }
        /// `claim`: the season claim where land decides it ("T@id" in season by that land, "N@id" none
        /// claimed by it); absent, the claim is the state's.
        struct S: Decodable { let st: String; let lat, lon: Double; let rule: String; let ymd: YMD; let county: String?; let choices: [String: String]?; let hits: [SHit]; let claim: String? }
        struct M: Decodable { let from: String; let id: String; let kind: String; let carry: String?; let to: String; let got: String
            enum CodingKeys: String, CodingKey { case from, id, kind, carry = "as", to, got } }
        struct K: Decodable { let z: String; let lat, lon: Double; let ymd: YMD; let shift: Int; let rise, set: Int?; let nine: Double }
        /// A number or a string in a mixed row ([lat, lon, name or null]).
        enum V: Decodable {
            case n(Double), s(String), none
            init(from d: Decoder) throws {
                let c = try d.singleValueContainer()
                if c.decodeNil() { self = .none } else if let v = try? c.decode(Double.self) { self = .n(v) } else { self = .s(try c.decode(String.self)) }
            }
        }
        let `where`: [W]; let hours: [H]; let sites: [S]; let match: [M]; let pinned: [H]; let nextMatch: [M]; let clocks: [K]; let tribal: [[V]]
    }
    static let C = HoursCoreTests.fixture("states-cases", Cases.self)

    /// The eight clocks against the web engine, and against the system tz
    /// database, which neither engine's arithmetic shares: the shift from
    /// Central, sunrise and sunset counted from the day's Central midnight
    /// (past 1440 in Alaska and Hawaii), and a 9:00 a.m. on each clock.
    func testClocks() {
        XCTAssertEqual(Set(Self.C.clocks.map(\.z)), Set(ClockZone.allCases.map(\.rawValue)))
        var late = 0
        for c in Self.C.clocks {
            let z = ClockZone(rawValue: c.z)!, tag = "\(c.z) \(c.ymd)"
            XCTAssertEqual(z.shift(on: c.ymd), c.shift, tag)
            let sun = Sun.times(c.ymd, lat: c.lat, lon: c.lon)
            let rise = sun.sunrise.map { Central.minutes(on: c.ymd, $0) }, set = sun.sunset.map { Central.minutes(on: c.ymd, $0) }
            XCTAssertEqual(rise, c.rise, tag); XCTAssertEqual(set, c.set, tag)
            if (set ?? 0) >= 1440 { late += 1 }
            // 9:00 a.m. on this clock: the same instant as the web engine, and 9:00 on that day by the tz database
            let nine = Central.toDate(c.ymd, minutes: Bound(clock: 540).minutes(rise: 0, set: 0, zone: z, on: c.ymd))
            XCTAssertEqual(nine.ms, c.nine, tag)
            var cal = Calendar(identifier: .gregorian); cal.timeZone = z.timeZone
            let p = cal.dateComponents([.year, .month, .day, .hour, .minute], from: nine)
            XCTAssertEqual([p.year!, p.month!, p.day!, p.hour!, p.minute!], [c.ymd.y, c.ymd.m, c.ymd.d, 9, 0], tag)
            // and the sun events read on that clock fall on that calendar day
            for t in [sun.sunrise, sun.sunset].compactMap({ $0 }) {
                let q = cal.dateComponents([.month, .day], from: t)
                XCTAssertEqual([q.month!, q.day!], [c.ymd.m, c.ymd.d], tag)
            }
        }
        XCTAssertGreaterThan(late, 50, "Alaska and Hawaii sunsets past Central midnight are in the fixture")
        XCTAssertEqual(ClockZone.MST.shift(on: YMD(2026, 12, 7)), -60); XCTAssertEqual(ClockZone.MST.shift(on: YMD(2026, 8, 15)), -120)
        XCTAssertEqual(ClockZone.HST.shift(on: YMD(2026, 12, 7)), -240); XCTAssertEqual(ClockZone.HST.shift(on: YMD(2026, 8, 15)), -300)
        // Arizona in winter reads like Denver; the tag still says whose clock it is
        ClockZone.device = { Central.zone }; defer { ClockZone.device = { TimeZone.current } }
        let dec = Central.toDate(YMD(2026, 12, 7), minutes: 600)
        XCTAssertEqual(ClockZone.foreign(ClockZone.MST.timeZone, at: dec), .MST); XCTAssertEqual(ClockZone.foreign(ClockZone.MT.timeZone, at: dec), .MT)
        XCTAssertEqual(ClockZone.foreign(ClockZone.HST.timeZone, at: dec), .HST); XCTAssertNil(ClockZone.foreign(Central.zone, at: dec))
    }

    /// Every date in the rulebook carries its year and sits inside its
    /// state's regulation year: a date left behind at the yearly refresh, or
    /// a typo'd one, fails here.
    func testEveryDateSitsInItsRegulationYear() {
        XCTAssertEqual(Rulebook.order, ["WI", "MN", "ND", "IL", "MI", "IA", "SD", "IN", "OH", "MO", "NE", "KY", "PA",
                                        "AK", "AL", "AR", "AZ", "CA", "CO", "CT", "DE", "FL", "GA", "HI", "ID", "KS", "LA", "MA", "MD", "ME", "MS", "MT", "NC", "NH", "NJ", "NM", "NV", "NY", "OK", "OR", "RI", "SC", "TN", "TX", "UT", "VA", "VT", "WA", "WV", "WY"])
        func real(_ k: Int) -> Bool {
            var c = DateComponents(); c.year = k / 10000; c.month = k / 100 % 100; c.day = k % 100
            return c.isValidDate(in: Central.calendar)
        }
        var dated = 0
        for (code, st) in Rulebook.states.merging(Rulebook.next, uniquingKeysWith: { a, _ in a }) {
            let g = st.regs
            XCTAssertTrue(real(g.from) && real(g.through) && g.from < g.through, "\(code): regulation year")
            var dates: [(String, Int)] = []
            for r in st.rules {
                XCTAssertEqual(r.regs, g, "\(code).\(r.id) knows its regulation year")
                for w in r.season ?? [] { XCTAssertTrue(w.count == 2 && w[0] <= w[1], "\(code).\(r.id) season"); dates += w.map { ("\(r.id) season", $0) } }
                for a in r.adjust {
                    XCTAssertTrue(a.on == nil || (a.from == nil && a.to == nil), "\(code).\(r.id): one day or a span, not both")
                    dates += [a.on, a.from, a.to].compactMap { $0 }.map { ("\(r.id) adjust", $0) }
                }
            }
            for (id, sr) in st.siteRules {
                for w in sr.windows ?? [] { XCTAssertTrue(w.count == 2 && w[0] <= w[1], "\(code) \(id) window"); dates += w.map { ("\(id) window", $0) } }
                dates += (sr.except ?? []).map { ("\(id) except", $0) }
            }
            for (tid, t) in st.tableBook {
                for (cid, col) in t.cols {
                    dates += col.fixes.keys.map { ("\(tid).\(cid) fix", $0) }
                }
            }
            for (what, k) in dates { XCTAssertTrue(real(k) && g.holds(k), "\(code) \(what): \(k) is not a real date inside \(g.label)") }
            dated += dates.count
        }
        XCTAssertGreaterThan(dated, 50)
    }

    /// The release gate: a build whose regulations have run out must not ship.
    func testTheRegulationsHaveNotRunOut() {
        let today = Central.today(Date())
        for (code, st) in Rulebook.states.merging(Rulebook.next, uniquingKeysWith: { a, _ in a }) {
            XCTAssertNotEqual(st.regs.standing(today), .after, "\(code)'s \(st.regs.label) regulations ran out on \(st.regs.lastDay). Refresh the rulebook (ducktyping, then tools/gen-data.mjs) before shipping.")
        }
    }

    /// Nothing dated carries into another year; the general rule still computes.
    func testAnotherYearGetsOnlyTheGeneralRule() {
        let wi = Rulebook.states["WI"]!, nd = Rulebook.states["ND"]!
        let at = { (st: StateRules, id: String, d: YMD) in LegalHours.make(st, st.rule(id), d, lat: st.code == "WI" ? 44.52 : 46.81, lon: st.code == "WI" ? -89.57 : -100.78, area: .south, county: st.code == "WI" ? "Portage" : "Burleigh")! }
        // 2026's Oct. 17 pheasant opener (a Saturday) is not 2027's (a Sunday)
        let p26 = at(wi, "pheasant", YMD(2026, 10, 17)), p27 = at(wi, "pheasant", YMD(2027, 10, 17))
        XCTAssertEqual(p26.reg, .current); XCTAssertEqual(p26.openMin, 9 * 60)
        XCTAssertEqual(p27.reg, .after); XCTAssertFalse(p27.fixedOpen); XCTAssertNil(p27.why)
        XCTAssertEqual(p27.openMin, at(wi, "smallgame", YMD(2027, 10, 17)).openMin)
        // a season in another year is unknown, not closed
        XCTAssertNil(wi.rule("pheasant").inSeason(YMD(2027, 10, 20)))
        XCTAssertNil(wi.rule("pheasant").inSeason(YMD(2026, 3, 1)))
        XCTAssertEqual(wi.rule("pheasant").inSeason(YMD(2027, 7, 31)), false)
        XCTAssertEqual(wi.rule("pheasant").inSeason(YMD(2026, 12, 25)), true)
        // North Dakota: no 2 p.m. goose close, no noon deer opener
        XCTAssertFalse(at(nd, "geese", YMD(2027, 10, 7)).fixedClose)
        XCTAssertFalse(at(nd, "deer", YMD(2027, 11, 6)).fixedOpen)
        // the edges
        XCTAssertEqual(wi.regs.standing(YMD(2026, 7, 31)), .before); XCTAssertEqual(wi.regs.standing(YMD(2026, 8, 1)), .current)
        XCTAssertEqual(wi.regs.standing(YMD(2027, 7, 31)), .current); XCTAssertEqual(wi.regs.standing(YMD(2027, 8, 1)), .after)
        XCTAssertEqual(wi.regs.lastDay, YMD(2027, 7, 31))
    }

    func testTribalLandMatchesTheWebPage() {
        var bad = 0, inside = 0
        for c in Self.C.tribal {
            guard case .n(let lat) = c[0], case .n(let lon) = c[1] else { XCTFail("bad case"); continue }
            var want: String?
            if case .s(let s) = c[2] { want = s }
            let got = Locator.tribal(lat: lat, lon: lon)
            if got != nil { inside += 1 }
            if got != want { bad += 1; if bad < 10 { XCTFail("tribal \(lat),\(lon): js \(want ?? "nil") vs swift \(got ?? "nil")") } }
        }
        XCTAssertEqual(bad, 0, "of \(Self.C.tribal.count)")
        XCTAssertGreaterThan(inside, 500)
        XCTAssertEqual(Locator.tribal(lat: 35.87, lon: -110.62), "Hopi")
        XCTAssertNil(Locator.tribal(lat: 43.07, lon: -89.4))
    }

    func testWhereIsAPoint() {
        var bad = 0
        for w in Self.C.where {
            let g = Locator.locate(lat: w.lat, lon: w.lon)
            var ok = g.state == w.state && g.inside == w.inside && g.snapped == w.snapped && g.county == w.county
            if w.state == "WI" { ok = ok && g.area?.rawValue == w.area }
            if let km = w.km { ok = ok && abs((g.km ?? -1) - km) < 0.06 }
            if let st = g.state, st != "WI" {
                let zs = Locator.zones(st, lat: w.lat, lon: w.lon).map { "\($0.layer):\($0.name)" }
                ok = ok && zs == w.zones
            }
            if let m = w.miLine, let c = g.county { ok = ok && abs(Locator.miLineKm(lat: w.lat, lon: w.lon, county: c) - m) < 0.002 }
            if !ok { bad += 1; if bad < 10 { XCTFail("where \(w.lat),\(w.lon): js \(w.state ?? "nil")/\(w.county ?? "-")/\(w.zones) snapped=\(w.snapped) vs swift \(g.state ?? "nil")/\(g.county ?? "-") snapped=\(g.snapped)") } }
        }
        XCTAssertEqual(bad, 0, "of \(Self.C.where.count)")
        XCTAssertGreaterThan(Self.C.where.count, 2500)
    }

    /// One land rule's answer for a day in a word, as tools/gen-data.mjs writes it.
    static func siteTag(_ s: Locator.SiteHit) -> String {
        let n = { (v: Int?) in v.map(String.init) ?? "null" }
        return s.id + (s.today == nil ? "?" : s.today! ? "" : "-") + (s.closed ? "!" : "") + "@" + n(s.openMin) + "/" + n(s.closeMin)
    }

    func testHoursMatchTheWebPage() {
        var bad = 0, n = 0
        for c in Self.C.hours {
            n += 1
            let st = Rulebook.states[c.st]!, r = st.rule(c.rule)
            XCTAssertEqual(r.id, c.rule)
            let zones = c.st == "WI" ? [] : Locator.zones(c.st, lat: c.lat, lon: c.lon)
            let day = LegalHours.day(st, r, c.ymd, lat: c.lat, lon: c.lon, area: Area(rawValue: c.area ?? "south") ?? .south, county: c.county, choices: c.choices, zones: zones)
            let h = day?.hours
            var ok: Bool
            if c.none == true { ok = c.agrees(day) }
            else if c.nil == true { ok = day == nil }
            else if let h {
                ok = c.agrees(h) && h.openMin == c.openMin && h.closeMin == c.closeMin && h.open.ms == c.open && h.close.ms == c.close
                    && h.source.rawValue == c.source && h.method.rawValue == c.method
                    && h.fixedOpen == c.fixedOpen && h.fixedClose == c.fixedClose && h.why == c.why && h.site == c.site
                    && h.corr == (c.corr ?? 0) && r.inSeason(c.ymd, county: c.county, zones: zones) == c.inSeason && h.reg.rawValue == c.reg
                if c.st == "MI" { ok = ok && h.miZone == c.zone }
                if c.st != "WI" { ok = ok && h.tzAbbrev == c.tz }
                if c.st == "WI" { ok = ok && h.wi?.zone.id == c.zone }
                if let want = c.sites {
                    let got = Locator.sites(c.st, rule: r.id, c.ymd, lat: c.lat, lon: c.lon, county: c.county, zones: zones, choices: c.choices).map(Self.siteTag)
                    ok = ok && got == want
                }
            } else { ok = false }
            if !ok {
                bad += 1
                if bad < 12 { XCTFail("\(c.st) \(c.rule) \(c.ymd) @\(c.lat),\(c.lon): js \(c.openMin ?? -1)-\(c.closeMin ?? -1) \(c.source ?? "") why=\(c.why ?? "-") vs swift \(h?.openMin ?? -1)-\(h?.closeMin ?? -1) \(h?.source.rawValue ?? "") why=\(h?.why ?? "-")") }
            }
        }
        XCTAssertEqual(bad, 0, "of \(n)")
        XCTAssertGreaterThan(n, 15000)
        for st in Rulebook.order { XCTAssertTrue(Self.C.hours.contains { $0.st == st && $0.nil != true && $0.none != true }, "no cases for \(st)") }
    }

    /// A season claim in a word, as the web fixture writes it: nil when it is the state's.
    static func claimTag(_ c: Locator.SeasonClaim) -> String? {
        c.site.map { (c.inSeason == true ? "T" : "N") + "@" + $0.id }
    }

    func testSitesWithTheirOwnHours() {
        var bad = 0, hits = 0, ilHits = 0, claims = 0
        let all = Rulebook.states.merging(Rulebook.next, uniquingKeysWith: { a, _ in a })
        var draftHits = 0
        for c in Self.C.sites {
            // a drafted state's land is replayed too, with the county, zones and answers the page would pass
            let draft = Rulebook.states[c.st] == nil
            let got = draft
                ? Locator.sites(all[c.st]!, Rulebook.sites[c.st] ?? [], rule: c.rule, c.ymd, lat: c.lat, lon: c.lon, county: c.county, zones: Locator.zones(c.st, lat: c.lat, lon: c.lon), choices: c.choices)
                : Locator.sites(c.st, rule: c.rule, c.ymd, lat: c.lat, lon: c.lon)
            if draft { draftHits += got.count }
            hits += got.count
            if c.st == "IL" { ilHits += got.count }
            let a = got.map { "\($0.id)/\(String(describing: $0.today))/\($0.closed)/\(String(describing: $0.openMin))/\(String(describing: $0.closeMin))/\($0.text)/\($0.tell)/\($0.ownDates)" }
            let b = c.hits.map { "\($0.id)/\(String(describing: $0.today))/\($0.closed ?? false)/\(String(describing: $0.openMin))/\(String(describing: $0.closeMin))/\($0.text)/\($0.tell ?? [])/\($0.ownDates ?? false)" }
            if a != b { bad += 1; if bad < 10 { XCTFail("site \(c.rule) \(c.ymd) @\(c.lat),\(c.lon): \(b) vs \(a)") } }
            // the season claim at the same point, with the same county, zones and answers
            let claim = draft
                ? Locator.seasonClaim(all[c.st]!, Rulebook.sites[c.st] ?? [], rule: c.rule, c.ymd, lat: c.lat, lon: c.lon, county: c.county, zones: Locator.zones(c.st, lat: c.lat, lon: c.lon), choices: c.choices)
                : Locator.seasonClaim(c.st, rule: c.rule, c.ymd, lat: c.lat, lon: c.lon)!
            if c.claim != nil { claims += 1 }
            if Self.claimTag(claim) != c.claim || (claim.site != nil && claim.text != claim.site?.text) { bad += 1; if bad < 10 { XCTFail("claim \(c.st) \(c.rule) \(c.ymd) @\(c.lat),\(c.lon): web \(c.claim ?? "state") vs \(Self.claimTag(claim) ?? "state")") } }
        }
        XCTAssertEqual(bad, 0)
        XCTAssertGreaterThan(hits, 50)
        // No landed state marks land `ownDates` or `claims` yet, so the count may be zero here; the shapes
        // state proves the mechanism (ShapesTests). Every claim the web found is still replayed above.
        _ = claims
        for st in Rulebook.nextOrder where !(Rulebook.sites[st] ?? []).isEmpty { XCTAssertTrue(Self.C.sites.contains { $0.st == st && !$0.hits.isEmpty }, "no land cases for the draft \(st)") }
        _ = draftHits
        XCTAssertEqual(Rulebook.sites["WI"]?.count, 23)
        XCTAssertGreaterThanOrEqual(Rulebook.sites["IL"]?.count ?? 0, 60)
        XCTAssertGreaterThan(ilHits, 50)
        XCTAssertTrue(Rulebook.states["IL"]!.rule("waterfowl").siteKnown)
        XCTAssertGreaterThanOrEqual(Rulebook.sites["MI"]?.count ?? 0, 7)
        XCTAssertEqual(Rulebook.sites["ND"]?.count, 2)
        XCTAssertTrue(Self.C.sites.contains { $0.st == "ND" && $0.hits.contains { $0.closeMin == nil } }, "closures checked")
        // Kentucky: nineteen areas with a 2 p.m. waterfowl close and a refuge, from the Nov. 21 youth day through the light goose order
        XCTAssertEqual(Rulebook.sites["KY"]?.count, 20)
        XCTAssertTrue(Rulebook.states["KY"]!.rule("waterfowl").siteKnown && Rulebook.states["KY"]!.rule("lightgoose").siteKnown)
        let ky = Self.C.sites.filter { $0.st == "KY" }
        XCTAssertTrue(ky.contains { $0.rule == "waterfowl" && $0.ymd == YMD(2026, 11, 21) && !$0.hits.isEmpty })
        XCTAssertTrue(ky.contains { $0.rule == "lightgoose" && $0.ymd == YMD(2027, 3, 31) && $0.hits.contains { $0.text.contains("2:00 p.m.") } })
        XCTAssertFalse(ky.contains { $0.rule == "lightgoose" && $0.ymd == YMD(2027, 4, 1) && !$0.hits.isEmpty })
        XCTAssertFalse(ky.contains { $0.rule == "deer" && !$0.hits.isEmpty })
    }

    /// Iowa, South Dakota, Indiana and Ohio with the county given: clock zones
    /// by county, South Dakota's Central-time pheasant start, Ohio's noon
    /// turkey close by zone. (A state still in draft, `Rulebook.next`, is
    /// pinned the same way before the region data has its counties.)
    func testClockLinesAndCountyRules() {
        let all = Rulebook.states.merging(Rulebook.next, uniquingKeysWith: { a, _ in a })
        // The build toward forty states: a draft is in the data but off every picker, and is pinned below like the live ones.
        XCTAssertEqual(Set(Rulebook.next.keys), Set(Rulebook.nextOrder), "every draft is listed")
        XCTAssertTrue(Rulebook.nextOrder.allSatisfy { !Rulebook.order.contains($0) && Rulebook.states[$0] == nil }, "a draft is not on the page")
        for st in Rulebook.nextOrder { XCTAssertTrue(Self.C.pinned.contains { $0.st == st && $0.none != true }, "no cases for the draft \(st)") }
        var bad = 0
        for c in Self.C.pinned {
            let st = all[c.st]!, r = st.rule(c.rule)
            XCTAssertEqual(r.id, c.rule)
            let zones = Locator.zones(c.st, lat: c.lat, lon: c.lon)
            let day = LegalHours.day(st, r, c.ymd, lat: c.lat, lon: c.lon, area: .south, county: c.county, choices: c.choices, zones: zones)
            let h = day?.hours
            var ok: Bool
            if c.none == true { ok = c.agrees(day) }
            else if c.nil == true { ok = day == nil }
            else if let h {
                ok = c.agrees(h) && h.corr == (c.corr ?? 0) && h.openMin == c.openMin && h.closeMin == c.closeMin && h.open.ms == c.open && h.close.ms == c.close
                    && h.source.rawValue == c.source && h.method.rawValue == c.method
                    && h.fixedOpen == c.fixedOpen && h.fixedClose == c.fixedClose && h.why == c.why && h.site == c.site
                    && r.inSeason(c.ymd, county: c.county, zones: zones) == c.inSeason && h.reg.rawValue == c.reg && h.tzAbbrev == c.tz
            } else { ok = false }
            // the season claim at the town (land rarely reaches one): as the web found it
            if c.nil != true {
                let claim = Locator.seasonClaim(st, Rulebook.sites[c.st] ?? [], rule: c.rule, c.ymd, lat: c.lat, lon: c.lon, county: c.county, zones: zones, choices: c.choices)
                ok = ok && Self.claimTag(claim) == c.claim
            }
            if !ok {
                bad += 1
                if bad < 12 { XCTFail("\(c.st) \(c.rule) \(c.ymd) \(c.county ?? "?"): js \(c.openMin ?? -1)-\(c.closeMin ?? -1) \(c.tz ?? "") why=\(c.why ?? "-") vs swift \(h?.openMin ?? -1)-\(h?.closeMin ?? -1) \(h?.tzAbbrev ?? "") why=\(h?.why ?? "-")") }
            }
        }
        XCTAssertEqual(bad, 0, "of \(Self.C.pinned.count)")
        XCTAssertGreaterThan(Self.C.pinned.count, 5000)
        for st in ["IA", "SD", "IN", "OH", "MO", "NE", "KY", "PA"] { XCTAssertTrue(Self.C.pinned.contains { $0.st == st && $0.none != true }, "no cases for \(st)") }
        // the new shapes are really in the fixture: shut days, answers given and assumed, Pennsylvania's table and its sun
        let P = Self.C.pinned
        XCTAssertGreaterThan(P.filter { $0.closed == true }.count, 300)
        XCTAssertGreaterThan(P.filter { $0.assumed == true }.count, 300); XCTAssertGreaterThan(P.filter { $0.assumed == false }.count, 600)
        XCTAssertTrue(P.contains { $0.st == "PA" && $0.source == "table" } && P.contains { $0.st == "PA" && $0.source == "reference" })
        XCTAssertEqual(Set(P.filter { $0.st == "PA" }.compactMap(\.corr)), [0, 4, 8, 12, 16, 20])
        for m in Self.C.nextMatch { XCTAssertEqual(all[m.to]!.match(id: m.id, kind: m.kind, carry: m.carry).id, m.got, "\(m.from).\(m.id) → \(m.to)") }
        // a pick made on a rule with `as` carries that kind, and keeps it through a save (one saved before it reads as none)
        if let tx = all["TX"]?.rules.first(where: { $0.id == "goose" }), let hi = all["HI"]?.rules.first(where: { $0.id == "nohunt" }) {
            let p = RulePick(id: tx.id, kind: tx.kind, carriesAs: tx.carriesAs)
            let back = try! JSONDecoder().decode(RulePick.self, from: JSONEncoder().encode(p))
            XCTAssertEqual(back, p); XCTAssertEqual(back.carriesAs, "geese")
            XCTAssertEqual(all["WY"]!.match(id: back.id, kind: back.kind, carry: back.carriesAs).id, "darkgeese")
            XCTAssertEqual(all["ND"]!.match(id: back.id, kind: back.kind, carry: back.carriesAs).id, "geese")
            XCTAssertEqual(all["WI"]!.match(id: back.id, kind: back.kind, carry: back.carriesAs).id, "waterfowl")
            XCTAssertNil(hi.carriesAs); XCTAssertEqual(all["MN"]!.match(id: hi.id, kind: hi.kind, carry: hi.carriesAs).id, "waterfowl")
        }
        XCTAssertNil(try! JSONDecoder().decode(RulePick.self, from: Data(#"{"id":"geese","kind":"geese"}"#.utf8)).carriesAs)
        // the widget's "Early teal" in Pennsylvania resolves by kind to the September goose rule: no rule there takes a kind
        XCTAssertTrue(all["PA"]!.rules.allSatisfy { $0.takes.isEmpty && $0.carriesAs == nil })
        XCTAssertEqual(all["PA"]!.rules.first { $0.kind == "teal" }?.id, "earlygoose")
        // in plain words
        let sd = all["SD"]!, oh = all["OH"]!, ia = all["IA"]!
        let rc = LegalHours.make(sd, sd.rule("pheasant"), YMD(2026, 10, 20), lat: 44.08, lon: -103.23, area: .south, county: "Pennington")!
        XCTAssertEqual(rc.tzAbbrev, "MT"); XCTAssertEqual(Fmt.time(rc.open, tz: rc.tz), "9:00 a.m.")
        let sf = LegalHours.make(sd, sd.rule("pheasant"), YMD(2026, 10, 20), lat: 43.55, lon: -96.73, area: .south, county: "Minnehaha")!
        XCTAssertEqual(sf.open, rc.open); XCTAssertEqual(Fmt.time(sf.open, tz: sf.tz), "10:00 a.m.")
        let col = LegalHours.make(oh, oh.rule("springturkey"), YMD(2027, 4, 26), lat: 39.96, lon: -83.0, area: .south, county: "Franklin")!
        XCTAssertTrue(col.fixedClose); XCTAssertEqual(Fmt.time(col.close, tz: col.tz), "12:00 p.m.")
        XCTAssertFalse(LegalHours.make(oh, oh.rule("springturkey"), YMD(2027, 4, 26), lat: 41.87, lon: -80.79, area: .south, county: "Ashtabula")!.fixedClose)
        let ph = LegalHours.make(ia, ia.rule("pheasant"), YMD(2026, 11, 14), lat: 41.59, lon: -93.62, area: .south, county: "Polk")!
        XCTAssertEqual(Fmt.time(ph.open, tz: ph.tz), "8:00 a.m."); XCTAssertEqual(Fmt.time(ph.close, tz: ph.tz), "4:30 p.m.")
    }

    /// A shut day, and the one thing a rule asks the hunter, in plain words.
    func testClosedDaysAndAnswers() {
        let pa = Rulebook.states["PA"]!, mo = Rulebook.states["MO"]!, ky = Rulebook.states["KY"]!
        let at = { (st: StateRules, id: String, d: YMD, lat: Double, lon: Double, county: String, ch: [String: String]?) in
            LegalHours.make(st, st.rule(id), d, lat: lat, lon: lon, area: .south, county: county, choices: ch)! }
        // Pennsylvania: no Sunday for migratory birds; crow is Thursday to Sunday
        let hbg = (40.2732, -76.8867)
        let sat = at(pa, "waterfowl", YMD(2026, 11, 14), hbg.0, hbg.1, "Dauphin", nil), sun = at(pa, "waterfowl", YMD(2026, 11, 15), hbg.0, hbg.1, "Dauphin", nil)
        let mon = at(pa, "waterfowl", YMD(2026, 11, 16), hbg.0, hbg.1, "Dauphin", nil)
        XCTAssertFalse(sat.closed); XCTAssertTrue(sun.closed); XCTAssertTrue(sun.say); XCTAssertFalse(mon.closed)
        XCTAssertEqual(sun.why, "<b>Sunday:</b> migratory game bird hunting is closed in Pennsylvania.")
        XCTAssertTrue(at(pa, "crow", YMD(2026, 10, 12), hbg.0, hbg.1, "Dauphin", nil).closed)
        XCTAssertFalse(at(pa, "crow", YMD(2026, 10, 15), hbg.0, hbg.1, "Dauphin", nil).closed)
        // ...and next year's Sundays aren't this year's rule
        XCTAssertFalse(at(pa, "waterfowl", YMD(2027, 11, 14), hbg.0, hbg.1, "Dauphin", nil).closed)
        // its table: Harrisburg is one meridian west (+4); downtown Pittsburgh sits just east of the 80th (+16), across it +20
        XCTAssertEqual(sat.source, .table); XCTAssertEqual(sat.method, .table)
        XCTAssertEqual([sat.corr, sat.openMin, sat.closeMin], [4, 319, 949]); XCTAssertEqual(sat.tzAbbrev, "ET")
        XCTAssertEqual(Fmt.time(sat.open, tz: sat.tz), "6:19 a.m."); XCTAssertEqual(Fmt.time(sat.close, tz: sat.tz), "4:49 p.m.")
        XCTAssertEqual(at(pa, "deer", YMD(2026, 11, 28), 40.4406, -79.9959, "Allegheny", nil).corr, 16)
        XCTAssertEqual(at(pa, "deer", YMD(2026, 11, 28), 40.44, -80.004, "Allegheny", nil).corr, 20)
        let off = at(pa, "deer", YMD(2027, 7, 10), 39.95, -75.16, "Philadelphia", nil)
        XCTAssertEqual(off.source, .reference); XCTAssertEqual(off.reg, .after); XCTAssertEqual(pa.regs.lastDay, YMD(2027, 6, 30))
        // nothing counts down to a shut day: Saturday night and all of Sunday point at Monday's open
        var spot = Spot(lat: hbg.0, lon: hbg.1, name: "Harrisburg"); spot.pick(pa.rule("waterfowl"))
        XCTAssertEqual(spot.stateRules?.code, "PA")
        let satNight = spot.status(at: sat.close.addingTimeInterval(600))!
        XCTAssertEqual(satNight.state, .after); XCTAssertEqual(satNight.target, mon.open); XCTAssertEqual(satNight.since, sat.close); XCTAssertNil(satNight.shut)
        let sunNoon = spot.status(at: Central.toDate(YMD(2026, 11, 15), minutes: 660))!
        XCTAssertEqual(sunNoon.state, .after); XCTAssertEqual(sunNoon.target, mon.open); XCTAssertEqual(sunNoon.since, sat.close)
        XCTAssertEqual(sunNoon.shut?.date, YMD(2026, 11, 15)); XCTAssertEqual(sunNoon.shut?.closed, true)
        let monEarly = spot.status(at: mon.open.addingTimeInterval(-600))!
        XCTAssertEqual(monEarly.state, .before); XCTAssertEqual(monEarly.since, sat.close); XCTAssertEqual(monEarly.target, mon.open)
        let tr = spot.transitions(from: Central.toDate(YMD(2026, 11, 14), minutes: 0), days: 3)
        XCTAssertEqual(tr, [sat.open, sat.close, mon.open, mon.close])

        // Missouri spring turkey: 1 p.m. on public land, sunset on private. Unanswered = public, the stricter.
        let jc = (38.5767, -92.1735), day = YMD(2027, 4, 20)
        let unasked = at(mo, "turkey", day, jc.0, jc.1, "Cole", nil), pub = at(mo, "turkey", day, jc.0, jc.1, "Cole", ["land": "public"]), priv = at(mo, "turkey", day, jc.0, jc.1, "Cole", ["land": "private"])
        XCTAssertEqual(unasked.answer, StateRules.Answer(id: "land", value: "public", assumed: true))
        XCTAssertEqual(pub.answer, StateRules.Answer(id: "land", value: "public", assumed: false))
        XCTAssertEqual([unasked.closeMin, pub.closeMin, priv.closeMin], [780, 780, 1190]); XCTAssertTrue(unasked.fixedClose); XCTAssertTrue(unasked.say); XCTAssertFalse(priv.fixedClose); XCTAssertFalse(priv.say)
        XCTAssertNotEqual(unasked, priv); XCTAssertNotEqual(unasked, pub)
        // an answer that isn't one of the options is no answer
        XCTAssertEqual(at(mo, "turkey", day, jc.0, jc.1, "Cole", ["land": "moon"]).answer?.assumed, true)
        // the public-land close is the standing rule, so it holds in a year whose dates aren't known
        XCTAssertEqual(at(mo, "turkey", YMD(2028, 4, 20), jc.0, jc.1, "Cole", nil).closeMin, 780)
        XCTAssertFalse(at(mo, "turkey", YMD(2028, 4, 20), jc.0, jc.1, "Cole", ["land": "private"]).fixedClose)
        // a rule that asks nothing carries no answer
        XCTAssertNil(at(mo, "deer", YMD(2026, 11, 14), jc.0, jc.1, "Cole", ["land": "private"]).answer)
        // Kentucky dove: 11 a.m. every day through Oct. 26 on WMAs and leased fields, on private land only Sept. 1
        let lou = (38.2527, -85.7585)
        XCTAssertEqual(at(ky, "dove", YMD(2026, 9, 15), lou.0, lou.1, "Jefferson", nil).openMin, 600)
        XCTAssertFalse(at(ky, "dove", YMD(2026, 9, 15), lou.0, lou.1, "Jefferson", ["land": "private"]).fixedOpen)
        XCTAssertEqual(at(ky, "dove", YMD(2026, 9, 1), lou.0, lou.1, "Jefferson", ["land": "private"]).openMin, 600)
        XCTAssertEqual(Fmt.time(at(ky, "dove", YMD(2026, 9, 15), lou.0, lou.1, "Jefferson", nil).open, tz: ClockZone.ET.timeZone), "11:00 a.m.")

        // the answer rides on the spot, per state, through a move and a save
        var s = Spot(lat: jc.0, lon: jc.1, name: "Jefferson City"); s.pick(mo.rule("turkey"))
        XCTAssertEqual(s.question()?.answer.assumed, true); XCTAssertEqual(s.question()?.choice.options.map(\.id), ["public", "private"])
        XCTAssertEqual(s.hours(on: day)?.closeMin, 780)
        s.answer("land", "private")
        XCTAssertEqual(s.question()?.answer, StateRules.Answer(id: "land", value: "private", assumed: false)); XCTAssertEqual(s.hours(on: day)?.closeMin, 1190)
        XCTAssertEqual(s.choices, ["MO": ["land": "private"]])
        var k = s.moved(lat: lou.0, lon: lou.1, name: "Louisville", gps: false); k.pick(ky.rule("dove"))
        XCTAssertEqual(k.question()?.answer.assumed, true, "Missouri's answer is not Kentucky's")
        let back = try! JSONDecoder().decode(Spot.self, from: JSONEncoder().encode(k)).moved(lat: jc.0, lon: jc.1, name: nil, gps: false)
        XCTAssertEqual(back.choices, ["MO": ["land": "private"]]); XCTAssertEqual(back.hours(on: day, rule: mo.rule("turkey"))?.closeMin, 1190)
        XCTAssertNil(Spot(lat: 44.52, lon: -89.57).question()); XCTAssertTrue(try! JSONDecoder().decode(Spot.self, from: Data(#"{"lat":44.5,"lon":-89.5,"ruleBy":{}}"#.utf8)).choices.isEmpty)
        // settings come from the rulebook, state by state: a question the rules ask, a county the clock line splits
        let sd = Rulebook.states["SD"]!, ne = Rulebook.states["NE"]!
        XCTAssertEqual(mo.settings.map(\.id), ["answer.land"]); XCTAssertEqual(ky.settings.map(\.id), ["answer.land"])
        XCTAssertEqual(sd.settings.map(\.id), ["clock"]); XCTAssertEqual(ne.settings.map(\.id), ["clock"])
        XCTAssertEqual(ne.settings[0].title, "Cherry County clock"); XCTAssertEqual(ne.settings[0].options.map(\.id), ["CT", "MT"]); XCTAssertEqual(ne.settings[0].fallback, "CT")
        XCTAssertEqual(mo.settings[0].fallback, "public"); XCTAssertTrue(mo.settings[0].detail.contains("Spring turkey"))
        XCTAssertTrue(Rulebook.states["OH"]!.settings.isEmpty)
        // Pennsylvania asks two (season audit, Dec. 2026): the September goose exception area and the fall turkey WMU group, each stricter answer first
        XCTAssertEqual(Set(pa.settings.map(\.id)), ["answer.goosearea", "answer.turkeywmu"])
        // 1.4 (all 50 states): the states whose answers or split clocks can be set in Settings
        XCTAssertEqual(Set(Rulebook.order.filter { !Rulebook.states[$0]!.settings.isEmpty }), ["MO", "KY", "SD", "NE", "PA", "MD", "NC", "VA", "HI", "MA", "FL", "WY", "AL", "CA", "RI", "TX", "TN", "CT", "DE", "NH", "NJ", "VT", "MT", "SC", "ID", "OR"])
        var t = Spot(lat: 44.52, lon: -89.57)   // set from anywhere: the settings are the state's, not the spot's
        XCTAssertTrue(t.customizedStates.isEmpty)
        t.set("private", for: mo.settings[0], in: "MO"); t.set("MT", for: ne.settings[0], in: "NE")
        XCTAssertEqual(t.customizedStates, ["MO", "NE"]); XCTAssertEqual(t.value(of: mo.settings[0], in: "MO"), "private")
        XCTAssertNil(t.value(of: sd.settings[0], in: "SD"), "Nebraska's clock is not South Dakota's")
        XCTAssertNil(t.splitClock, "and neither is Wisconsin's")
        let valentine = try! JSONDecoder().decode(Spot.self, from: JSONEncoder().encode(t)).moved(lat: 42.873, lon: -100.551, name: "Valentine", gps: false)
        XCTAssertEqual(valentine.splitClock, .MT); XCTAssertEqual(valentine.customizedStates, ["MO", "NE"])
        XCTAssertEqual(valentine.moved(lat: jc.0, lon: jc.1, name: nil, gps: false).hours(on: day, rule: mo.rule("turkey"))?.closeMin, 1190)
        t.set("CT", for: ne.settings[0], in: "NE"); XCTAssertEqual(t.customizedStates, ["MO"], "the state's own clock is not a change")
        t.set("moon", for: mo.settings[0], in: "MO"); XCTAssertNil(t.value(of: mo.settings[0], in: "MO"), "not one of the options")
        t.resetSettings(in: "MO"); XCTAssertTrue(t.customizedStates.isEmpty); XCTAssertTrue(t.choices.isEmpty)
        // a spot saved by 1.2's test builds kept one clock, South Dakota's
        let old = try! JSONDecoder().decode(Spot.self, from: Data(#"{"lat":44.354,"lon":-100.374,"ruleBy":{},"splitClock":"MT"}"#.utf8))
        XCTAssertEqual(old.splitClocks, ["SD": .MT]); XCTAssertEqual(old.splitClock, .MT)
        // every question's first option is the stricter one, every day of the regulation year (the web check proves it; here: it is declared)
        for (code, st) in Rulebook.states { for r in st.rules where r.choice != nil { XCTAssertNotNil(st.choice(for: r), "\(code).\(r.id) asks an undeclared question") } }
    }

    func testCarryingAPickAcrossTheLine() {
        for m in Self.C.match {
            XCTAssertEqual(Rulebook.states[m.to]!.match(id: m.id, kind: m.kind, carry: m.carry).id, m.got, "\(m.from).\(m.id) → \(m.to)")
        }
    }

    /// Spot-checks in plain words, so a broken fixture can't pass everything.
    func testKnownAnswers() {
        let nd = Rulebook.states["ND"]!, mi = Rulebook.states["MI"]!, wi = Rulebook.states["WI"]!
        // ND geese, a Tuesday in October: 2 p.m. close
        let g = LegalHours.make(nd, nd.rule("geese"), YMD(2026, 10, 13), lat: 46.81, lon: -100.78, area: .south, county: "Burleigh")!
        XCTAssertEqual(g.closeMin, 14 * 60); XCTAssertTrue(g.fixedClose)
        // ...and a Saturday: sunset
        let gs = LegalHours.make(nd, nd.rule("geese"), YMD(2026, 10, 17), lat: 46.81, lon: -100.78, area: .south, county: "Burleigh")!
        XCTAssertFalse(gs.fixedClose)
        // ND gun opener: noon
        XCTAssertEqual(LegalHours.make(nd, nd.rule("deer"), YMD(2026, 11, 6), lat: 46.81, lon: -100.78, area: .south, county: "Burleigh")!.openMin, 12 * 60)
        // MI: Marquette (zone C) shows Eastern; Iron Mountain (Dickinson, C) shows Central
        let mq = LegalHours.make(mi, mi.rule("deer"), YMD(2026, 11, 15), lat: 46.54, lon: -87.4, area: .south, county: "Marquette")!
        XCTAssertEqual(mq.miZone, "C"); XCTAssertEqual(mq.tzAbbrev, "ET")
        XCTAssertEqual(LegalHours.make(mi, mi.rule("deer"), YMD(2026, 11, 15), lat: 45.82, lon: -88.06, area: .south, county: "Dickinson")!.tzAbbrev, "CT")
        // WI pheasant opener 9 a.m.; coyote: no hours
        XCTAssertEqual(LegalHours.make(wi, wi.rule("pheasant"), YMD(2026, 10, 17), lat: 44.52, lon: -89.57, area: .south, county: "Portage")!.openMin, 9 * 60)
        XCTAssertNil(LegalHours.make(wi, wi.rule("nohours"), YMD(2026, 12, 1), lat: 44.52, lon: -89.57, area: .south, county: "Portage"))
        // where: Duluth is Minnesota, Superior is Wisconsin, Des Moines is Iowa, Jefferson City has no rules here
        XCTAssertEqual(Locator.locate(lat: 46.79, lon: -92.10).state, "MN")
        XCTAssertEqual(Locator.locate(lat: 46.72, lon: -92.10).state, "WI")
        XCTAssertEqual(Locator.locate(lat: 41.59, lon: -93.62).county, "Polk")
        XCTAssertEqual(Locator.locate(lat: 38.58, lon: -92.17).state, "MO"); XCTAssertNotNil(Rulebook.state("MO"))
        XCTAssertEqual(Locator.locate(lat: 35.15, lon: -90.05).state, "TN"); XCTAssertNotNil(Rulebook.state("TN"))
        XCTAssertEqual(Locator.locate(lat: 43.61, lon: -116.2).state, "ID"); XCTAssertNotNil(Rulebook.state("ID"))   // all 50 states live in 1.4
        XCTAssertEqual(Locator.locate(lat: 38.9072, lon: -77.0369).state, "DC"); XCTAssertNil(Rulebook.state("DC")) // DC is outline-only
        // border rivers: Cincinnati's riverfront is Ohio, Covington across it is Kentucky
        XCTAssertEqual(Locator.locate(lat: 39.1, lon: -84.51).county, "Hamilton"); XCTAssertEqual(Locator.locate(lat: 39.08, lon: -84.51).state, "KY")
        let sd = Rulebook.states["SD"]!
        // Stanley County (Fort Pierre): the zone line cuts it, so it reads Central unless the hunter sets
        // Mountain. Pierre, across the river, is Central whatever is set; Rapid City Mountain.
        let fp = Locator.locate(lat: 44.354, lon: -100.374).county
        XCTAssertEqual(fp, "Stanley"); XCTAssertTrue(sd.isSplit(county: fp)); XCTAssertEqual(sd.splitCounties, ["Stanley"])
        XCTAssertFalse(sd.isSplit(county: "Pennington")); XCTAssertFalse(sd.isSplit(county: nil))
        XCTAssertEqual(sd.keptZones, [.CT, .MT]); XCTAssertEqual(Rulebook.states["IN"]!.keptZones, [.ET, .CT])
        let pierre = Locator.locate(lat: 44.368, lon: -100.351).county
        for pick in [ClockZone?.none, .CT, .MT, .ET] {
            XCTAssertEqual(sd.shownZone(county: fp, split: pick), pick == .MT ? .MT : .CT)   // Eastern isn't a South Dakota clock
            XCTAssertEqual(sd.shownZone(county: pierre, split: pick), .CT)
            XCTAssertEqual(sd.shownZone(county: "Pennington", split: pick), .MT)
        }
        // the setting rides on the spot, through a move and a save; the instant never moves (10 a.m. Central)
        var spot = Spot(lat: 44.354, lon: -100.374, name: "Fort Pierre"); spot.pick(sd.rule("pheasant"))
        let day = YMD(2026, 10, 20), central = spot.hours(on: day)!
        spot.splitClock = .MT
        let mountain = spot.hours(on: day)!
        XCTAssertEqual([central.tzAbbrev, mountain.tzAbbrev], ["CT", "MT"])
        XCTAssertEqual(central.open, mountain.open); XCTAssertEqual(central.close, mountain.close); XCTAssertEqual(central.openMin, 600)
        XCTAssertEqual(Fmt.time(central.open, tz: central.tz), "10:00 a.m."); XCTAssertEqual(Fmt.time(mountain.open, tz: mountain.tz), "9:00 a.m.")
        let saved = try! JSONDecoder().decode(Spot.self, from: JSONEncoder().encode(spot.moved(lat: 44.08, lon: -103.23, name: "Rapid City", gps: false)))
        XCTAssertEqual(saved.splitClock, .MT)
        XCTAssertNil(try! JSONDecoder().decode(Spot.self, from: Data(#"{"lat":44.5,"lon":-89.5,"ruleBy":{}}"#.utf8)).splitClock)
        // nowhere whose clock is the hunter's choice may have a rule whose instant depends on the zone
        for (code, st) in Rulebook.states {
            for county in st.splitCounties {
                for r in st.rules where !r.none {
                    for d in [YMD(2026, 10, 10), YMD(2026, 10, 20), YMD(2027, 4, 20)] {
                        let at = st.keptZones.map { z in LegalHours.make(st, r, d, lat: 44.354, lon: -100.374, area: .south, county: county, splitClock: z).map { [$0.open, $0.close] } }
                        XCTAssertTrue(at.allSatisfy { $0 == at[0] }, "\(code) \(county) \(r.id)")
                    }
                }
            }
        }
    }

    /// A shut day with no open day within the countdown's month on one side reads "closed", not
    /// "outside the map" (simulator pass 2026-12-09): Colorado's light geese west of I-25 are shut
    /// Feb. 15-Apr. 30, 2027 (Fort Collins); east of I-25 (Sterling) the conservation order is open.
    func testLongShutReadsClosed() throws {
        let co = try XCTUnwrap(Rulebook.state("CO"))
        var fc = Spot(lat: 40.5853, lon: -105.0844, name: "Fort Collins"); fc.pick(co.rule("lightgoose"))
        XCTAssertNil(fc.status(at: Date(timeIntervalSince1970: 1803909600)))   // 2027-03-01 14:00 UTC
        XCTAssertEqual(fc.standstill(on: YMD(2027, 3, 1))?.kind, .closed)
        var st = Spot(lat: 40.6255, lon: -103.2077, name: "Sterling"); st.pick(co.rule("lightgoose"))
        XCTAssertNil(st.standstill(on: YMD(2027, 3, 1)))
        XCTAssertEqual(st.hours(on: YMD(2027, 3, 1))?.closed, false)
    }

    /// End-to-end Spot lookup (without pre-passed zones) for every zone-driven table and clock
    /// state added in 1.4: UT digitized bands, WA PCT/White Salmon split, NV West Wendover tzZones,
    /// ID Salmon River split, and OR Malheur T.35S split.
    func testSpotZonesAndTableStatesEndToEnd() throws {
        // UT: turkey has no seasonBy/adjust.zone, only tableBook.slc.byZone (+5 vs -10 bands)
        let ut = try XCTUnwrap(Rulebook.state("UT"))
        var stg = Spot(lat: 37.0965, lon: -113.5684, name: "St. George"); stg.pick(ut.rule("turkey"))
        var vrn = Spot(lat: 40.4555, lon: -109.5287, name: "Vernal"); vrn.pick(ut.rule("turkey"))
        let hStg = try XCTUnwrap(stg.hours(on: YMD(2027, 5, 1)))
        let hVrn = try XCTUnwrap(vrn.hours(on: YMD(2027, 5, 1)))
        XCTAssertEqual(hStg.corr, 5); XCTAssertEqual(hVrn.corr, -10)
        XCTAssertEqual(hStg.openMin - hVrn.openMin, 15)

        // WA: deer has no adjust.zone, only tableBook.game.byZone (Western vs Eastern WA)
        let wa = try XCTUnwrap(Rulebook.state("WA"))
        var sea = Spot(lat: 47.6062, lon: -122.3321, name: "Seattle"); sea.pick(wa.rule("deer"))
        var spk = Spot(lat: 47.6588, lon: -117.4260, name: "Spokane"); spk.pick(wa.rule("deer"))
        let hSea = try XCTUnwrap(sea.hours(on: YMD(2026, 11, 25)))
        let hSpk = try XCTUnwrap(spk.hours(on: YMD(2026, 11, 25)))
        XCTAssertEqual(hSea.openMin, 420 + 120); XCTAssertEqual(hSpk.openMin, 410 + 120)

        // NV: West Wendover sits on Mountain time via tzZones (both hours and displayTimeZone)
        let ww = Spot(lat: 40.7440, lon: -114.0780, name: "West Wendover")
        let elk = Spot(lat: 40.8324, lon: -115.7631, name: "Elko")
        XCTAssertEqual(ww.displayTimeZone, ClockZone.MT.timeZone)
        XCTAssertEqual(elk.displayTimeZone, ClockZone.PT.timeZone)
        XCTAssertEqual(ww.hours(on: YMD(2026, 10, 17))?.clockZone, .MT)
        XCTAssertEqual(elk.hours(on: YMD(2026, 10, 17))?.clockZone, .PT)

        // ID: Idaho County splits across Salmon River (Grangeville PT north col, Riggins MT sw col)
        let id = try XCTUnwrap(Rulebook.state("ID"))
        var grg = Spot(lat: 45.9266, lon: -116.1224, name: "Grangeville"); grg.pick(id.rule("waterfowl"))
        var rig = Spot(lat: 45.4100, lon: -116.3150, name: "Riggins"); rig.pick(id.rule("waterfowl"))
        XCTAssertEqual(grg.displayTimeZone, ClockZone.PT.timeZone)
        XCTAssertEqual(rig.displayTimeZone, ClockZone.MT.timeZone)
        XCTAssertEqual(grg.hours(on: YMD(2026, 9, 1))?.openMin, 338 + 120)
        XCTAssertEqual(rig.hours(on: YMD(2026, 9, 1))?.openMin, 398 + 60)

        // OR: Malheur County splits across T.35S (Ontario MT col, McDermitt PT Zone D col)
        let or_ = try XCTUnwrap(Rulebook.state("OR"))
        var ont = Spot(lat: 44.0266, lon: -116.9629, name: "Ontario"); ont.pick(or_.rule("waterfowl"))
        var mcd = Spot(lat: 42.0050, lon: -117.7170, name: "McDermitt"); mcd.pick(or_.rule("waterfowl"))
        XCTAssertEqual(ont.displayTimeZone, ClockZone.MT.timeZone)
        XCTAssertEqual(mcd.displayTimeZone, ClockZone.PT.timeZone)
        XCTAssertEqual(ont.hours(on: YMD(2026, 9, 1))?.openMin, 401 + 60)
        XCTAssertEqual(mcd.hours(on: YMD(2026, 9, 1))?.openMin, 346 + 120)
    }

}
