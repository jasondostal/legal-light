import SwiftUI
import UIKit
import HoursCore

/// Selectable app icons (Jason, 2026-11-08: pick one for your sport, or let it
/// follow the rule set you're hunting). Art comes from tools/gen-icons.py.
enum AppIconChoice: String, CaseIterable, Identifiable {
    case dawn, mallard, teal, deer, squirrel, turkey
    var id: String { rawValue }

    /// nil = the primary icon.
    var assetName: String? {
        switch self {
        case .dawn: return nil
        case .mallard: return "AppIcon-Mallard"
        case .teal: return "AppIcon-Teal"
        case .deer: return "AppIcon-Deer"
        case .squirrel: return "AppIcon-Squirrel"
        case .turkey: return "AppIcon-Turkey"
        }
    }
    var preview: String { "Preview-" + (assetName ?? "AppIcon") }
    var label: String {
        switch self {
        case .dawn: return "First light"
        case .mallard: return "Mallard"
        case .teal: return "Teal"
        case .deer: return "Whitetail"
        case .squirrel: return "Fox squirrel"
        case .turkey: return "Tom"
        }
    }

    /// By the kind of game, in any state.
    static func forRule(_ r: HuntRule?) -> AppIconChoice? {
        let squirrelFan = UserDefaults.standard.string(forKey: "icon.smallgame") == "squirrel"
        switch r?.kind {
        case "waterfowl", "geese", "crane": return .mallard
        case "teal": return .teal
        case "deer": return squirrelFan && r?.id == "smallgame" ? .squirrel : .deer
        case "upland", "small", "pheasant": return .squirrel
        case "turkey": return .turkey
        default: return nil   // coyote/fox/raccoon, off the map: keep what's there
        }
    }

    static var current: AppIconChoice {
        let n = UIApplication.shared.alternateIconName
        return allCases.first { $0.assetName == n } ?? .dawn
    }

}

/// Changes the icon and says so with a small toast that fades by itself.
@MainActor @Observable
final class IconSwitch {
    static let shared = IconSwitch()
    /// The icon just switched to, while the toast shows.
    private(set) var toast: AppIconChoice?
    private var hide: Task<Void, Never>?

    func apply(_ c: AppIconChoice) {
        guard UIApplication.shared.supportsAlternateIcons, c != AppIconChoice.current else { return }
        UIApplication.shared.setAlternateIconName(c.assetName) { _ in }
        show(c)
    }

    private func show(_ c: AppIconChoice) {
        hide?.cancel()
        withAnimation(.snappy) { toast = c }
        hide = Task {
            try? await Task.sleep(for: .seconds(1.8))
            guard !Task.isCancelled else { return }
            withAnimation(.easeOut(duration: 0.4)) { toast = nil }
        }
    }
}

/// "Icon → Mallard", with the icon, at the top of the screen; no tap needed.
struct IconToast: View {
    @State private var sw = IconSwitch.shared
    var body: some View {
        if let c = sw.toast {
            HStack(spacing: 10) {
                Image(c.preview).resizable().interpolation(.none)
                    .frame(width: 28, height: 28)
                    .clipShape(RoundedRectangle(cornerRadius: 7, style: .continuous))
                Text("Icon: \(c.label)").font(.mono(13, .bold)).foregroundStyle(Theme.bone)
            }
            .padding(.leading, 8).padding(.trailing, 14).padding(.vertical, 7)
            .background(Theme.panel, in: Capsule())
            .overlay(Capsule().stroke(Theme.line))
            .shadow(color: .black.opacity(0.4), radius: 10, y: 4)
            .padding(.top, 6)
            .transition(.move(edge: .top).combined(with: .opacity))
            .allowsHitTesting(false)
            .accessibilityLabel("App icon changed to \(c.label)")
        }
    }
}

struct SettingsSheet: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @AppStorage("icon.followRules") private var follow = false
    @State private var chosen = AppIconChoice.current

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    VStack(alignment: .leading, spacing: 12) {
                        SectionHead(text: "App icon")
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 14) {
                            ForEach(AppIconChoice.allCases) { c in
                                let on = c == chosen && !follow
                                Button {
                                    if c == .deer || c == .squirrel { UserDefaults.standard.set(c.rawValue, forKey: "icon.smallgame") }
                                    follow = false; chosen = c; IconSwitch.shared.apply(c)
                                } label: {
                                    VStack(spacing: 6) {
                                        Image(c.preview).resizable().interpolation(.none)
                                            .aspectRatio(1, contentMode: .fit)
                                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                                            .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous)
                                                .stroke(on ? Theme.lantern : Theme.line, lineWidth: on ? 3 : 1))
                                        Text(c.label).font(.mono(11, on ? .bold : .regular))
                                            .foregroundStyle(on ? Theme.lantern : Theme.reed)
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        Toggle(isOn: $follow) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Match what I'm hunting").font(.mono(14, .medium)).foregroundStyle(Theme.bone)
                                Text("Waterfowl → mallard, deer → whitetail (or the squirrel if you picked it), small game & upland → squirrel, turkey → tom, teal → teal.")
                                    .font(.mono(11)).foregroundStyle(Theme.comment)
                            }
                        }
                        .tint(Theme.mallard)
                        .onChange(of: follow) { _, on in
                            if on, let c = AppIconChoice.forRule(model.spot.rule) { chosen = c; IconSwitch.shared.apply(c) }
                        }
                    }
                    .panel()

                    AlertSettings(spot: model.spot).panel()
                    #if DEBUG
                    if !CommandLine.arguments.contains("-store") {
                    VStack(alignment: .leading, spacing: 8) {
                        SectionHead(text: "Debug", color: Theme.comment)
                        Button {
                            Task { try? await HuntLive.startTest(model.spot) }
                            dismiss()
                        } label: {
                            Text("Test the flip: legal light in 45 s, close 2 min later")
                                .font(.mono(13, .bold)).foregroundStyle(Theme.bone)
                                .padding(10).frame(maxWidth: .infinity, alignment: .leading)
                                .overlay(RoundedRectangle(cornerRadius: 7).stroke(Theme.line))
                        }
                        .buttonStyle(.plain)
                        Text("Lock the phone and watch: amber countdown → green \"closes in\" at 0:00 → \"Closed\" 2 minutes later, with no app open.")
                            .font(.mono(11)).foregroundStyle(Theme.comment)
                    }
                    .panel()
                    }
                    #endif

                    VStack(alignment: .leading, spacing: 8) {
                        SectionHead(text: "About")
                        Text("Five states, five methods. Wisconsin: the DNR's published tables (NR 10.06), one reference town per area plus 4 minutes per degree west of 88° W. Michigan: the DNR's printed Zone A tables plus 6 minutes per zone, in Eastern time. North Dakota: NDGF's printed Bismarck table plus a minute per 12.5 miles west. Minnesota and Illinois: sunrise and sunset at your spot.")
                        Text("Everything runs on your phone, with no account and no network.")
                        Text("Made in the blind by ducktyping.dev. Fonts: Silkscreen and JetBrains Mono (SIL Open Font License).")
                            .foregroundStyle(Theme.comment)
                    }
                    .font(.mono(12)).foregroundStyle(Theme.bone)
                    .panel()
                }
                .padding(16)
            }
            .background(Theme.night)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Done") { dismiss() }.tint(Theme.mallard) } }
        }
        .preferredColorScheme(.dark)
    }
}

struct AlertSettings: View {
    let spot: Spot
    @AppStorage(Alerts.openKey) private var atOpen = false
    @AppStorage(Alerts.closeKey) private var beforeClose = false
    @AppStorage(Alerts.leadKey) private var lead = 10
    @State private var denied = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHead(text: "Alerts")
            Toggle(isOn: $atOpen) { label("At legal light", "A ping the minute shooting hours open.") }
            Toggle(isOn: $beforeClose) { label("Before close", "A heads-up so you're not shooting at 4:42.") }
            if beforeClose {
                Segmented(items: [5, 10, 15, 30].map { ("\($0)", "\($0) min") }, selected: "\(lead)") { lead = Int($0)! }
            }
            Text("For \((spot.rule?.short ?? "your hours").lowercased()) at \(spot.name ?? "your spot"). Scheduled on the phone two weeks ahead, so they fire with no signal. They get through Focus modes as time-sensitive.")
                .font(.mono(11)).foregroundStyle(Theme.comment)
            if denied {
                Text("Notifications are off for Legal Light. Turn them on in Settings → Notifications.").font(.mono(11)).foregroundStyle(Theme.lantern)
            }
        }
        .tint(Theme.mallard)
        .onChange(of: atOpen) { _, on in changed(on) }
        .onChange(of: beforeClose) { _, on in changed(on) }
        .onChange(of: lead) { _, _ in Alerts.reschedule(spot) }
    }

    private func changed(_ on: Bool) {
        Task {
            if on { denied = !(await Alerts.requestPermission()) }
            Alerts.reschedule(spot)
        }
    }

    private func label(_ t: String, _ sub: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(t).font(.mono(14, .medium)).foregroundStyle(Theme.bone)
            Text(sub).font(.mono(11)).foregroundStyle(Theme.comment)
        }
    }
}
