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

    /// A label set mid-sentence: "Public land" → "public land", but "WMA or leased dove field" keeps its capitals.
    static func midSentence(_ s: String) -> String {
        let two = Array(s.prefix(2))
        return two.count == 2 && two[1].isUppercase ? s : s.prefix(1).lowercased() + s.dropFirst()
    }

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
        case "MO": return "the Missouri Department of Conservation"
        case "NE": return "Nebraska Game and Parks"
        case "KY": return "Kentucky Fish and Wildlife"
        case "PA": return "the Pennsylvania Game Commission"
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

    /// A day with nothing to count down to: the headline, the big word, the line under it,
    /// and whether the day is shut (the colour of bad news) or free.
    static func standstill(_ s: Standstill) -> (head: String, big: String, sub: String, shut: Bool) {
        switch s.kind {
        case .anyTime: return ("NO SHOOTING HOURS", "Any time", "day or night", false)
        case .closed: return ("CLOSED TODAY", "Closed", s.why.map(plain) ?? "not open today", true)
        case .noSunrise: return ("NO SUNRISE TODAY", "No light", "The sun stays down here today: no legal shooting time.", true)
        case .sunUp: return ("SUN UP ALL DAY", "Any time", "The sun does not set here today, so this rule sets no times.", false)
        }
    }

    /// Tribal land at the spot: a warning beside the hours, never a change to them (many
    /// reservations hold land that is not tribal). May hold <b>.
    static func tribalLine(lat: Double, lon: Double, state: String?) -> String? {
        guard let name = Locator.tribal(lat: lat, lon: lon) else { return nil }
        let whose = state.flatMap { Rulebook.states[$0]?.name }.map { "\($0)'s" } ?? "the state's"
        return "<b>Tribal land: \(name).</b> This spot is inside its outer boundary. On tribal and trust land the tribe sets the hunting rules and hours, and a state license may not be valid there. These times are \(whose), which still apply to other land inside the boundary."
    }

    /// What a land rule comes to today, after its standing text (web: siteToday). Times are
    /// read on the clock the hours are shown in.
    static func siteToday(_ s: Locator.SiteHit, _ h: LegalHours) -> String {
        guard let today = s.today else { return "" }
        if s.closed { return " <b>Not a hunt day here today.</b>" }
        if !today { return " Not today." }
        func t(_ m: Int?) -> String? {
            m.map { min in
                let s = Fmt.time(Central.toDate(h.date, minutes: min), h)
                return s == "12:00 p.m." ? "noon" : String(s.dropLast())   // "2:00 p.m": the sentence brings its own full stop
            }
        }
        switch (t(s.openMin), t(s.closeMin)) {
        case let (o?, c?): return " <b>Today it runs \(o) to \(c).</b>"
        case let (o?, nil): return " <b>Today it opens at \(o).</b>"
        case let (nil, c?): return " <b>Today it closes at \(c).</b>"
        default: return ""
        }
    }

    /// The lines that belong next to the big number when today isn't the usual
    /// rule or the land can change it (web: renderAlert).
    /// `shut`: today, when the rule is shut today and `h` is the next day it opens.
    static func notes(spot: Spot, h: LegalHours, shut: LegalHours? = nil) -> [String] {
        var out: [String] = []
        // out of season at this spot today: said first, right under the countdown (it used to sit at the end of the
        // rule's note, below the fold; simulator pass 2026-12-09). Land deciding the claim says so in its own line.
        if let c = spot.seasonClaim(on: h.date, rule: h.rule), c.inSeason == false, c.site == nil {
            out.append("<b>Out of season here today.</b> These are the legal hours for the day; the season for this game is closed.")
        }
        if let shut, let why = shut.why { out.append(why) }
        if let line = regsLine(h) { out.append(line) }
        // the one thing the app can't know, when the stricter answer is standing in and changes this day's times
        if let a = h.answer, a.assumed, spot.answerMatters(on: h.date, rule: h.rule), let q = Rulebook.states[h.state]?.choices[a.id], let first = q.options.first {
            #if os(watchOS)
            let whereToSet = "Somewhere else? Say so in Legal Light on your phone."
            #else
            let whereToSet = "Somewhere else? Say so under Hunting."
            #endif
            out.append("<b>Counting \(midSentence(first.label)),</b> the stricter answer. " + whereToSet)
        }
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
        if let line = tribalLine(lat: spot.lat, lon: spot.lon, state: h.state) { out.append(line) }
        let hits = Locator.sites(h.state, rule: h.rule.id, h.date, lat: spot.lat, lon: spot.lon, county: h.county,
                                 zones: Locator.zones(h.state, lat: spot.lat, lon: spot.lon), choices: spot.choices[h.state])
        for s in hits {
            // a day told on the land (a youth-only day on one area): said with the land's line, as a statewide told day is
            out.append("<b>\(s.name):</b> " + (s.unit.map { "if you're on \($0), " } ?? "inside its posted boundary, ") + s.text + (s.text.hasSuffix(".") || s.text.hasSuffix(".</b>") ? "" : ".") + siteToday(s, h)
                       + (s.tell.isEmpty ? "" : " " + s.tell.joined(separator: " ")))
        }
        if let why = h.why, h.fixedOpen || h.fixedClose || h.say { out.append(why) }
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
        // the state's clock note only where this county is the exception to it
        // (a Central county in Kentucky); everywhere else the method line names
        // the clock and the note sits in the fine print (Jason, 2026-12-05)
        if let st = Rulebook.states[h.state], let n = st.stateNote,
           st.keepsOtherClock(county: h.county), !st.isSplit(county: h.county) { out.append(n) }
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
        case .meridian:
            return "\(h.source == .table ? "Regulation table" : "Philadelphia's sun")\(h.corr > 0 ? " +\(h.corr) min" : "") · \(h.tzAbbrev)"
        }
    }

    /// The big-card explanation, two lines: the rule, and where the numbers came from.
    static func how(_ h: LegalHours) -> (rule: String, method: String, source: String) {
        let rule = "\(h.rule.short): \(h.rule.rule)."
        let st = Rulebook.states[h.state]
        let year = st?.regs.label ?? String(h.date.y)
        switch h.method {
        case .wi:
            guard let w = h.wi else { return (rule, "", "") }
            let ref = w.area == .north ? "Powers, MI" : "Sheboygan"
            let method = "\(w.area.name) area (\(ref) table), zone \(w.zone.id) (\(w.zone.desc))" + (w.zone.minutes > 0 ? ", table +\(w.zone.minutes) min." : ", table as printed.")
            let source = h.source == .dnr ? "Read from the DNR's published \(String(h.date.y)) table."
                : "No \(String(h.date.y)) DNR table in the app: computed the DNR's way, within a minute."
            return (rule, method, source)
        case .mitable:
            let zone = h.miZoneMinutes > 0 ? "Zone A table +\(h.miZoneMinutes) min" : "Zone A table as printed"
            let clock = h.tzAbbrev == "CT" ? "Central time" : "Eastern time"
            // off the printed tables the zone doesn't apply: it's the sun at your spot
            let method = h.source == .local ? "\(h.county ?? "?") County, \(clock)."
                : "\(h.county ?? "?") County, zone \(h.miZone ?? "?") (\(zone)), " + (h.tzAbbrev == "CT" ? "Central time (the printed Eastern time minus an hour)." : "Eastern time.")
            let source = h.source == .table ? "Read from the DNR's printed \(year) Zone A table." : "No printed table for this date: the sun at your spot."
            return (rule, method, source)
        case .bismarck:
            let table = h.source == .table
            let corr = h.corr == 0 ? "" : ", \(h.corr > 0 ? "+" : "−")\(abs(h.corr)) min for \(h.corr > 0 ? "west" : "east") of Bismarck"
            return (rule, (table ? "NDGF's printed Bismarck table" : "Bismarck's sun, computed") + corr + ", Central time.",
                    table ? "Read from NDGF's printed \(year) table." : "Outside the printed table's dates: can differ by 1-3 min.")
        case .local:
            // say which clock where the state keeps two, or isn't Central; where
            // the rule comes from is in the fine print at the bottom
            let clock = h.clockZone != .CT || (st?.keepsTwoClocks ?? false) ? ", \(h.clockZone.name) time" : ""
            return (rule, "Sunrise and sunset at your spot\(clock).", "")
        case .meridian:
            let table = h.source == .table
            let corr = h.corr > 0 ? " +\(h.corr) min (west of the 75th meridian)" : " as printed (east of the 76th meridian)"
            return (rule, (table ? "Philadelphia weekly table" : "Philadelphia's sun, computed,") + corr + ", Eastern time.",
                    table ? "Read from the table in the \(year) regulations." : "Outside the printed \(year) table: can differ by a few min.")
        }
    }

    /// The whole story of how a state's times are made, for the fine print:
    /// the source and its caveats, then the state's clock note.
    static func fidelity(_ st: StateRules) -> [String] { [st.fidelityText] + (st.stateNote.map { [$0] } ?? []) }

    /// A rule in words, short enough for one line of a menu: "30 min before
    /// sunrise to sunset". A long rule keeps its first clause and an ellipsis;
    /// the note under the picker has the rest.
    static func ruleLine(_ rule: String, limit: Int = 52) -> String {
        var s = rule.replacingOccurrences(of: "minutes", with: "min")
        guard s.count > limit else { return s }
        for cut in [";", ","] where s.count > limit {
            if let i = s.firstIndex(of: Character(cut)) { s = String(s[..<i]) }
        }
        return s + (s.hasSuffix(".") ? " …" : "…")
    }
}

extension Fmt {
    /// A time in the clock these hours are printed in.
    static func time(_ d: Date?, _ h: LegalHours?, bare: Bool = false) -> String {
        time(d, tz: h?.tz ?? Central.zone, bare: bare)
    }
}
