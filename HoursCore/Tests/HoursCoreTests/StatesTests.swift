import XCTest
@testable import HoursCore

/// The multi-state rulebook against the ducktyping web page's own answers
/// (Fixtures/states-cases.json, from tools/gen-data.mjs): which state and
/// county a point is in, every rule's hours in all five states over dates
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
            let sites: [String]?
        }
        struct SHit: Decodable { let id: String; let today: Bool?; let closeMin: Int?; let text: String }
        struct S: Decodable { let st: String; let lat, lon: Double; let rule: String; let ymd: YMD; let hits: [SHit] }
        struct M: Decodable { let from: String; let id: String; let kind: String; let to: String; let got: String }
        let `where`: [W]; let hours: [H]; let sites: [S]; let match: [M]
    }
    static let C = HoursCoreTests.fixture("states-cases", Cases.self)

    func testEveryJSAdjustIsPorted() {
        var js: Set<String> = []
        for (st, s) in Rulebook.states { for r in s.rules where r.adjusts { js.insert("\(st).\(r.id)") } }
        XCTAssertEqual(js, HuntRule.ported, "a rule in shooting-hours-states.js has an adjust() HoursCore doesn't port (or the reverse)")
        XCTAssertEqual(Rulebook.order, ["WI", "MN", "ND", "IL", "MI"])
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
                    && h.corr == (c.corr ?? 0) && r.inSeason(c.ymd) == c.inSeason
                if c.st == "MI" { ok = ok && h.miZone == c.zone && h.tzAbbrev == c.tz }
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
        // where: Duluth is Minnesota, Superior is Wisconsin, Des Moines is outside the five
        XCTAssertEqual(Locator.locate(lat: 46.79, lon: -92.10).state, "MN")
        XCTAssertEqual(Locator.locate(lat: 46.72, lon: -92.10).state, "WI")
        XCTAssertNil(Rulebook.state(Locator.locate(lat: 41.59, lon: -93.62).state))
    }
}
