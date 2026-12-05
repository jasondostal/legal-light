import SwiftUI
import HoursCore

/// Every town the app knows: Wisconsin's (with counties) and the larger places
/// in the other states.
enum Towns {
    struct Town: Hashable, Identifiable {
        let name: String, state: String, county: String?, lat: Double, lon: Double
        /// A county seat (WI) or one of the state's bigger places.
        let top: Bool
        var id: String { "\(state):\(name):\(lat)" }
    }

    static let all: [String: [Town]] = {
        var out: [String: [Town]] = [:]
        out["WI"] = Bundled.geo.places.map { Town(name: $0.name, state: "WI", county: $0.county, lat: $0.lat, lon: $0.lon, top: $0.seat) }
        for (st, ts) in Rulebook.region.places {
            out[st] = ts.map { Town(name: $0.name, state: st, county: nil, lat: $0.lat, lon: $0.lon, top: $0.big) }
                .sorted { $0.name < $1.name }
        }
        return out
    }()

    /// "Stevens Point" (Wisconsin) or "ND:Bismarck".
    static func find(_ key: String) -> Town? {
        let parts = key.split(separator: ":", maxSplits: 1).map(String.init)
        let (st, name) = parts.count == 2 ? (parts[0], parts[1]) : ("WI", parts[0])
        return all[st]?.first { $0.name == name }
    }
}

/// The states in the order a growing list is read in: by name. (Rulebook.order
/// is the order they were added, which means nothing to a hunter in Ohio.)
enum StateList {
    static let byName: [String] = Rulebook.order.sorted { Rulebook.name($0) < Rulebook.name($1) }
    /// Where the favorites are kept: state codes, comma-joined ("MN,WI").
    static let favoritesKey = "states.favorites"
    static func favorites(_ raw: String) -> Set<String> {
        Set(raw.split(separator: ",").map(String.init)).intersection(Rulebook.order)
    }
    static func store(_ favs: Set<String>) -> String { byName.filter(favs.contains).joined(separator: ",") }
    /// Every state list in the app: the hunter's favorites first, then the
    /// rest, each by name (Jason, 2026-12-05).
    static func ordered(_ raw: String) -> (favorites: [String], rest: [String]) {
        let f = favorites(raw)
        return (byName.filter(f.contains), byName.filter { !f.contains($0) })
    }
    /// "nine states" up to twelve, "14 states" past it.
    static var count: String {
        let n = Rulebook.order.count
        let words = ["no", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve"]
        return "\(n < words.count ? words[n] : String(n)) state\(n == 1 ? "" : "s")"
    }
}

/// "STATE  Wisconsin ⌄": one row that opens into every state by name, two
/// across, and closes on a pick. Replaced a strip of two-letter buttons that
/// was full at nine states (2026-12-05); this one just gets longer.
struct StateChooser: View {
    let selected: String
    @Binding var open: Bool
    let pick: (String) -> Void
    @AppStorage(StateList.favoritesKey) private var favoritesRaw = ""
    private let cols = [GridItem(.flexible(), spacing: 6), GridItem(.flexible(), spacing: 6)]

    var body: some View {
        VStack(spacing: 6) {
            Button { withAnimation(.snappy(duration: 0.2)) { open.toggle() } } label: {
                HStack(spacing: 10) {
                    Text("STATE").font(.pixel(10)).kerning(1.5).foregroundStyle(Theme.comment)
                    Text(Rulebook.name(selected)).font(.mono(15, .bold)).foregroundStyle(Theme.lantern).lineLimit(1)
                    Spacer(minLength: 6)
                    if !open { Text("1 of \(Rulebook.order.count)").font(.mono(11)).foregroundStyle(Theme.comment) }
                    Image(systemName: "chevron.down").font(.system(size: 11, weight: .bold)).foregroundStyle(Theme.lantern)
                        .rotationEffect(.degrees(open ? 180 : 0))
                }
                .padding(.horizontal, 14).frame(minHeight: 46)
                .background(Theme.panel, in: RoundedRectangle(cornerRadius: 8))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(open ? Theme.mallardDim : Theme.line))
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("State: \(Rulebook.name(selected))")
            .accessibilityHint(open ? "Close the list of states" : "Choose another state")
            .accessibilityIdentifier("statePicker")
            if open {
                let list = StateList.ordered(favoritesRaw)
                VStack(spacing: 6) {
                    if !list.favorites.isEmpty {
                        grid(list.favorites, starred: true)
                        Rectangle().fill(Theme.line).frame(height: 1).padding(.vertical, 3)
                    }
                    grid(list.rest, starred: false)
                }
                .transition(.opacity)
            }
        }
        .sensoryFeedback(.selection, trigger: selected)
    }

    private func grid(_ states: [String], starred: Bool) -> some View {
        LazyVGrid(columns: cols, spacing: 6) {
            ForEach(states, id: \.self) { st in
                let on = st == selected
                Button { pick(st); withAnimation(.snappy(duration: 0.2)) { open = false } } label: {
                    StateChip(code: st, on: on, starred: starred)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Rulebook.name(st) + (starred ? ", favorite" : ""))
                .accessibilityAddTraits(on ? .isSelected : [])
                .accessibilityIdentifier("state-\(st)")
            }
        }
    }
}

/// One state in a two-across grid: the name, and a star if it's a favorite
/// (the two-letter code otherwise).
struct StateChip: View {
    let code: String
    let on: Bool
    let starred: Bool
    var body: some View {
        HStack(spacing: 0) {
            Text(Rulebook.name(code)).font(.mono(14, on ? .bold : .regular))
                .foregroundStyle(on ? Theme.ink : Theme.bone)
                .lineLimit(1).minimumScaleFactor(0.8)
            Spacer(minLength: 4)
            if starred {
                Image(systemName: "star.fill").font(.system(size: 10)).foregroundStyle(on ? Theme.ink.opacity(0.7) : Theme.lantern)
            } else {
                Text(code).font(.pixel(9)).foregroundStyle(on ? Theme.ink.opacity(0.6) : Theme.comment)
            }
        }
        .padding(.horizontal, 12).frame(maxWidth: .infinity, minHeight: 42)
        .background(on ? Theme.lantern : Theme.panel, in: RoundedRectangle(cornerRadius: 7))
        .overlay(RoundedRectangle(cornerRadius: 7).stroke(on ? .clear : Theme.line))
        .contentShape(Rectangle())
    }
}

/// Settings: the states to keep at the top of every state list.
struct FavoriteStates: View {
    @AppStorage(StateList.favoritesKey) private var favoritesRaw = ""
    private let cols = [GridItem(.flexible(), spacing: 6), GridItem(.flexible(), spacing: 6)]
    var body: some View {
        let favs = StateList.favorites(favoritesRaw)
        VStack(alignment: .leading, spacing: 10) {
            SectionHead(text: "Favorite states")
            LazyVGrid(columns: cols, spacing: 6) {
                ForEach(StateList.byName, id: \.self) { st in
                    let on = favs.contains(st)
                    Button {
                        var f = favs
                        if on { f.remove(st) } else { f.insert(st) }
                        favoritesRaw = StateList.store(f)
                    } label: {
                        HStack(spacing: 0) {
                            Text(Rulebook.name(st)).font(.mono(14, on ? .bold : .regular))
                                .foregroundStyle(on ? Theme.lantern : Theme.bone)
                                .lineLimit(1).minimumScaleFactor(0.8)
                            Spacer(minLength: 4)
                            Image(systemName: on ? "star.fill" : "star").font(.system(size: 12))
                                .foregroundStyle(on ? Theme.lantern : Theme.comment)
                        }
                        .padding(.horizontal, 12).frame(maxWidth: .infinity, minHeight: 42)
                        .background(on ? Theme.lantern.opacity(0.08) : Theme.night, in: RoundedRectangle(cornerRadius: 7))
                        .overlay(RoundedRectangle(cornerRadius: 7).stroke(on ? Theme.lantern.opacity(0.6) : Theme.line))
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(Rulebook.name(st))
                    .accessibilityValue(on ? "favorite" : "not a favorite")
                    .accessibilityIdentifier("favorite-\(st)")
                }
            }
            .sensoryFeedback(.selection, trigger: favoritesRaw)
            Text(favs.isEmpty ? "Star the states you hunt. They go to the top wherever you pick a state; the rest stay in order by name."
                              : "Starred states sit at the top wherever you pick a state.")
                .font(.mono(11)).foregroundStyle(Theme.comment)
        }
    }
}

/// Settings, only when the spot's state has a county the time-zone line
/// splits (Stanley, SD): which clock to read that county's times on.
struct SplitClockSetting: View {
    @Environment(AppModel.self) private var model
    var body: some View {
        if let st = model.spot.stateRules, !st.splitCounties.isEmpty {
            let counties = ListFormatter.localizedString(byJoining: st.splitCounties)
            let chosen = st.shownZone(county: st.splitCounties[0], split: model.spot.splitClock)
            VStack(alignment: .leading, spacing: 10) {
                SectionHead(text: "\(counties) County clock")
                Segmented(items: st.keptZones.map { ($0.rawValue, $0.name) }, selected: chosen.rawValue) { id in
                    model.setSplitClock(ClockZone(rawValue: id))
                }
                .accessibilityIdentifier("splitClock")
                Text((st.tzSplitNote ?? "").replacingOccurrences(of: "<b>", with: "").replacingOccurrences(of: "</b>", with: "")
                     + " Pick the clock you keep there. It only changes how the times read: the legal moment is the same either way.")
                    .font(.mono(11)).foregroundStyle(Theme.comment)
            }
        }
    }
}

struct LocationSheet: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @State private var query = ""
    @State private var askedGPS = false
    @State private var state = "WI"
    @State private var choosing = false

    /// The picked state's towns; a search looks in every state.
    private var towns: [Towns.Town] {
        if query.isEmpty {
            let ts = Towns.all[state] ?? []
            return state == "WI" ? ts : ts.filter(\.top)
        }
        return Rulebook.order.flatMap { st in
            (Towns.all[st] ?? []).filter { $0.name.localizedCaseInsensitiveContains(query) || ($0.county?.localizedCaseInsensitiveContains(query) ?? false) }
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Button { askedGPS = true; model.locate() } label: {
                        HStack {
                            Label("Use my location", systemImage: "location.fill").foregroundStyle(Theme.mallard)
                            Spacer()
                            if model.locating { ProgressView() }
                        }
                    }
                    if let e = model.locationError { Text(e).font(.footnote).foregroundStyle(Theme.lantern) }
                } footer: {
                    Text("Works with no signal: GPS doesn't need a cell connection, and everything else is on the phone.")
                }
                if query.isEmpty {
                    Section {
                        StateChooser(selected: state, open: $choosing) { state = $0 }
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets())
                    } footer: {
                        Text(state == "WI" ? "County seats and towns." : "The bigger towns in \(Rulebook.name(state)). Search finds the rest, or tap the map.")
                    }
                }
                Section(query.isEmpty ? Rulebook.name(state) : "Towns") {
                    ForEach(towns) { t in
                        Button { model.setTown(t); dismiss() } label: {
                            HStack {
                                Text(t.name).foregroundStyle(Theme.bone)
                                Spacer()
                                Text(t.county.map { "\($0) Co.\(query.isEmpty ? "" : ", WI")" } ?? (query.isEmpty ? "" : t.state)).foregroundStyle(Theme.reed)
                            }
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Theme.night)
            .font(.mono(15))
            .searchable(text: $query, prompt: "Town or county")
            .navigationTitle("Your spot")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Done") { dismiss() }.tint(Theme.mallard) } }
            .onAppear {
                if let s = model.spot.stateRules?.code { state = s }
                #if DEBUG
                if CommandLine.arguments.contains("-states") { choosing = true }
                #endif
            }
            .onChange(of: model.locating) { was, now in
                if askedGPS && was && !now && model.locationError == nil { dismiss() }
            }
        }
        .preferredColorScheme(.dark)
    }
}
