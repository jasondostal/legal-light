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
    /// "thirteen states" up to sixteen, "17 states" past it.
    static var count: String {
        let n = Rulebook.order.count
        let words = ["no", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve", "thirteen", "fourteen", "fifteen", "sixteen"]
        return "\(n < words.count ? words[n] : String(n)) state\(n == 1 ? "" : "s")"
    }
    /// What the app covers, in a sentence. Past twenty states the list that fits a phone is
    /// the short one: the states still to come.
    static var coverage: String {
        let covered = byName.map { Rulebook.name($0) }
        let missing = Rulebook.region.states.filter { $0.key != "DC" && !Rulebook.order.contains($0.key) }.map { $0.value.name }.sorted()
        if covered.count <= 20 || missing.isEmpty {
            return "Legal Light covers \(count): \(ListFormatter.localizedString(byJoining: covered)). Pick a spot in one of them."
        }
        return "Legal Light covers \(count). Still to come: \(ListFormatter.localizedString(byJoining: missing)). Pick a spot in a covered state."
    }
}

/// "STATE  Wisconsin ⌄": one row that opens into every state by name, two
/// across, and closes on a pick. Replaced a strip of two-letter buttons that
/// was full at nine states (2026-12-05); this one just gets longer.
struct StateChooser: View {
    let selected: String
    @Binding var open: Bool
    /// States to mark with a dot (Settings: the ones the hunter has set something for).
    var marked: Set<String> = []
    let pick: (String) -> Void
    @AppStorage(StateList.favoritesKey) private var favoritesRaw = ""
    private let cols = [GridItem(.flexible(), spacing: 6), GridItem(.flexible(), spacing: 6)]

    var body: some View {
        VStack(spacing: 6) {
            Button { withAnimation(.snappy(duration: 0.2)) { open.toggle() } } label: {
                HStack(spacing: 10) {
                    Text("STATE").font(.pixel(10)).kerning(1.5).foregroundStyle(Theme.comment)
                    Text(Rulebook.name(selected)).font(.mono(15, .bold)).foregroundStyle(Theme.lantern).lineLimit(1)
                    if marked.contains(selected) { Circle().fill(Theme.mallard).frame(width: 7, height: 7) }
                    Spacer(minLength: 6)
                    if !open { Text(marked.isEmpty ? "1 of \(Rulebook.order.count)" : "\(marked.count) set").font(.mono(11)).foregroundStyle(marked.isEmpty ? Theme.comment : Theme.mallard) }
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
                    StateChip(code: st, on: on, starred: starred, marked: marked.contains(st))
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Rulebook.name(st) + (starred ? ", favorite" : "") + (marked.contains(st) ? ", customized" : ""))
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
    /// A green dot: the hunter has set something for this state.
    var marked = false
    var body: some View {
        HStack(spacing: 0) {
            Text(Rulebook.name(code)).font(.mono(14, on ? .bold : .regular))
                .foregroundStyle(on ? Theme.ink : Theme.bone)
                .lineLimit(1).minimumScaleFactor(0.8)
            if marked { Circle().fill(on ? Theme.ink : Theme.mallard).frame(width: 7, height: 7).padding(.leading, 6) }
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

/// Where you hunt: GPS, a town by name, or a town from the state's list.
/// Built in the app's own look, not a system list (rebuilt 2026-12-05: the
/// grey inset list was the one stock screen left, and it clipped the state
/// chooser's corners).
struct LocationSheet: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @State private var query = ""
    @State private var askedGPS = false
    @State private var state = "WI"
    @State private var choosing = false
    @FocusState private var searching: Bool

    /// The picked state's towns; a search looks in every state.
    private var towns: [Towns.Town] {
        if query.isEmpty {
            let ts = Towns.all[state] ?? []
            return state == "WI" ? ts : ts.filter(\.top)
        }
        // names that start with what was typed first, and the state the sheet is on ahead of the others
        let found = StateList.byName.flatMap { st in
            (Towns.all[st] ?? []).filter { $0.name.localizedCaseInsensitiveContains(query) || ($0.county?.localizedCaseInsensitiveContains(query) ?? false) }
        }
        func rank(_ t: Towns.Town) -> Int {
            (t.name.lowercased().hasPrefix(query.lowercased()) ? 0 : 2) + (t.state == state ? 0 : 1)
        }
        return found.enumerated().sorted { (rank($0.element), $0.offset) < (rank($1.element), $1.offset) }.map(\.element)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    gps
                    search
                    if query.isEmpty { StateChooser(selected: state, open: $choosing) { state = $0 } }
                    list
                }
                .padding(16)
            }
            .scrollDismissesKeyboard(.immediately)
            .scrollIndicators(.hidden)
            .background(Theme.night)
            .navigationTitle("Your spot")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Done") { dismiss() }.tint(Theme.mallard) } }
            .onAppear {
                if let s = model.spot.stateRules?.code { state = s }
                #if DEBUG
                if CommandLine.arguments.contains("-states") { choosing = true }
                // stills: -find Wau opens the sheet's search with that typed
                if let i = CommandLine.arguments.firstIndex(of: "-find"), i + 1 < CommandLine.arguments.count { query = CommandLine.arguments[i + 1] }
                #endif
            }
            .onChange(of: model.locating) { was, now in
                if askedGPS && was && !now && model.locationError == nil { dismiss() }
            }
        }
        .preferredColorScheme(.dark)
    }

    /// The one-tap answer, in the hunt button's shape.
    private var gps: some View {
        VStack(alignment: .leading, spacing: 6) {
            Button { askedGPS = true; model.locate() } label: {
                HStack(spacing: 8) {
                    Image(systemName: "location.fill")
                    Text("Use my location").lineLimit(1).layoutPriority(1)
                    Spacer(minLength: 6)
                    if model.locating { ProgressView().tint(Theme.ink) }
                    else {
                        Text("Works with no signal").font(.mono(11)).opacity(0.75)
                            .lineLimit(2).multilineTextAlignment(.trailing).minimumScaleFactor(0.8)
                    }
                }
                .font(.mono(14, .bold)).foregroundStyle(Theme.ink)
                .padding(.horizontal, 14).frame(minHeight: 46)
                .background(Theme.mallard, in: RoundedRectangle(cornerRadius: 8))
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Use my location")
            .accessibilityHint("GPS works with no cell signal")
            .accessibilityIdentifier("useLocation")
            if let e = model.locationError { Text(e).font(.mono(11)).foregroundStyle(Theme.lantern).fixedSize(horizontal: false, vertical: true) }
        }
    }

    private var search: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass").font(.system(size: 14, weight: .bold))
                .foregroundStyle(searching ? Theme.lantern : Theme.comment)
            TextField("Town or county", text: $query, prompt: Text("Town or county").foregroundStyle(Theme.comment))
                .font(.mono(15)).foregroundStyle(Theme.bone).tint(Theme.lantern)
                .focused($searching)
                .autocorrectionDisabled().textInputAutocapitalization(.words)
                .submitLabel(.search)
                .accessibilityIdentifier("spotSearch")
            if !query.isEmpty {
                Button { query = "" } label: {
                    Image(systemName: "xmark").font(.system(size: 12, weight: .bold)).foregroundStyle(Theme.reed)
                        .frame(width: 44, height: 44).contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .padding(.trailing, -12)
                .accessibilityLabel("Clear the search")
            }
        }
        .padding(.horizontal, 14).frame(minHeight: 46)
        .background(Theme.panel, in: RoundedRectangle(cornerRadius: 8))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(searching ? Theme.mallardDim : Theme.line))
        .contentShape(Rectangle())
        .onTapGesture { searching = true }
    }

    /// The towns, in a panel: the state's own list, or what the search found
    /// in every state.
    private var list: some View {
        let ts = towns
        return VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 4) {
                SectionHead(text: query.isEmpty ? Rulebook.name(state) : "Found in \(StateList.count)")
                Text(caption(ts.count)).font(.mono(11)).foregroundStyle(Theme.comment)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal, 14).padding(.top, 14).padding(.bottom, 10)
            LazyVStack(spacing: 0) {
                ForEach(ts) { t in
                    let on = !model.spot.gps && model.spot.name == t.name && abs(model.spot.lat - t.lat) < 0.01 && abs(model.spot.lon - t.lon) < 0.01
                    Rectangle().fill(Theme.line).frame(height: 1)
                    Button { model.setTown(t); dismiss() } label: {
                        HStack(spacing: 0) {
                            Rectangle().fill(on ? Theme.lantern : .clear).frame(width: 3)
                            Text(t.name).font(.mono(15, on ? .bold : .medium))
                                .foregroundStyle(on ? Theme.lantern : Theme.bone).lineLimit(1).minimumScaleFactor(0.8)
                                .padding(.leading, 11)
                            Spacer(minLength: 8)
                            Text(place(t)).font(.mono(11)).foregroundStyle(Theme.comment).lineLimit(1)
                                .padding(.trailing, 14)
                        }
                        .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
                        .background(on ? Theme.lantern.opacity(0.08) : .clear)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("\(t.name), \(place(t))")
                    .accessibilityAddTraits(on ? .isSelected : [])
                    .accessibilityIdentifier(t.name)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.panel, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous).stroke(Theme.line))
    }

    /// "Marathon Co." in a state's own list; the state too in a search, which crosses states.
    private func place(_ t: Towns.Town) -> String {
        let st = query.isEmpty ? nil : Rulebook.name(t.state)
        return [t.county.map { "\($0) Co." }, st].compactMap { $0 }.joined(separator: ", ")
    }

    private func caption(_ n: Int) -> String {
        if !query.isEmpty {
            return n == 0 ? "No town or county by that name. Tap the map on the main screen to put your spot anywhere." : "\(n) \(n == 1 ? "place" : "places")"
        }
        return state == "WI" ? "County seats and towns. Search finds a county too." : "The bigger towns. Search finds the rest, or tap the map."
    }
}
