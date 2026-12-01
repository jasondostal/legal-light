import SwiftUI
import HoursCore

/// Every town the app knows: Wisconsin's (with counties) and the larger places
/// in the other four states.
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

struct LocationSheet: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @State private var query = ""
    @State private var askedGPS = false
    @State private var state = "WI"

    /// The picked state's towns; a search looks in all five.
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
                        Segmented(items: Rulebook.order.map { ($0, $0) }, selected: state) { state = $0 }
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets())
                            .accessibilityIdentifier("statePicker")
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
            .onAppear { if let s = model.spot.stateRules?.code { state = s } }
            .onChange(of: model.locating) { was, now in
                if askedGPS && was && !now && model.locationError == nil { dismiss() }
            }
        }
        .preferredColorScheme(.dark)
    }
}
