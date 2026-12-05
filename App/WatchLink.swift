import Foundation
import HoursCore
import WatchConnectivity

/// The phone's end of the watch link: the spot goes to the watch whenever it
/// changes (as application context: only the latest matters, and it's
/// delivered when the watch next wakes), and a rule picked on the wrist comes
/// back.
final class WatchLink: NSObject, WCSessionDelegate {
    static let shared = WatchLink()
    /// (state code, rule id): a pick made on the watch.
    var onPick: ((String, String) -> Void)?
    private var latest: Spot?

    func start() {
        guard WCSession.isSupported() else { return }
        WCSession.default.delegate = self
        WCSession.default.activate()
    }

    func send(_ spot: Spot) {
        latest = spot
        guard WCSession.isSupported() else { return }
        let s = WCSession.default
        guard s.activationState == .activated, s.isPaired, s.isWatchAppInstalled, let ctx = WatchWire.pack(spot) else { return }
        try? s.updateApplicationContext(ctx)
    }

    func session(_ session: WCSession, activationDidCompleteWith state: WCSessionActivationState, error: Error?) {
        if let latest { send(latest) }
    }
    func sessionWatchStateDidChange(_ session: WCSession) { if let latest { send(latest) } }
    func sessionDidBecomeInactive(_ session: WCSession) {}
    func sessionDidDeactivate(_ session: WCSession) { session.activate() }   // a different watch was paired

    /// A pick from the wrist: queued (the phone app wasn't up) or live (it was).
    func session(_ session: WCSession, didReceiveUserInfo info: [String: Any] = [:]) { take(info) }
    func session(_ session: WCSession, didReceiveMessage message: [String: Any]) { take(message) }
    private func take(_ info: [String: Any]) {
        guard let id = info[WatchWire.pickKey] as? String, let st = info[WatchWire.stateKey] as? String else { return }
        DispatchQueue.main.async { self.onPick?(st, id) }
    }
}
