import SwiftUI
import UIKit
import HoursCore

/// Selectable app icons (Jason, 2026-11-08: pick one for your sport, or let it
/// follow the rule set you're hunting). Art comes from tools/gen-icons.py.
enum AppIconChoice: String, CaseIterable, Identifiable {
    case dawn, mallard, teal, deer, squirrel, turkey, pheasant, goose, crane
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
        case .pheasant: return "AppIcon-Pheasant"
        case .goose: return "AppIcon-Goose"
        case .crane: return "AppIcon-Crane"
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
        case .pheasant: return "Rooster"
        case .goose: return "Canada goose"
        case .crane: return "Sandhill"
        }
    }

    /// By the kind of game, in any state.
    static func forRule(_ r: HuntRule?) -> AppIconChoice? {
        let squirrelFan = UserDefaults.standard.string(forKey: "icon.smallgame") == "squirrel"
        switch r?.kind {
        case "waterfowl": return .mallard
        case "geese", "lightgoose": return .goose
        case "crane": return .crane
        case "pheasant": return .pheasant
        case "teal": return .teal
        case "deer": return squirrelFan && r?.id == "smallgame" ? .squirrel : .deer
        case "upland", "small": return .squirrel
        case "turkey": return .turkey
        default: return nil   // coyote/fox/raccoon, off the map: keep what's there
        }
    }

    static var current: AppIconChoice {
        let n = UIApplication.shared.alternateIconName
        return allCases.first { $0.assetName == n } ?? .dawn
    }

}

/// Changes the app icon. iOS confirms every change with its own modal "You
/// have changed the icon" alert, drawn by the system outside the app: no
/// public API suppresses it, and iOS cancels a change made while the app is
/// leaving the foreground (tested 2026-12-01, error 3072). So the only lever
/// is how often it fires: a change that follows the rule chips waits until
/// the taps settle, so flicking through five rules costs one alert, not five,
/// and nothing happens when the icon wouldn't change.
@MainActor
final class IconSwitch {
    static let shared = IconSwitch()
    private var settle: Task<Void, Never>?

    /// A pick made in Settings: right away.
    func apply(_ c: AppIconChoice) {
        settle?.cancel()
        guard UIApplication.shared.supportsAlternateIcons, c != AppIconChoice.current else { return }
        UIApplication.shared.setAlternateIconName(c.assetName) { _ in }
    }

    /// Following the rule chips: once the taps stop.
    func follow(_ c: AppIconChoice) {
        settle?.cancel()
        settle = Task {
            try? await Task.sleep(for: .seconds(1.5))
            guard !Task.isCancelled, UIApplication.shared.applicationState == .active else { return }
            apply(c)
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
            ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    HeroSetting().panel().id("display")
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
                                Text("Waterfowl → mallard, geese → Canada goose, cranes → sandhill, teal → teal, deer → whitetail (or the squirrel if you picked it), pheasant → rooster, small game & upland → squirrel, turkey → tom. iOS confirms every icon change with its own alert, so it waits until you've settled on what you're hunting.")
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
                    StateSettings().panel().id("states")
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

                    VStack(alignment: .leading, spacing: 10) {
                        SectionHead(text: "See something wrong?")
                        FeedbackAsk(spot: model.spot)
                    }
                    .panel().id("feedback")

                    VStack(alignment: .leading, spacing: 8) {
                        SectionHead(text: "About")
                        Text("\(StateList.count.prefix(1).uppercased() + StateList.count.dropFirst()), each by its own method. Wisconsin: the DNR's published tables (NR 10.06), one reference town per area plus 4 minutes per degree west of 88° W. Michigan: the DNR's printed Zone A tables plus 6 minutes per zone, in Eastern time. North Dakota: NDGF's printed Bismarck table plus a minute per 12.5 miles west. Pennsylvania: the weekly hours table in its regulations plus 4 minutes per meridian west of the 75th. Minnesota, Illinois, Iowa, South Dakota, Indiana, Ohio, Missouri, Nebraska and Kentucky: sunrise and sunset at your spot, on your county's clock.")
                        Text("Everything runs on your phone, with no account and no network.")
                        Text("Made in the blind by ducktyping.dev. Fonts: Silkscreen and JetBrains Mono (SIL Open Font License).")
                            .foregroundStyle(Theme.comment)
                        Text("Version \(Feedback.version)").foregroundStyle(Theme.comment)
                    }
                    .font(.mono(12)).foregroundStyle(Theme.bone)
                    .panel()
                }
                .padding(16)
            }
            #if DEBUG
            // screenshot aid: -settings -settingsat states (and -settingsstate KY, -settingsopen)
            .onAppear {
                if let i = CommandLine.arguments.firstIndex(of: "-settingsat"), i + 1 < CommandLine.arguments.count {
                    let to = CommandLine.arguments[i + 1]
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { proxy.scrollTo(to, anchor: .top) }
                }
            }
            #endif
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
