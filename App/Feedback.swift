import SwiftUI
import HoursCore

/// Telling us something is wrong. The app still sends nothing itself: the
/// button hands a draft to the phone's own mail app and the hunter sends it
/// (Jason, 2026-12-06: people need an obvious way to say "this time is wrong").
enum Feedback {
    static let address = "support@ducktyping.dev"

    static var version: String {
        let i = Bundle.main.infoDictionary
        return "\(i?["CFBundleShortVersionString"] as? String ?? "?") (\(i?["CFBundleVersion"] as? String ?? "?"))"
    }

    /// What the app was showing, so "the time is wrong" can be checked from
    /// the first email. Town and county only, never coordinates, and it sits
    /// in the draft where the hunter can read it and cut it.
    static func context(_ spot: Spot, now: Date) -> [String] {
        var out = ["Legal Light \(version), iOS \(UIDevice.current.systemVersion)"]
        guard let s = spot.stateRules else { return out + ["Spot: outside the states the app covers"] }
        out.append("Spot: " + [spot.name, spot.whereabouts.county.map { Rulebook.countyLabel($0, in: spot.whereabouts.state) }, s.name].compactMap { $0 }.joined(separator: ", "))
        if let r = spot.rule { out.append("Hunting: \(r.short)") }
        if let st = spot.status(at: now) {
            let h = st.hours
            out.append("Showing: \(Fmt.day(h.date)), opens \(Fmt.time(h.open, h)), closes \(Fmt.time(h.close, h))")
        }
        return out
    }

    static func mail(_ spot: Spot, now: Date) -> URL? {
        var c = URLComponents()
        c.scheme = "mailto"
        c.path = address
        c.queryItems = [
            URLQueryItem(name: "subject", value: "Legal Light: something looks wrong"),
            URLQueryItem(name: "body", value: "What looks wrong?\n\n\n\n---\n" + context(spot, now: now).joined(separator: "\n")),
        ]
        return c.url
    }
}

/// The words and the button, shared by the main screen and Settings.
struct FeedbackAsk: View {
    let spot: Spot
    @Environment(\.openURL) private var openURL
    @State private var copied = false

    var body: some View {
        Text("A wrong time, a rule we missed, anything that's hard to use: tell us. We read every one and answer fast.")
            .font(.mono(12)).foregroundStyle(Theme.bone)
            .fixedSize(horizontal: false, vertical: true)
        Button {
            guard let url = Feedback.mail(spot, now: Clock.now) else { return }
            openURL(url) { opened in
                // no mail app set up: leave them the address instead of a dead button
                if !opened { UIPasteboard.general.string = Feedback.address; withAnimation(.snappy) { copied = true } }
            }
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "envelope.fill").font(.system(size: 13))
                Text("Email us").font(.mono(14, .bold))
            }
            .foregroundStyle(Theme.ink)
            .padding(.horizontal, 16).frame(minHeight: 44)
            .background(Theme.mallard, in: RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("feedback.email")
        Text(copied ? "No mail app on this phone. Address copied: \(Feedback.address)" : Feedback.address)
            .font(.mono(11)).foregroundStyle(copied ? Theme.lantern : Theme.reed)
            .textSelection(.enabled)
            .fixedSize(horizontal: false, vertical: true)
    }
}

/// The last thing on the main screen.
struct FeedbackCard: View {
    let spot: Spot
    var body: some View {
        Callout(color: Theme.mallard) {
            Text("SEE SOMETHING WRONG?").font(.pixel(11)).kerning(1).foregroundStyle(Theme.mallard)
            FeedbackAsk(spot: spot)
        }
    }
}
