import AppIntents
import HoursCore

/// The kinds of game a widget can follow. The raw values of the first five
/// are 1.0's, so widgets set up then keep their choice. In each state the
/// choice resolves to that state's closest rule (`rule(in:)`).
enum RulesChoice: String, AppEnum {
    case app, waterfowl, smallgame, teal, springturkey, geese, upland, pheasant

    static var typeDisplayRepresentation: TypeDisplayRepresentation { "Hours" }
    static var caseDisplayRepresentations: [RulesChoice: DisplayRepresentation] {
        [.app: "Same as the app", .waterfowl: "Waterfowl", .geese: "Geese", .teal: "Early teal",
         .smallgame: "Deer", .upland: "Small game & upland", .pheasant: "Pheasant", .springturkey: "Turkey"]
    }

    /// Kinds to try, best first ("Turkey" in North Dakota is its upland/turkey rule).
    private var kinds: [String] {
        switch self {
        case .app: return []
        case .waterfowl: return ["waterfowl"]
        case .geese: return ["geese", "waterfowl"]
        case .teal: return ["teal", "waterfowl"]
        case .smallgame: return ["deer"]
        case .upland: return ["upland", "small", "deer"]
        case .pheasant: return ["pheasant", "upland", "deer"]
        case .springturkey: return ["turkey", "upland", "deer"]
        }
    }

    /// The rule this choice means at a spot; nil = the app's pick.
    func rule(at spot: Spot) -> HuntRule? {
        guard self != .app, let s = spot.stateRules else { return spot.rule }
        if let r = s.rules.first(where: { $0.id == rawValue }) { return r }
        // a state's own goose rule (Texas's, Wyoming's dark geese) says it takes a goose pick
        if self == .geese, let r = s.rules.first(where: { $0.takes.contains("geese") }) { return r }
        for k in kinds { if let r = s.rules.first(where: { $0.kind == k }) { return r } }
        return spot.rule
    }
}

