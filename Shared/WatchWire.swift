import Foundation
import HoursCore

/// What crosses between the phone and its paired watch (WatchConnectivity):
/// the spot and what you're hunting one way, a pick made on the wrist the
/// other. Device to device; nothing goes to a server.
enum WatchWire {
    static let spotKey = "spot"
    static let pickKey = "pick", kindKey = "kind", stateKey = "state"

    static func pack(_ spot: Spot) -> [String: Any]? {
        (try? JSONEncoder().encode(spot)).map { [spotKey: $0] }
    }
    static func spot(from d: [String: Any]) -> Spot? {
        (d[spotKey] as? Data).flatMap { try? JSONDecoder().decode(Spot.self, from: $0) }
    }
}
