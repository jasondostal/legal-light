import CoreLocation
import HoursCore
import Observation
import WidgetKit

/// The one piece of state: where you are and what you're hunting. Saved to the
/// App Group so the widgets count down to the same thing.
@Observable
final class AppModel: NSObject, CLLocationManagerDelegate {
    var spot: Spot {
        didSet {
            guard spot != oldValue else { return }
            // a move: remember both ends as the spot for their states (the one
            // being left too, so a spot set before 1.2 isn't lost)
            if spot.lat != oldValue.lat || spot.lon != oldValue.lon {
                if !isDefaultSpot { LastSpots.remember(oldValue) }
                LastSpots.remember(spot)
            }
            persist()
        }
    }
    /// True until the hunter has picked a spot (GPS or a town).
    private(set) var isDefaultSpot: Bool
    private(set) var locating = false
    private(set) var locationError: String?

    @ObservationIgnored private let manager = CLLocationManager()

    override init() {
        if let s = SharedStore.load() { spot = s; isDefaultSpot = false }
        else { spot = .stevensPoint; isDefaultSpot = true }
        super.init()
        manager.delegate = self
        #if DEBUG
        let args = CommandLine.arguments
        // -place Town, or -place ST:Town for the other states
        if let i = args.firstIndex(of: "-place"), i + 1 < args.count, let t = Towns.find(args[i + 1]) {
            spot = spot.moved(lat: t.lat, lon: t.lon, name: t.name, gps: false); isDefaultSpot = false
        }
        // -at 44.70,-90.02: a spot by coordinates (store shots, map checks)
        if let i = args.firstIndex(of: "-at"), i + 1 < args.count {
            let c = args[i + 1].split(separator: ",").compactMap { Double($0) }
            if c.count == 2 { spot = spot.moved(lat: c[0], lon: c[1], name: Self.label(lat: c[0], lon: c[1]), gps: false); isDefaultSpot = false }
        }
        if let i = args.firstIndex(of: "-rules"), i + 1 < args.count, let s = spot.stateRules,
           let r = s.rules.first(where: { $0.id == args[i + 1] }) { spot.pick(r) }
        if args.contains("-forgetspots") { LastSpots.forget() }
        // -favorites "MN,WI" (or "" for none), -splitclock MT|CT: settings, for stills
        // -hero countdown|times|arc: the main display's look
        if let i = args.firstIndex(of: "-hero"), i + 1 < args.count { UserDefaults.standard.set(args[i + 1], forKey: HeroStyle.key) }
        if let i = args.firstIndex(of: "-favorites"), i + 1 < args.count { UserDefaults.standard.set(args[i + 1], forKey: StateList.favoritesKey) }
        if let i = args.firstIndex(of: "-splitclock"), i + 1 < args.count { spot.splitClock = ClockZone(rawValue: args[i + 1]) }
        // -answer land=private: the rule's question, answered (stills); -answer none clears this state's answers
        if let i = args.firstIndex(of: "-answer"), i + 1 < args.count {
            let kv = args[i + 1].split(separator: "=").map(String.init)
            if kv.count == 2 { spot.answer(kv[0], kv[1]) } else if let code = spot.stateRules?.code { spot.choices[code] = nil }
        }
        if let i = args.firstIndex(of: "-layer"), i + 1 < args.count {
            UserDefaults.standard.set(args[i + 1], forKey: "map.layer")
            UserDefaults.standard.removeObject(forKey: "map.layers")   // back to the default sets
        }
        // -layers "ND=nd_nonres,nd_goose;WI=duck,hours": map layers on, the last shaded
        if let i = args.firstIndex(of: "-layers"), i + 1 < args.count { UserDefaults.standard.set(args[i + 1], forKey: "map.layers") }
        #endif
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
        // a paired watch follows this spot; a rule picked on the wrist comes back
        WatchLink.shared.onPick = { [weak self] st, id in
            guard let self, let s = self.spot.stateRules, s.code == st, let r = s.rules.first(where: { $0.id == id }) else { return }
            if self.spot.rule?.id != r.id { self.setRule(r) }
        }
        WatchLink.shared.start()
        WatchLink.shared.send(spot)
    }

    var whereabouts: Whereabouts { spot.whereabouts }

    func setRule(_ r: HuntRule) { spot.pick(r) }
    /// The hunter's answer to what a rule asks (public or private land), kept per state.
    func setAnswer(_ id: String, _ value: String) { spot.answer(id, value) }
    /// A state's setting, from Settings: set for that state wherever the spot is. nil clears it.
    func set(_ value: String?, for s: StateSetting, in code: String) { spot.set(value, for: s, in: code) }
    func resetSettings(in code: String) { spot.resetSettings(in: code) }
    /// The clock to read a split county's times on (Stanley, SD). nil = the state's own.

    func setTown(_ t: Towns.Town) {
        spot = spot.moved(lat: t.lat, lon: t.lon, name: t.name, gps: false)
        isDefaultSpot = false
    }

    /// Jump to a state, keeping the picks: back to the spot last used there,
    /// or its home town the first time (Jason, 2026-12-05).
    func goTo(state code: String) {
        guard let s = Rulebook.states[code] else { return }
        if let p = LastSpots.place(in: code) {
            spot = spot.moved(lat: p.lat, lon: p.lon, name: p.name, gps: false)
            isDefaultSpot = false
        } else if let t = Towns.find("\(code):\(s.home)") {
            setTown(t)
        }
    }

    /// A spot tapped on the map.
    func setCoordinates(lat: Double, lon: Double) {
        spot = spot.moved(lat: lat, lon: lon, name: Self.label(lat: lat, lon: lon) ?? "Map pin", gps: false)
        isDefaultSpot = false
    }

    /// "Baraboo", or "Near Baraboo" when the nearest town is more than 3 km off.
    static func label(lat: Double, lon: Double) -> String? {
        Locator.nearestTown(lat: lat, lon: lon).map { $0.km < 3 ? $0.name : "Near \($0.name)" }
    }

    /// One-shot GPS fix. Called from the button, and on launch when the saved
    /// spot came from GPS (you've likely driven somewhere since).
    func locate() {
        locationError = nil
        switch manager.authorizationStatus {
        case .notDetermined: locating = true; manager.requestWhenInUseAuthorization()
        case .denied, .restricted: locationError = "Location is off for Legal Light. Pick a town instead, or allow it in Settings."
        default: locating = true; manager.requestLocation()
        }
    }

    func refreshIfGPS() { if spot.gps && !isDefaultSpot { locate() } }

    private func persist() {
        SharedStore.save(spot)
        WidgetCenter.shared.reloadAllTimelines()
        WatchLink.shared.send(spot)
        Alerts.reschedule(spot)
        let s = spot
        Task { await HuntLive.sync(s) }
    }

    /// App came forward: roll alerts forward and bring a running hunt up to date.
    func foreground() {
        refreshIfGPS()
        Alerts.reschedule(spot)
        let s = spot
        Task { await HuntLive.sync(s) }
    }

    // MARK: CLLocationManagerDelegate

    func locationManagerDidChangeAuthorization(_ m: CLLocationManager) {
        guard locating else { return }
        switch m.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways: m.requestLocation()
        case .denied, .restricted:
            locating = false
            locationError = "Location is off for Legal Light. Pick a town instead, or allow it in Settings."
        default: break
        }
    }

    func locationManager(_ m: CLLocationManager, didUpdateLocations locs: [CLLocation]) {
        guard let l = locs.last else { return }
        locating = false
        let lat = l.coordinate.latitude, lon = l.coordinate.longitude
        spot = spot.moved(lat: lat, lon: lon, name: Self.label(lat: lat, lon: lon), gps: true, fixedAt: l.timestamp)
        isDefaultSpot = false
    }

    func locationManager(_ m: CLLocationManager, didFailWithError error: Error) {
        locating = false
        // A failed refresh keeps the last good fix; only complain if asked.
        if (error as? CLError)?.code != .locationUnknown { locationError = "Couldn't get a fix. Pick a town, or try again with a view of the sky." }
    }
}

/// The spot last used in each state, so picking a state goes back to where
/// you hunt there instead of its capital. Kept on the phone, like everything
/// else; a GPS fix comes back as a fixed place.
enum LastSpots {
    struct Place: Codable, Equatable { let lat: Double, lon: Double; let name: String? }
    static let key = "spots.lastByState"

    private static var all: [String: Place] {
        get { UserDefaults.standard.data(forKey: key).flatMap { try? JSONDecoder().decode([String: Place].self, from: $0) } ?? [:] }
        set { if let d = try? JSONEncoder().encode(newValue) { UserDefaults.standard.set(d, forKey: key) } }
    }

    static func remember(_ spot: Spot) {
        guard let code = spot.stateRules?.code else { return }
        let p = Place(lat: spot.lat, lon: spot.lon, name: spot.name)
        if all[code] != p { all[code] = p }
    }

    /// The remembered spot, if it still lands in that state.
    static func place(in code: String) -> Place? {
        guard let p = all[code], Locator.locate(lat: p.lat, lon: p.lon).rules?.code == code else { return nil }
        return p
    }

    static func forget() { UserDefaults.standard.removeObject(forKey: key) }
}
