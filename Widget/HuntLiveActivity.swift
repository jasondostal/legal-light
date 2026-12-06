import ActivityKit
import HoursCore
import SwiftUI
import WidgetKit

/// Dynamic Island + lock-screen banner for a running hunt countdown.
struct HuntLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: HuntAttributes.self) { ctx in
            HuntBanner(attrs: ctx.attributes, state: ctx.state, phase: HuntPhase(ctx.state, stale: ctx.isStale))
                .activityBackgroundTint(Theme.night)
                .activitySystemActionForegroundColor(Theme.bone)
        } dynamicIsland: { ctx in
            let phase = HuntPhase(ctx.state, stale: ctx.isStale)
            let c = Theme.color(phase.status)
            return DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(ctx.attributes.label.uppercased()).font(.pixel(10)).foregroundStyle(Theme.bone)
                        Text(phase.headline(ctx.state, tz: ctx.attributes.zone).uppercased()).font(.pixel(9)).foregroundStyle(c)
                    }
                    .padding(.leading, 6)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    VStack(alignment: .trailing, spacing: 2) {
                        Text("open \(Fmt.timeTagged(ctx.state.open, tz: ctx.attributes.zone, bare: true))").font(.mono(11))
                            .foregroundStyle(phase == .before ? c : Theme.reed)
                        Text("close \(Fmt.timeTagged(ctx.state.close, tz: ctx.attributes.zone, bare: true))").font(.mono(11))
                            .foregroundStyle(phase == .open ? c : Theme.reed)
                    }
                    .padding(.trailing, 6)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    VStack(spacing: 6) {
                        CountdownText(phase: phase, state: ctx.state, size: 40, tz: ctx.attributes.zone)
                        if let t = phase.target(ctx.state) {
                            ProgressView(timerInterval: phase.since(ctx.state)...max(phase.since(ctx.state).addingTimeInterval(1), t),
                                         countsDown: false) { EmptyView() } currentValueLabel: { EmptyView() }
                                .tint(c)
                        }
                        let foot = ctx.attributes.footnote(ctx.state)
                        Text(foot.warn ? foot.text : "\(ctx.attributes.spotName) · \(foot.text)")
                            .font(.mono(10)).foregroundStyle(foot.warn ? Theme.lantern : Theme.reed).lineLimit(1).minimumScaleFactor(0.8)
                    }
                    .padding(.horizontal, 6)
                }
            } compactLeading: {
                Image(systemName: icon(phase)).foregroundStyle(c)
            } compactTrailing: {
                // No numbers here: a live countdown made the island stretch across the
                // screen (Jason, 2026-11-08). A small ring draining toward the next
                // moment keeps it resting-size; press and hold for the full countdown.
                if let t = phase.target(ctx.state) {
                    ProgressView(timerInterval: phase.since(ctx.state)...max(phase.since(ctx.state).addingTimeInterval(1), t),
                                 countsDown: true) { EmptyView() } currentValueLabel: { EmptyView() }
                        .progressViewStyle(.circular)
                        .tint(c)
                        .frame(width: 18, height: 18)
                } else {
                    Image(systemName: "moon.stars.fill").foregroundStyle(c)
                }
            } minimal: {
                Image(systemName: icon(phase)).foregroundStyle(c)
            }
            .keylineTint(c)
        }
    }
}

private func icon(_ p: HuntPhase) -> String {
    switch p { case .before: return "sunrise.fill"; case .open, .handedOff: return "sun.max.fill"; case .closed: return "moon.stars.fill" }
}

/// Compact-island timer. Same width rules as Apple's own Clock timer: "3:06:41"
/// more than an hour out, "23:41" in the last hour (the pre-dawn case). The
/// iOS 18 timer format can't do "3:06" (two fields turn into "3 hours, 6 minutes").
struct ShortTimer: View {
    let target: Date
    var body: some View {
        Text(timerInterval: Date.distantPast...max(Date.distantPast, target), countsDown: true)
    }
}

/// The big number: live timer to the next transition, or the closing time once it's over.
struct CountdownText: View {
    let phase: HuntPhase
    let state: HuntAttributes.ContentState
    var size: CGFloat
    var tz: TimeZone = Central.zone
    var body: some View {
        if let t = phase.target(state) {
            Text(timerInterval: Date.distantPast...max(Date.distantPast, t), countsDown: true)
                .font(.mono(size, .bold)).kerning(-1.5).monospacedDigit()
                .foregroundStyle(Theme.countColor(phase.status))
                .multilineTextAlignment(.center)
                .lineLimit(1).minimumScaleFactor(0.6)
        } else {
            Text(phase == .handedOff ? "legal since \(Fmt.time(state.open, tz: tz))" : "closed \(Fmt.time(state.close, tz: tz))")
                .font(.mono(size * 0.55, .bold)).foregroundStyle(phase == .handedOff ? Theme.mallard : Theme.reed)
        }
    }
}

/// Lock-screen banner: the web page's countdown board, compressed.
struct HuntBanner: View {
    let attrs: HuntAttributes
    let state: HuntAttributes.ContentState
    let phase: HuntPhase

    var body: some View {
        let c = Theme.color(phase.status)
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text("\(attrs.label.uppercased()) · \(attrs.spotName.uppercased())")
                    .font(.pixel(10)).kerning(0.5).foregroundStyle(Theme.bone).lineLimit(1)
                Spacer()
                Image(systemName: icon(phase)).foregroundStyle(c)
            }
            HStack(alignment: .lastTextBaseline) {
                VStack(alignment: .leading, spacing: 0) {
                    Text(phase.headline(state, tz: attrs.zone).uppercased()).font(.pixel(10)).kerning(1).foregroundStyle(c)
                        .lineLimit(1).minimumScaleFactor(0.8)
                    if let t = phase.target(state) {
                        Text(timerInterval: Date.distantPast...max(Date.distantPast, t), countsDown: true)
                            .font(.mono(38, .bold)).kerning(-1.5).monospacedDigit()
                            .foregroundStyle(Theme.countColor(phase.status))
                            .lineLimit(1)
                    } else {
                        Text(phase == .handedOff ? "Legal now" : "Closed").font(.mono(34, .bold))
                            .foregroundStyle(phase == .handedOff ? Theme.mallard : Theme.reed)
                    }
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 2) {
                    row("OPENS", state.open, on: phase == .before, c)
                    row("CLOSES", state.close, on: phase == .open, c)
                    if let cap = phase.caption(state, tz: attrs.zone) {
                        Text(cap.uppercased()).font(.pixel(8)).kerning(0.5).foregroundStyle(Theme.lantern).lineLimit(1)
                    }
                }
            }
            if let t = phase.target(state) {
                ProgressView(timerInterval: phase.since(state)...max(phase.since(state).addingTimeInterval(1), t),
                             countsDown: false) { EmptyView() } currentValueLabel: { EmptyView() }
                    .tint(c)
            }
            let foot = attrs.footnote(state)
            Text(foot.text).font(.mono(10)).foregroundStyle(foot.warn ? Theme.lantern : Theme.reed)
                .lineLimit(1).minimumScaleFactor(0.8)
        }
        .padding(14)
    }

    private func row(_ k: String, _ d: Date, on: Bool, _ c: Color) -> some View {
        HStack(spacing: 6) {
            Text(k).font(.pixel(8)).foregroundStyle(Theme.reed)
            Text(Fmt.time(d, tz: attrs.zone)).font(.mono(14, .bold)).monospacedDigit().foregroundStyle(on ? c : Theme.bone)
        }
    }
}
