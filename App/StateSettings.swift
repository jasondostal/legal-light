import SwiftUI
import HoursCore

/// Settings, state by state. Pick a state and everything that can be set for
/// it is there: the star that keeps it at the top of every state list, then
/// whatever the rulebook says it has (`StateRules.settings`): the land
/// question some rules ask, the clock for a county the time-zone line splits.
/// Nothing here names a state, so a new state's settings arrive with its
/// rules. In the list a star marks a favorite and a green dot a state you
/// have set something for (Jason, 2026-12-05: configurable, not hidden, not
/// hard-coded, not a mess; favorites rolled in here the same day).
struct StateSettings: View {
    @Environment(AppModel.self) private var model
    @State private var code: String = ""
    @State private var open = false
    @AppStorage(StateList.favoritesKey) private var favoritesRaw = ""

    private var shown: String { Rulebook.states[code] != nil ? code : model.spot.stateRules?.code ?? StateList.byName.first ?? "WI" }

    var body: some View {
        let st = shown, marked = model.spot.customizedStates
        VStack(alignment: .leading, spacing: 12) {
            SectionHead(text: "State by state")
            StateChooser(selected: st, open: $open, marked: marked) { code = $0 }
            if let rules = Rulebook.states[st] {
                let settings = rules.settings, favs = StateList.favorites(favoritesRaw), fav = favs.contains(st)
                VStack(alignment: .leading, spacing: 7) {
                    Button {
                        var f = favs
                        if fav { f.remove(st) } else { f.insert(st) }
                        withAnimation(.snappy(duration: 0.2)) { favoritesRaw = StateList.store(f) }
                    } label: {
                        HStack(spacing: 10) {
                            Image(systemName: fav ? "star.fill" : "star").font(.system(size: 14))
                                .foregroundStyle(fav ? Theme.lantern : Theme.comment)
                            Text("Favorite").font(.mono(14, fav ? .bold : .medium)).foregroundStyle(fav ? Theme.lantern : Theme.bone)
                            Spacer()
                            Text(fav ? "ON" : "OFF").font(.pixel(9)).kerning(1).foregroundStyle(fav ? Theme.lantern : Theme.comment)
                        }
                        .padding(.horizontal, 12).frame(maxWidth: .infinity, minHeight: 44)
                        .background(fav ? Theme.lantern.opacity(0.08) : Theme.night, in: RoundedRectangle(cornerRadius: 8))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(fav ? Theme.lantern.opacity(0.6) : Theme.line))
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .sensoryFeedback(.selection, trigger: fav)
                    .accessibilityLabel("Favorite state")
                    .accessibilityValue(fav ? "on" : "off")
                    .accessibilityIdentifier("favorite")
                    Text(fav ? "\(rules.name) sits at the top wherever you pick a state."
                             : "Star the states you hunt. They go to the top wherever you pick a state.")
                        .font(.mono(11)).foregroundStyle(Theme.comment)
                }
                if settings.isEmpty {
                    Text("Nothing else to set for \(rules.name): its hours don't turn on anything the app can't see for itself.")
                        .font(.mono(11)).foregroundStyle(Theme.comment)
                        .fixedSize(horizontal: false, vertical: true)
                }
                ForEach(settings) { s in
                    let value = model.spot.value(of: s, in: st)
                    VStack(alignment: .leading, spacing: 7) {
                        HStack(alignment: .firstTextBaseline) {
                            Text(s.title).font(.mono(14, .medium)).foregroundStyle(Theme.bone)
                            Spacer()
                            if value == nil { Text(s.kind == .answer ? "NOT SET" : "AS IT COMES").font(.pixel(8)).kerning(1).foregroundStyle(s.kind == .answer ? Theme.lantern : Theme.comment) }
                        }
                        OptionRow(options: s.options.map { ($0.id, $0.label) }, value: value, fallback: s.fallback, guess: s.kind == .answer) { v in
                            withAnimation(.snappy(duration: 0.2)) { model.set(v, for: s, in: st) }
                        }
                        .accessibilityIdentifier("setting.\(s.id)")
                        Text(Describe.rich(s.detail)).font(.mono(11)).foregroundStyle(Theme.comment)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                if marked.contains(st) {
                    Button { withAnimation(.snappy(duration: 0.2)) { model.resetSettings(in: st) } } label: {
                        Text("Put \(rules.name) back as it comes").font(.mono(12, .bold)).foregroundStyle(Theme.lantern)
                            .frame(minHeight: 36).contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("resetState")
                }
            }
            HStack(spacing: 6) {
                Circle().fill(Theme.mallard).frame(width: 7, height: 7)
Text("marks a state you've changed a hunting setting for.").font(.mono(10)).foregroundStyle(Theme.comment)
            }
        }
        .onAppear {
            #if DEBUG
            // stills: -settingsstate KY opens on that state, -settingsopen with the list open
            if let i = CommandLine.arguments.firstIndex(of: "-settingsstate"), i + 1 < CommandLine.arguments.count { code = CommandLine.arguments[i + 1] }
            if CommandLine.arguments.contains("-settingsopen") { open = true }
            #endif
        }
    }
}

/// A row of choices in the app's own look. The one in force is filled; when
/// nothing has been picked, the fallback shows as a dashed amber outline if
/// it is a guess the app is making for you (`guess`: the stricter answer), or
/// filled if it is simply how the state comes.
struct OptionRow: View {
    let options: [(id: String, label: String)]
    let value: String?
    let fallback: String
    let guess: Bool
    let pick: (String) -> Void

    var body: some View {
        HStack(spacing: 6) {
            ForEach(options, id: \.id) { o in
                let on = (value ?? fallback) == o.id, sure = on && (value != nil || !guess)
                Button { pick(o.id) } label: {
                    Text(o.label).font(.mono(13, on ? .bold : .regular))
                        .lineLimit(2).multilineTextAlignment(.center).minimumScaleFactor(0.8)
                        .foregroundStyle(sure ? Theme.ink : on ? Theme.lantern : Theme.reed)
                        .padding(.horizontal, 8).frame(maxWidth: .infinity, minHeight: 44)
                        .background(sure ? Theme.mallard : Theme.night, in: RoundedRectangle(cornerRadius: 8))
                        .overlay(RoundedRectangle(cornerRadius: 8)
                            .stroke(sure ? .clear : on ? Theme.lantern : Theme.line, style: StrokeStyle(lineWidth: 1, dash: on && !sure ? [4, 3] : [])))
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(o.label)
                .accessibilityValue(sure ? "selected" : on ? "assumed" : "")
                .accessibilityIdentifier("option.\(o.id)")
            }
        }
        .sensoryFeedback(.selection, trigger: value)
    }
}
