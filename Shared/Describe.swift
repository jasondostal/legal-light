import Foundation
import HoursCore
import SwiftUI

/// Words about a spot's hours, shared by the app, the widgets and the Live
/// Activity, so every surface says the same thing the same way.
enum Describe {
    /// Rulebook text carries <b>…</b> (written for the web page): bold it, drop any other tag.
    static func rich(_ html: String) -> AttributedString {
        var out = AttributedString()
        var bold = false
        var rest = Substring(html)
        while !rest.isEmpty {
            guard let lt = rest.firstIndex(of: "<") else { out += piece(rest, bold); break }
            out += piece(rest[..<lt], bold)
            guard let gt = rest[lt...].firstIndex(of: ">") else { out += piece(rest[lt...], bold); break }
            let tag = rest[rest.index(after: lt)..<gt].lowercased()
            if tag == "b" || tag == "strong" { bold = true } else if tag == "/b" || tag == "/strong" { bold = false }
            rest = rest[rest.index(after: gt)...]
        }
        return out
    }
    private static func piece(_ s: Substring, _ bold: Bool) -> AttributedString {
        var a = AttributedString(String(s))
        if bold { a.inlinePresentationIntent = .stronglyEmphasized }
        return a
    }
    static func plain(_ html: String) -> String { String(rich(html).characters) }

    /// The agency whose regulations govern, for the fine print.
    static func agency(_ code: String?) -> String {
        switch code {
        case "WI": return "the Wisconsin DNR"
        case "MN": return "the Minnesota DNR"
        case "ND": return "North Dakota Game and Fish"
        case "IL": return "the Illinois DNR"
        case "MI": return "the Michigan DNR"
        case "IA": return "the Iowa DNR"
        case "SD": return "South Dakota Game, Fish and Parks"
        case "IN": return "the Indiana DNR"
        case "OH": return "the Ohio Division of Wildlife"
        default: return "your state's wildlife agency"
        }
    }

    /// What a date outside the regulation year doesn't get.
    static let generalOnly = "the general rule only: no season dates, opening-day starts or early closes"

    /// The app itself is behind: today is past the regulation year its rules
    /// for this state were read from. Only an update fixes that.
    static func behind(_ s: StateRules?, now: Date) -> Bool {
        s?.regs.standing(Central.today(now)) == .after
    }

    /// The line that belongs with hours from outside the regulation year
    /// (may hold <b>); nil inside it.
    static func regsLine(_ h: LegalHours) -> String? {
        guard h.reg != .current, let g = Rulebook.states[h.state]?.regs else { return nil }
        return h.reg == .after
            ? "<b>Past the \(g.label) regulations</b> this app carries (through \(Fmt.date(g.lastDay))). These times are \(generalOnly)."
            : "<b>Before the \(g.label) regulations</b> this app carries (from \(Fmt.date(g.firstDay))). These times are \(generalOnly)."
    }

    /// The lines that belong next to the big number when today isn't the usual
    /// rule or the land can change it (web: renderAlert).
    static func notes(spot: Spot, h: LegalHours) -> [String] {
        var out: [String] = []
        if let line = regsLine(h) { out.append(line) }
        // the clock in the hunter's hand isn't the one these times are read on
        let now = Clock.now, ahead = (ClockZone.device().secondsFromGMT(for: now) - h.tz.secondsFromGMT(for: now)) / 60
        if ahead != 0 {
            let hrs = abs(ahead) % 60 == 0 ? (abs(ahead) == 60 ? "an hour" : "\(abs(ahead) / 60) hours") : "\(abs(ahead)) minutes"
            out.append("<b>These times are \(h.clockZone.name) time.</b> This device's clock is \(hrs) \(ahead > 0 ? "ahead of" : "behind") that.")
        }
        if let st = Rulebook.states[h.state], st.isSplit(county: h.county), let why = st.tzSplitNote {
            #if os(watchOS)
            let whereToSet = "Set the clock in Legal Light's settings on your phone."
            #else
            let whereToSet = "Set the clock in Settings."
            #endif
            out.append(why + " These times are <b>\(h.clockZone.name)</b>. " + whereToSet)
        }
        let hits = Locator.sites(h.state, rule: h.rule.id, h.date, lat: spot.lat, lon: spot.lon)
        for s in hits {
            let t = s.closeMin == 720 ? "noon." : s.closeMin.map { Fmt.minutes($0) } ?? ""
            let tail = s.today == nil || s.closeMin == nil ? "." : s.today! ? ". <b>Today it closes at \(t)</b>" : ". Not today."
            out.append("<b>\(s.name):</b> " + (s.unit.map { "if you're on \($0), " } ?? "inside its posted boundary, ") + s.text + tail)
        }
        if let why = h.why, h.fixedOpen || h.fixedClose { out.append(why) }
        // a known site's own line replaces the general Illinois site note
        if let site = h.site, !(h.rule.siteKnown && !hits.isEmpty) { out.append(site) }
        if h.method == .mitable, let county = h.county, let z = h.miZone {
            let w = spot.whereabouts
            let km = Locator.miLineKm(lat: spot.lat, lon: spot.lon, county: county)
            if w.snapped {
                out.append("On the water: zone \(z) comes from the nearest county, \(county). Zone lines on the lakes are only drawn on the DNR's map.")
            } else if km < 1.5 {
                out.append("You're \(km < 0.1 ? "right at" : String(format: "%.1f km from", km)) a zone line. Michigan's zones follow county lines: you're in \(county) County, zone \(z). The next county over is 6 minutes different.")
            }
        }
        if let n = Rulebook.states[h.state]?.stateNote { out.append(n) }
        return out
    }

    /// One line on how today's times were made, for the Live Activity and
    /// widgets: "Zone C +8 · southern table", "Marquette Co. · zone C +12 · ET".
    static func methodLine(_ h: LegalHours) -> String {
        switch h.method {
        case .wi:
            guard let w = h.wi else { return "Wisconsin table" }
            return "Zone \(w.zone.id) +\(w.zone.minutes) · \(w.area.rawValue)ern table"
        case .mitable:
            let c = h.county.map { "\($0) Co. · " } ?? ""
            return "\(c)zone \(h.miZone ?? "?") +\(h.miZoneMinutes) · \(h.tzAbbrev)"
        case .bismarck:
            let corr = h.corr == 0 ? "" : " \(h.corr > 0 ? "+" : "−")\(abs(h.corr)) min"
            return "Bismarck table\(corr) · Central time"
        case .local:
            return h.clockZone == .CT ? "Sun at your spot" : "Sun at your spot · \(h.tzAbbrev)"
        }
    }

    /// The big-card explanation, two lines: the rule, and where the numbers came from.
    static func how(_ h: LegalHours) -> (rule: String, method: String, source: String) {
        let rule = "\(h.rule.short): \(h.rule.rule)."
        let st = Rulebook.states[h.state]
        switch h.method {
        case .wi:
            guard let w = h.wi else { return (rule, "", "") }
            let ref = w.area == .north ? "Powers, MI" : "Sheboygan"
            let method = "\(w.area.name) area (\(ref) table), zone \(w.zone.id) (\(w.zone.desc))" + (w.zone.minutes > 0 ? ", table +\(w.zone.minutes) min." : ", table as printed.")
            let source = h.source == .dnr ? "Read from the DNR's published \(String(h.date.y)) table."
                : "No DNR table in the app for \(String(h.date.y)): computed the DNR's way, usually exact, at most a minute off."
            return (rule, method, source)
        case .mitable:
            let zone = h.miZoneMinutes > 0 ? "Zone A table +\(h.miZoneMinutes) min" : "Zone A table as printed"
            let clock = h.tzAbbrev == "CT" ? "Central time" : "Eastern time"
            // off the printed tables the zone doesn't apply: it's the sun at your spot
            let method = h.source == .local ? "\(h.county ?? "?") County, \(clock)."
                : "\(h.county ?? "?") County, zone \(h.miZone ?? "?") (\(zone)), " + (h.tzAbbrev == "CT" ? "Central time (the printed Eastern time minus an hour)." : "Eastern time.")
            let source = h.source == .table ? "Read from the Michigan DNR's printed 2026-27 Zone A table." : "No printed table covers this date: sunrise and sunset at your spot, as the digest says to use."
            return (rule, method, source)
        case .bismarck:
            let base = h.source == .table ? "NDGF's printed Bismarck table" : "Bismarck's sun, computed (outside the printed table's Aug. 15-Jan. 4 dates; can differ by 1-3 min)"
            let corr = h.corr == 0 ? "" : ", \(h.corr > 0 ? "+" : "−")\(abs(h.corr)) min for \(h.corr > 0 ? "west" : "east") of Bismarck"
            return (rule, base + corr + ", Central time.", st.map { plain($0.fidelityText) } ?? "")
        case .local:
            // say which clock where the state keeps two, or isn't Central
            let clock = h.clockZone != .CT || (st?.keepsTwoClocks ?? false) ? ", \(h.clockZone.name) time" : ""
            return (rule, "Sunrise and sunset at your spot\(clock).", st.map { plain($0.fidelityText) } ?? "")
        }
    }
}

extension Fmt {
    /// A time in the clock these hours are printed in.
    static func time(_ d: Date?, _ h: LegalHours?, bare: Bool = false) -> String {
        time(d, tz: h?.tz ?? Central.zone, bare: bare)
    }
}
