import SwiftUI
import UIKit

/// The map's touch handling, in UIKit. SwiftUI's MagnifyGesture lost to the
/// page's ScrollView on a real phone (the first finger starts a scroll before
/// the second lands; Jason, 2026-12-01: "two fingers sliding apart to zoom in
/// doesn't work"), and alongside a simultaneous DragGesture it ignored pinches
/// once zoomed in (UI test: pinch out at 6.9x did nothing). UIKit recognizers
/// with explicit rules fix both, the way MapKit behaves inside a scroll view:
///   pinch   zooms around the fingers and follows them as they move; when it
///           starts, the page stops scrolling
///   pan     one finger moves the map only while `canPan` (zoomed in); otherwise
///           the touch scrolls the page
///   taps    one reads a spot, two zoom in (the single waits for the double)
struct MapTouch: UIViewRepresentable {
    enum Phase { case began, changed, ended }
    var canPan: () -> Bool
    /// Location where the fingers started, scale since then, and how far their middle has moved.
    var pinch: (Phase, CGPoint, CGFloat, CGSize) -> Void
    var pan: (Phase, CGSize) -> Void
    var tap: (CGPoint) -> Void
    var doubleTap: (CGPoint) -> Void

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    func makeUIView(context: Context) -> UIView {
        let v = UIView()
        v.backgroundColor = .clear
        #if DEBUG
        v.isAccessibilityElement = true          // UI tests pinch exactly the map
        v.accessibilityIdentifier = "maptouch"
        #endif
        let c = context.coordinator
        let pinch = UIPinchGestureRecognizer(target: c, action: #selector(Coordinator.onPinch(_:)))
        let pan = UIPanGestureRecognizer(target: c, action: #selector(Coordinator.onPan(_:)))
        pan.maximumNumberOfTouches = 1
        let double = UITapGestureRecognizer(target: c, action: #selector(Coordinator.onDouble(_:)))
        double.numberOfTapsRequired = 2
        let single = UITapGestureRecognizer(target: c, action: #selector(Coordinator.onTap(_:)))
        single.require(toFail: double)
        for g in [pinch, pan, double, single] as [UIGestureRecognizer] { g.delegate = c; v.addGestureRecognizer(g) }
        c.pinchGR = pinch; c.panGR = pan
        return v
    }

    func updateUIView(_ v: UIView, context: Context) { context.coordinator.parent = self }

    final class Coordinator: NSObject, UIGestureRecognizerDelegate {
        var parent: MapTouch
        weak var pinchGR: UIPinchGestureRecognizer?
        weak var panGR: UIPanGestureRecognizer?
        private var start = CGPoint.zero

        init(_ p: MapTouch) { parent = p }

        /// The page's scroll view, found up the view tree.
        private func pageScroll(_ v: UIView?) -> UIScrollView? {
            var s = v?.superview
            while let x = s { if let sv = x as? UIScrollView { return sv }; s = x.superview }
            return nil
        }

        @objc func onPinch(_ g: UIPinchGestureRecognizer) {
            let at = g.location(in: g.view)
            switch g.state {
            case .began:
                // stop the page from scrolling under the fingers (toggling a
                // recognizer off cancels whatever it was doing)
                if let s = pageScroll(g.view)?.panGestureRecognizer { s.isEnabled = false; s.isEnabled = true }
                start = at
                parent.pinch(.began, at, g.scale, .zero)
            case .changed:
                // with one finger lifted the location jumps; hold until both are down
                guard g.numberOfTouches >= 2 else { return }
                parent.pinch(.changed, start, g.scale, CGSize(width: at.x - start.x, height: at.y - start.y))
            default:
                parent.pinch(.ended, start, g.scale, .zero)
            }
        }

        @objc func onPan(_ g: UIPanGestureRecognizer) {
            let t = g.translation(in: g.view)
            switch g.state {
            case .began: parent.pan(.began, .zero)
            case .changed: parent.pan(.changed, CGSize(width: t.x, height: t.y))
            default: parent.pan(.ended, CGSize(width: t.x, height: t.y))
            }
        }

        @objc func onTap(_ g: UITapGestureRecognizer) { parent.tap(g.location(in: g.view)) }
        @objc func onDouble(_ g: UITapGestureRecognizer) { parent.doubleTap(g.location(in: g.view)) }

        // one finger pans the map only when zoomed in; otherwise it's the page's
        func gestureRecognizerShouldBegin(_ g: UIGestureRecognizer) -> Bool {
            g === panGR ? parent.canPan() : true
        }
        // pinch and pan together (a pinch that drifts pans)
        func gestureRecognizer(_ g: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith o: UIGestureRecognizer) -> Bool {
            (g === pinchGR && o === panGR) || (g === panGR && o === pinchGR)
        }
        // while the map can pan, the page's scroll waits for the map's pan to fail
        func gestureRecognizer(_ g: UIGestureRecognizer, shouldBeRequiredToFailBy o: UIGestureRecognizer) -> Bool {
            g === panGR && parent.canPan() && o === pageScroll(g.view)?.panGestureRecognizer
        }
    }
}
