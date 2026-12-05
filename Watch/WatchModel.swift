import Foundation
import HoursCore
import Observation
import WatchConnectivity
import WidgetKit

/// The watch's copy of the one piece of state: the spot and what you're
/// hunting, as the phone last sent it. Saved to the watch's App Group so the
/// complications count down to the same thing, and so it all works with the
/// phone back in the truck.
@Observable
final class WatchModel: NSObject, WCSessionDelegate {
    private(set) var spot: Spot
    /// False until the phone has sent a spot: the watch is showing the default.
    private(set) var hasSpot: Bool

    override init() {
        if let s = SharedStore.load() { spot = s; hasSpot = true }
        else { spot = .stevensPoint; hasSpot = false }
        super.init()
        #if DEBUG
        // screenshots: -at 46.81,-100.78 -name Bismarck -rules geese (and Clock's -now)
        let args = CommandLine.arguments
        if let i = args.firstIndex(of: "-at"), i + 1 < args.count {
            let c = args[i + 1].split(separator: ",").compactMap { Double($0) }
            let name = args.firstIndex(of: "-name").flatMap { $0 + 1 < args.count ? args[$0 + 1] : nil }
            if c.count == 2 { spot = spot.moved(lat: c[0], lon: c[1], name: name, gps: false); hasSpot = true }
        }
        if let i = args.firstIndex(of: "-rules"), i + 1 < args.count, let s = spot.stateRules,
           let r = s.rules.first(where: { $0.id == args[i + 1] }) { spot.pick(r) }
        if args.contains("-at") || args.contains("-rules") { save() }
        #endif
        if WCSession.isSupported() {
            WCSession.default.delegate = self
            WCSession.default.activate()
        }
        #if DEBUG
        // sync check in paired simulators: -pick pheasant picks that game from the wrist a few seconds in
        if let i = CommandLine.arguments.firstIndex(of: "-pick"), i + 1 < CommandLine.arguments.count {
            let id = CommandLine.arguments[i + 1]
            DispatchQueue.main.asyncAfter(deadline: .now() + 8) { [weak self] in
                if let r = self?.spot.stateRules?.rules.first(where: { $0.id == id }) { self?.pick(r) }
            }
        }
        #endif
    }

    /// Pick what you're hunting from the wrist; the phone follows.
    func pick(_ r: HuntRule) {
        guard let st = spot.stateRules else { return }
        spot.pick(r)
        save()
        guard WCSession.isSupported(), WCSession.default.activationState == .activated else { return }
        let info: [String: Any] = [WatchWire.pickKey: r.id, WatchWire.kindKey: r.kind, WatchWire.stateKey: st.code]
        // the phone app is up: tell it now. Otherwise (or if that fails) queue it for when it next runs.
        if WCSession.default.isReachable {
            WCSession.default.sendMessage(info, replyHandler: nil) { _ in WCSession.default.transferUserInfo(info) }
        } else {
            WCSession.default.transferUserInfo(info)
        }
    }

    private func save() {
        SharedStore.save(spot)
        WidgetCenter.shared.reloadAllTimelines()
    }

    private func take(_ ctx: [String: Any]) {
        guard let s = WatchWire.spot(from: ctx) else { return }
        DispatchQueue.main.async {
            self.hasSpot = true
            if s != self.spot { self.spot = s; self.save() }
        }
    }

    func session(_ session: WCSession, activationDidCompleteWith state: WCSessionActivationState, error: Error?) {
        take(session.receivedApplicationContext)
    }
    func session(_ session: WCSession, didReceiveApplicationContext ctx: [String: Any]) { take(ctx) }
}
