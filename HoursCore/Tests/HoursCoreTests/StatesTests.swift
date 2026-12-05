import XCTest
@testable import HoursCore

/// The multi-state rulebook against the ducktyping web page's own answers
/// (Fixtures/states-cases.json, from tools/gen-data.mjs): which state and
/// county a point is in, every rule's hours in all nine states over dates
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
        }
        struct SHit: Decodable { let id: String; let today: Bool?; let closeMin: Int?; let text: String }
        struct S: Decodable { let st: String; let lat, lon: Double; let rule: String; let ymd: YMD; let hits: [SHit] }
        struct M: Decodable { let from: String; let id: String; let kind: String; let to: String; let got: String }
        let `where`: [W]; let hours: [H]; let sites: [S]; let match: [M]; let pinned: [H]; let nextMatch: [M]
    }
    static let C = HoursCoreTests.fixture("states-cases", Cases.self)

    /// Every date in the rulebook carries its year and sits inside its
    /// state's regulation year: a date left behind at the yearly refresh, or
    /// a typo'd one, fails here.
    func testEveryDateSitsInItsRegulationYear() {
        XCTAssertEqual(Rulebook.order, ["WI", "MN", "ND", "IL", "MI", "IA", "SD", "IN", "OH"])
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
            dates += st.ndDeerFix.keys.map { ("deerFix", $0) }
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

    func testHoursMatchTheWebPage() {
        var bad = 0, n = 0
        for c in Self.C.hours {
            n += 1
            let st = Rulebook.states[c.st]!, r = st.rule(c.rule)
            XCTAssertEqual(r.id, c.rule)
            let h = LegalHours.make(st, r, c.ymd, lat: c.lat, lon: c.lon, area: Area(rawValue: c.area ?? "south") ?? .south, county: c.county)
            var ok: Bool
            if c.none == true { ok = h == nil && r.none }
            else if c.nil == true { ok = h == nil }
            else if let h {
                ok = h.openMin == c.openMin && h.closeMin == c.closeMin && h.open.ms == c.open && h.close.ms == c.close
                    && h.source.rawValue == c.source && h.method.rawValue == c.method
                    && h.fixedOpen == c.fixedOpen && h.fixedClose == c.fixedClose && h.why == c.why && h.site == c.site
                    && h.corr == (c.corr ?? 0) && r.inSeason(c.ymd) == c.inSeason && h.reg.rawValue == c.reg
                if c.st == "MI" { ok = ok && h.miZone == c.zone }
                if c.st != "WI" { ok = ok && h.tzAbbrev == c.tz }
                if c.st == "WI" { ok = ok && h.wi?.zone.id == c.zone }
                if let want = c.sites {
                    let got = Locator.sites(c.st, rule: r.id, c.ymd, lat: c.lat, lon: c.lon)
                        .map { $0.id + ($0.today == nil ? "?" : $0.today! ? "" : "-") + "@" + ($0.closeMin.map(String.init) ?? "null") }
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

    func testSitesWithTheirOwnHours() {
        var bad = 0, hits = 0, ilHits = 0
        for c in Self.C.sites {
            let got = Locator.sites(c.st, rule: c.rule, c.ymd, lat: c.lat, lon: c.lon)
            hits += got.count
            if c.st == "IL" { ilHits += got.count }
            let a = got.map { "\($0.id)/\(String(describing: $0.today))/\(String(describing: $0.closeMin))/\($0.text)" }
            let b = c.hits.map { "\($0.id)/\(String(describing: $0.today))/\(String(describing: $0.closeMin))/\($0.text)" }
            if a != b { bad += 1; if bad < 10 { XCTFail("site \(c.rule) \(c.ymd) @\(c.lat),\(c.lon): \(b) vs \(a)") } }
        }
        XCTAssertEqual(bad, 0)
        XCTAssertGreaterThan(hits, 50)
        XCTAssertEqual(Rulebook.sites["WI"]?.count, 23)
        XCTAssertGreaterThanOrEqual(Rulebook.sites["IL"]?.count ?? 0, 60)
        XCTAssertGreaterThan(ilHits, 50)
        XCTAssertTrue(Rulebook.states["IL"]!.rule("waterfowl").siteKnown)
        XCTAssertGreaterThanOrEqual(Rulebook.sites["MI"]?.count ?? 0, 7)
        XCTAssertEqual(Rulebook.sites["ND"]?.count, 2)
        XCTAssertTrue(Self.C.sites.contains { $0.st == "ND" && $0.hits.contains { $0.closeMin == nil } }, "closures checked")
    }

    /// Iowa, South Dakota, Indiana and Ohio with the county given: clock zones
    /// by county, South Dakota's Central-time pheasant start, Ohio's noon
    /// turkey close by zone. (A state still in draft, `Rulebook.next`, is
    /// pinned the same way before the region data has its counties.)
    func testClockLinesAndCountyRules() {
        let all = Rulebook.states.merging(Rulebook.next, uniquingKeysWith: { a, _ in a })
        XCTAssertTrue(Rulebook.next.isEmpty && Rulebook.nextOrder.isEmpty, "no state in draft")
        var bad = 0
        for c in Self.C.pinned {
            let st = all[c.st]!, r = st.rule(c.rule)
            XCTAssertEqual(r.id, c.rule)
            let h = LegalHours.make(st, r, c.ymd, lat: c.lat, lon: c.lon, area: .south, county: c.county)
            var ok: Bool
            if c.none == true { ok = h == nil && r.none }
            else if c.nil == true { ok = h == nil }
            else if let h {
                ok = h.openMin == c.openMin && h.closeMin == c.closeMin && h.open.ms == c.open && h.close.ms == c.close
                    && h.source.rawValue == c.source && h.method.rawValue == c.method
                    && h.fixedOpen == c.fixedOpen && h.fixedClose == c.fixedClose && h.why == c.why && h.site == c.site
                    && r.inSeason(c.ymd) == c.inSeason && h.reg.rawValue == c.reg && h.tzAbbrev == c.tz
            } else { ok = false }
            if !ok {
                bad += 1
                if bad < 12 { XCTFail("\(c.st) \(c.rule) \(c.ymd) \(c.county ?? "?"): js \(c.openMin ?? -1)-\(c.closeMin ?? -1) \(c.tz ?? "") why=\(c.why ?? "-") vs swift \(h?.openMin ?? -1)-\(h?.closeMin ?? -1) \(h?.tzAbbrev ?? "") why=\(h?.why ?? "-")") }
            }
        }
        XCTAssertEqual(bad, 0, "of \(Self.C.pinned.count)")
        XCTAssertGreaterThan(Self.C.pinned.count, 5000)
        for st in ["IA", "SD", "IN", "OH"] { XCTAssertTrue(Self.C.pinned.contains { $0.st == st && $0.none != true }, "no cases for \(st)") }
        for m in Self.C.nextMatch { XCTAssertEqual(all[m.to]!.match(id: m.id, kind: m.kind).id, m.got, "\(m.from).\(m.id) → \(m.to)") }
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

    func testCarryingAPickAcrossTheLine() {
        for m in Self.C.match {
            XCTAssertEqual(Rulebook.states[m.to]!.match(id: m.id, kind: m.kind).id, m.got, "\(m.from).\(m.id) → \(m.to)")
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
        XCTAssertEqual(Locator.locate(lat: 38.58, lon: -92.17).state, "MO"); XCTAssertNil(Rulebook.state("MO"))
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
}
