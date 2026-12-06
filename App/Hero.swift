import SwiftUI
import HoursCore

/// How the top of the main card tells the time (Jason, 2026-12-05: not
/// everyone wants the monster countdown; a few designed looks to pick from,
/// not a kit of parts). One setting, three looks, the same facts in each: the
/// state you are in (waiting, legal, done), the next change, and both of the
/// day's times. Notes, the method line, widgets and the watch don't change.
enum HeroStyle: String, CaseIterable, Identifiable {
    case countdown, times, arc
    static let key = "look.hero"
    var id: String { rawValue }
    var label: String {
        switch self { case .countdown: return "Countdown"; case .times: return "Clock time"; case .arc: return "Day arc" }
    }
    var blurb: String {
        switch self {
        case .countdown: return "The big number counts down to the next change, to the second."
        case .times: return "The big number is the time on the clock: when it opens, or when it closes. The wait is a line underneath, in minutes."
        case .arc: return "The day drawn as an arc, twilight to twilight: green is legal, the amber dot is now. A smaller countdown sits inside."
        }
    }
    static func stored(_ raw: String) -> HeroStyle { HeroStyle(rawValue: raw) ?? .countdown }
}

struct Hero: View {
    let st: HoursStatus
    let now: Date
    let style: HeroStyle
    /// The settings preview: just the look, without the row of times under it.
    var preview = false

    private var c: Color { Theme.color(st.state) }
    private var h: LegalHours { st.hours }
    /// "tomorrow", or the weekday when a shut day lies between
    private var day: String { st.dayWord(from: now) }
    private var left: TimeInterval { st.target.timeIntervalSince(now) }
    private var done: String { st.shut != nil ? "CLOSED TODAY" : "DONE FOR TODAY" }
    private var headline: String { st.state == .open ? "SHOOTING HOURS" : st.state == .before ? "LEGAL LIGHT IN" : done }
    private var atLine: String {
        st.state == .open ? "closes at \(Fmt.time(st.target, h))" : "opens at \(Fmt.time(st.target, h))\(day.isEmpty ? "" : " \(day)")"
    }

    var body: some View {
        VStack(spacing: 0) {
            switch style {
            case .countdown: countdown
            case .times: times
            case .arc: arc
            }
        }
    }

    // MARK: the countdown, as it has always been

    @ViewBuilder private var countdown: some View {
        Text(headline).font(.pixel(13)).kerning(2).foregroundStyle(c)
            .padding(.top, 14)
        Text(Fmt.duration(left))
            .font(.mono(72, .bold)).kerning(-2)
            .monospacedDigit()
            .foregroundStyle(Theme.countColor(st.state))
            .minimumScaleFactor(0.5).lineLimit(1)
        Text(atLine).font(.mono(14)).foregroundStyle(Theme.reed)
            .padding(.bottom, 14)
        if !preview { tiles }
    }

    // MARK: the time on the clock

    /// The wait in words, never kinder than the truth: the time until it
    /// opens rounds up, the time left rounds down.
    static func wait(_ t: TimeInterval, roundUp: Bool) -> String {
        let s = max(0, t)
        if s < 60 { return roundUp ? "under a minute" : "\(Int(s)) s" }
        let m = Int(roundUp ? (s / 60).rounded(.up) : (s / 60).rounded(.down))
        return m < 60 ? "\(m) min" : m % 60 == 0 ? "\(m / 60) h" : "\(m / 60) h \(m % 60) min"
    }

    @ViewBuilder private var times: some View {
        let open = st.state == .open
        Text(open ? "LEGAL UNTIL" : st.state == .before ? "LEGAL LIGHT AT" : done)
            .font(.pixel(13)).kerning(2).foregroundStyle(c)
            .padding(.top, 14).padding(.bottom, 4)
        BigTime(date: st.target, size: 68, color: Theme.countColor(st.state), tz: h.tz)
            .minimumScaleFactor(0.5).lineLimit(1)
        if open ? h.fixedClose : h.fixedOpen { Text("FIXED TIME").font(.pixel(8)).kerning(1).foregroundStyle(Theme.lantern) }
        let w = Text(Self.wait(left, roundUp: !open)).fontWeight(.bold).foregroundStyle(open ? Theme.mallard : Theme.bone)
        // one line: the other time of the day rides along only while it is today's
        (open ? w + Text(" left · opened \(Fmt.time(h.open, h))")
              : day.isEmpty ? Text("in ") + w + Text(" · closes \(Fmt.time(h.close, h))")
              : Text("opens \(day), in ") + w)
            .font(.mono(14)).foregroundStyle(Theme.reed)
            .lineLimit(1).minimumScaleFactor(0.8)
            .padding(.top, 2).padding(.bottom, 14)
    }

    // MARK: the day as an arc

    @ViewBuilder private var arc: some View {
        let sun = h.localSun
        let t0 = h.open.addingTimeInterval(-75 * 60), t1 = h.close.addingTimeInterval(75 * 60)
        let frac = { (d: Date?) -> Double in
            guard let d else { return 0 }
            return max(0, min(1, d.timeIntervalSince(t0) / t1.timeIntervalSince(t0)))
        }
        GeometryReader { g in
            let W = g.size.width, R = min(W / 2 - 10, 158), cx = W / 2, cy = g.size.height - 6
            let seg = { (a: Double, b: Double, r: CGFloat) -> Path in
                Path { $0.addArc(center: CGPoint(x: cx, y: cy), radius: r, startAngle: .degrees(180 + a * 180), endAngle: .degrees(180 + b * 180), clockwise: false) }
            }
            ZStack {
                seg(0, 1, R).stroke(Theme.line, lineWidth: 16)
                seg(0, 1, R).stroke(Theme.darkFill, lineWidth: 14)
                seg(frac(sun.civilDawn), frac(sun.civilDusk), R).stroke(Theme.twilight, lineWidth: 14)
                seg(frac(sun.sunrise), frac(sun.sunset), R).stroke(Theme.dayFill, lineWidth: 14)
                if !h.closed { seg(frac(h.open), frac(h.close), R - 13).stroke(Theme.mallard, lineWidth: 5) }
                // now: on the arc while it is in the day drawn, a hollow ring at the start before it
                let f = frac(now), a = Double.pi * f
                let p = CGPoint(x: cx - R * cos(a), y: cy - R * sin(a))
                if now > t0 {
                    Circle().fill(Theme.lantern).frame(width: 14, height: 14)
                        .overlay(Circle().stroke(Theme.night, lineWidth: 2)).position(p)
                } else {
                    Circle().stroke(Theme.lantern.opacity(0.7), lineWidth: 2).frame(width: 11, height: 11)
                        .background(Circle().fill(Theme.night)).position(p)
                }
                VStack(spacing: 0) {
                    Text(headline).font(.pixel(12)).kerning(2).foregroundStyle(c)
                    Text(Fmt.duration(left))
                        .font(.mono(46, .bold)).kerning(-1.5)
                        .monospacedDigit()
                        .foregroundStyle(Theme.countColor(st.state))
                        .minimumScaleFactor(0.5).lineLimit(1)
                    Text(atLine).font(.mono(13)).foregroundStyle(Theme.reed)
                        .lineLimit(1).minimumScaleFactor(0.75)
                }
                .frame(width: R * 1.45)
                .position(x: cx, y: cy - 44)
            }
        }
        .frame(height: 176)
        .padding(.top, 14).padding(.bottom, 12)
        .accessibilityElement(children: .combine)
        if !preview { tiles }
    }

    // MARK: both of the day's times

    private var tiles: some View {
        HStack(alignment: .top) {
            tile(day.isEmpty ? "OPENS" : "OPENS \(day.uppercased())", h.open, fixed: h.fixedOpen, color: st.state == .open ? Theme.bone : c)
            tile(day.isEmpty ? "CLOSES" : "CLOSES \(day.uppercased())", h.close, fixed: h.fixedClose, color: st.state == .open ? c : Theme.bone)
        }
        .padding(.top, 12)
        .overlay(alignment: .top) { Rectangle().fill(Theme.line).frame(height: 1) }
    }

    private func tile(_ label: String, _ d: Date, fixed: Bool, color: Color) -> some View {
        VStack(spacing: 2) {
            Text(label).font(.pixel(10)).kerning(1.5).foregroundStyle(Theme.reed)
            BigTime(date: d, size: 34, color: color, tz: h.tz)
            if fixed { Text("FIXED TIME").font(.pixel(8)).kerning(1).foregroundStyle(Theme.lantern) }
        }
        .frame(maxWidth: .infinity)
    }
}

/// Settings: pick the look, from the real thing drawn small for your own spot.
struct HeroSetting: View {
    @Environment(AppModel.self) private var model
    @AppStorage(HeroStyle.key) private var raw = HeroStyle.countdown.rawValue

    var body: some View {
        let chosen = HeroStyle.stored(raw)
        VStack(alignment: .leading, spacing: 12) {
            SectionHead(text: "Main display")
            TimelineView(.periodic(from: .now, by: 1)) { ctx in
                let now = Clock.adjust(ctx.date)
                // somewhere with hours to show, if the spot has none (off the map, a rule with no hours)
                let st = model.spot.status(at: now) ?? Spot(lat: 44.52, lon: -89.57).status(at: now)
                HStack(alignment: .top, spacing: 8) {
                    ForEach(HeroStyle.allCases) { s in
                        let on = s == chosen
                        Button { withAnimation(.snappy(duration: 0.2)) { raw = s.rawValue } } label: {
                            VStack(spacing: 6) {
                                // the real view at full size, shrunk: an overlay, so its size doesn't push the row around
                                Color.clear.frame(maxWidth: .infinity).frame(height: 72)
                                    .overlay {
                                        if let st {
                                            Hero(st: st, now: now, style: s, preview: true)
                                                .frame(width: 330, height: 216)
                                                .scaleEffect(0.31)
                                                .allowsHitTesting(false)
                                        }
                                    }
                                .background(Theme.night, in: RoundedRectangle(cornerRadius: 8))
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                .overlay(RoundedRectangle(cornerRadius: 8).stroke(on ? Theme.lantern : Theme.line, lineWidth: on ? 2 : 1))
                                Text(s.label).font(.mono(11, on ? .bold : .regular)).foregroundStyle(on ? Theme.lantern : Theme.reed)
                            }
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel(s.label)
                        .accessibilityAddTraits(on ? .isSelected : [])
                        .accessibilityIdentifier("hero.\(s.rawValue)")
                    }
                }
            }
            .sensoryFeedback(.selection, trigger: raw)
            Text(chosen.blurb + " Widgets keep their own layouts.")
                .font(.mono(11)).foregroundStyle(Theme.comment)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
