import HoursCore
import SwiftUI

/// The wrist: the countdown first, then what you're hunting, the week, and
/// the fine print. Same marsh colours and faces as the phone.
struct WatchHome: View {
    @Environment(WatchModel.self) private var model

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 10) {
                    if let s = model.spot.stateRules, Describe.behind(s, now: Clock.now) { WatchOutOfDate(state: s) }
                    WatchCountdown(spot: model.spot, hasSpot: model.hasSpot)
                    if let s = model.spot.stateRules, let r = model.spot.rule {
                        NavigationLink { WatchRules(state: s, selected: r.id) } label: { WatchRuleRow(rule: r) }
                            .buttonStyle(.plain)
                            .accessibilityIdentifier("ruleRow")
                    }
                    WatchWeek(spot: model.spot)
                    WatchFinePrint(spot: model.spot)
                }
                .padding(.horizontal, 2)
            }
            .containerBackground(Theme.night, for: .navigation)
        }
    }
}

// MARK: - the countdown

struct WatchCountdown: View {
    let spot: Spot
    let hasSpot: Bool

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { ctx in
            let now = Clock.adjust(ctx.date)
            VStack(spacing: 3) {
                Text(([spot.whereabouts.state ?? "—"] + (spot.rule.map { [$0.short] } ?? [])).joined(separator: " · ").uppercased())
                    .font(.pixel(9)).kerning(0.5).foregroundStyle(Theme.bone).lineLimit(1).minimumScaleFactor(0.7)
                if let st = spot.status(at: now) { counting(st, now) }
                else if let s = spot.standstill(on: spot.today(now)) {
                    let w = Describe.standstill(s)
                    nothing(w.head, w.big, w.shut ? Theme.rust : Theme.mallard, w.sub)
                }
                else { nothing("OFF THE MAP", "—", Theme.lantern, "set a spot on your iPhone") }
                Text(hasSpot ? (spot.name ?? "Your spot") : "\(spot.name ?? "Stevens Point"), the default")
                    .font(.mono(10)).foregroundStyle(hasSpot ? Theme.reed : Theme.lantern).lineLimit(1).minimumScaleFactor(0.7)
            }
            .frame(maxWidth: .infinity)
        }
    }

    @ViewBuilder private func counting(_ st: HoursStatus, _ now: Date) -> some View {
        let c = Theme.color(st.state), h = st.hours
        let day = st.dayWord(from: now, short: true).uppercased()
        Text(st.state == .open ? "SHOOTING HOURS" : st.state == .before ? "LEGAL LIGHT IN" : st.shut != nil ? "CLOSED TODAY" : "DONE FOR TODAY")
            .font(.pixel(9)).kerning(1).foregroundStyle(c)
        Text(Fmt.duration(st.target.timeIntervalSince(now)))
            .font(.mono(40, .bold)).kerning(-1.5).monospacedDigit()
            .foregroundStyle(Theme.countColor(st.state))
            .minimumScaleFactor(0.5).lineLimit(1)
        HStack(alignment: .top, spacing: 4) {
            tile(day.isEmpty ? "OPENS" : "OPENS \(day)", h.open, h, fixed: h.fixedOpen, color: st.state == .open ? Theme.bone : c)
            tile(day.isEmpty ? "CLOSES" : "CLOSES \(day)", h.close, h, fixed: h.fixedClose, color: st.state == .open ? c : Theme.bone)
        }
        .padding(.top, 2)
        let notes = Describe.notes(spot: spot, h: h, shut: st.shut, areas: false).map { Describe.lead($0, max: 90) ?? $0 }
            + (Describe.areaNote(spot: spot, h: h) == nil ? [] : ["<b>Public areas</b> have their own rules: see Legal Light on your phone."])
        if !notes.isEmpty {
            VStack(alignment: .leading, spacing: 6) {
                ForEach(notes.indices, id: \.self) { i in
                    Text(Describe.rich(notes[i])).font(.mono(10)).foregroundStyle(Theme.bone).fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding(.vertical, 7).padding(.leading, 9).padding(.trailing, 6)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.lantern.opacity(0.07))
            .overlay(alignment: .leading) { Rectangle().fill(Theme.lantern).frame(width: 2) }
            .clipShape(RoundedRectangle(cornerRadius: 5))
            .padding(.top, 4)
        }
    }

    private func tile(_ label: String, _ d: Date, _ h: LegalHours, fixed: Bool, color: Color) -> some View {
        VStack(spacing: 0) {
            Text(label).font(.pixel(7)).kerning(0.5).foregroundStyle(Theme.reed).lineLimit(1).minimumScaleFactor(0.7)
            Text(Fmt.time(d, h, bare: true)).font(.mono(19, .bold)).monospacedDigit().foregroundStyle(color)
            if fixed { Text("FIXED").font(.pixel(6)).foregroundStyle(Theme.lantern) }
        }
        .frame(maxWidth: .infinity)
    }

    @ViewBuilder private func nothing(_ head: String, _ big: String, _ color: Color, _ sub: String) -> some View {
        Text(head).font(.pixel(9)).kerning(1).foregroundStyle(color)
        Text(big).font(.mono(30, .bold)).foregroundStyle(Theme.bone).minimumScaleFactor(0.5).lineLimit(1)
        Text(sub).font(.mono(10)).foregroundStyle(Theme.reed).multilineTextAlignment(.center).lineLimit(4).minimumScaleFactor(0.8)
    }
}

/// The phone needs the update: the rules on this watch are past their year.
struct WatchOutOfDate: View {
    let state: StateRules
    var body: some View {
        (Text("Old rules. ").bold().foregroundStyle(Theme.rust)
         + Text("These are \(state.name)'s \(state.regs.label) regulations. Update Legal Light on your iPhone."))
            .font(.mono(10)).foregroundStyle(Theme.bone)
            .padding(.vertical, 7).padding(.leading, 9).padding(.trailing, 6)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.rust.opacity(0.1))
            .overlay(alignment: .leading) { Rectangle().fill(Theme.rust).frame(width: 2) }
            .clipShape(RoundedRectangle(cornerRadius: 5))
    }
}

// MARK: - what you're hunting

struct WatchRuleRow: View {
    let rule: HuntRule
    var body: some View {
        HStack(spacing: 6) {
            VStack(alignment: .leading, spacing: 1) {
                Text("HUNTING").font(.pixel(7)).kerning(0.5).foregroundStyle(Theme.ink.opacity(0.6))
                Text(rule.short).font(.mono(13, .bold)).foregroundStyle(Theme.ink).lineLimit(1).minimumScaleFactor(0.7)
            }
            Spacer(minLength: 2)
            Image(systemName: "chevron.right").font(.system(size: 11, weight: .bold)).foregroundStyle(Theme.ink)
        }
        .padding(.horizontal, 10).padding(.vertical, 7)
        .background(Theme.lantern, in: RoundedRectangle(cornerRadius: 8))
    }
}

struct WatchRules: View {
    @Environment(WatchModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    let state: StateRules
    let selected: String

    var body: some View {
        ScrollView {
            VStack(spacing: 5) {
                ForEach(state.rules) { r in
                    let on = r.id == selected
                    Button { model.pick(r); dismiss() } label: {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(r.short).font(.mono(13, on ? .bold : .medium)).foregroundStyle(on ? Theme.lantern : Theme.bone)
                            Text(r.rule).font(.mono(9)).foregroundStyle(Theme.comment).fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(.horizontal, 9).padding(.vertical, 7)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(on ? Theme.lantern.opacity(0.1) : Theme.panel, in: RoundedRectangle(cornerRadius: 7))
                        .overlay(RoundedRectangle(cornerRadius: 7).stroke(on ? Theme.lantern.opacity(0.6) : Theme.line))
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("rule-\(r.id)")
                }
            }
            .padding(.horizontal, 2)
        }
        .navigationTitle(state.name)
        .containerBackground(Theme.night, for: .navigation)
    }
}

// MARK: - the week

struct WatchWeek: View {
    let spot: Spot

    var body: some View {
        let today = spot.today(Clock.now)
        let hours = (0..<7).compactMap { spot.hours(on: today.adding(days: $0)) }
        if hours.count == 7 {
            VStack(alignment: .leading, spacing: 0) {
                Text("THIS WEEK").font(.pixel(8)).kerning(1).foregroundStyle(Theme.lantern).padding(.bottom, 4)
                ForEach(Array(hours.enumerated()), id: \.offset) { i, h in
                    HStack(spacing: 2) {
                        (Text(i == 0 ? "Today" : String(Fmt.day(h.date).prefix(3))).foregroundStyle(i == 0 ? Theme.lantern : Theme.reed)
                         + Text(h.reg != .current ? "†" : "").foregroundStyle(Theme.rust))
                        Spacer(minLength: 2)
                        if h.closed { Text("closed").foregroundStyle(Theme.rust) } else {
                            Text(Fmt.time(h.open, h, bare: true)).foregroundStyle(h.fixedOpen ? Theme.lantern : Theme.bone)
                            Text("–").foregroundStyle(Theme.comment)
                            Text(Fmt.time(h.close, h, bare: true)).foregroundStyle(h.fixedClose ? Theme.lantern : Theme.bone)
                        }
                    }
                    .font(.mono(11, i == 0 ? .bold : .regular)).monospacedDigit()
                    .padding(.vertical, 4)
                    .overlay(alignment: .bottom) { if i < 6 { Rectangle().fill(Theme.line).frame(height: 1) } }
                }
                if hours.contains(where: { !$0.closed && ($0.fixedOpen || $0.fixedClose) }) {
                    Text("Amber: a fixed clock time that day.").font(.mono(8)).foregroundStyle(Theme.comment).padding(.top, 5)
                }
            }
            .padding(9)
            .background(Theme.panel, in: RoundedRectangle(cornerRadius: 8))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Theme.line))
        }
    }
}

// MARK: - the fine print

struct WatchFinePrint: View {
    let spot: Spot
    var body: some View {
        let s = spot.stateRules
        VStack(alignment: .leading, spacing: 5) {
            (Text("Not the law. ").bold().foregroundStyle(Theme.lantern)
             + Text("\(Describe.agency(s?.code).prefix(1).uppercased() + Describe.agency(s?.code).dropFirst())'s regulations govern. Check them, and allow yourself a margin."))
                .font(.mono(9)).foregroundStyle(Theme.bone)
            if let s { Text("\(s.name) \(s.regs.label) regulations.").font(.mono(9)).foregroundStyle(Theme.comment) }
            Text("Your spot and game follow Legal Light on your iPhone.").font(.mono(9)).foregroundStyle(Theme.comment)
        }
        .fixedSize(horizontal: false, vertical: true)
        .padding(.top, 2)
    }
}
