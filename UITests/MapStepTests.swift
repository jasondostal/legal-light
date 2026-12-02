import XCTest

/// One action at a time, logging the map's zoom after each, to find the step
/// after which gestures stop landing.
final class MapStepTests: XCTestCase {
    func testStepByStep() {
        let app = XCUIApplication()
        app.launchArguments = ["-store", "-layers", "", "-place", "Horicon", "-rules", "waterfowl", "-scroll", "daybar"]
        app.launch()
        // the touch surface itself: "zonemap" is the whole card, and a pinch-out
        // on it started the fingers off the map
        let map = app.descendants(matching: .any)["maptouch"]
        XCTAssertTrue(map.waitForExistence(timeout: 10))
        func log(_ step: String) { print("STEP \(step): \(app.descendants(matching: .any)["mapzoom"].value as? String ?? "?") buttons=\(map.buttons.count)") }
        log("start")
        map.pinch(withScale: 3.0, velocity: 3.0); log("pinch in")
        let zin = app.descendants(matching: .any)["mapzoom"].value as? String ?? ""
        // the synthesizer starts a 0.3 pinch with the fingers off a 380-pt map
        map.pinch(withScale: 0.6, velocity: -1.0); log("pinch out")
        XCTAssertNotEqual(app.descendants(matching: .any)["mapzoom"].value as? String ?? "", zin, "pinch out after zooming in moves the zoom")
        map.pinch(withScale: 3.0, velocity: 3.0); log("pinch in again")
        map.coordinate(withNormalizedOffset: CGVector(dx: 0.35, dy: 0.45)).tap(); log("tap spot")
        map.pinch(withScale: 0.6, velocity: -1.0); log("pinch out after tap (pick showing)")
        map.pinch(withScale: 2.0, velocity: 3.0); log("pinch in")
        let use = app.buttons["Use this spot"]
        if use.waitForExistence(timeout: 2) { use.tap(); log("use this spot") } else { log("no use button") }
        map.pinch(withScale: 0.6, velocity: -1.0); log("pinch out after use")
        map.pinch(withScale: 3.0, velocity: 3.0); log("pinch in after use")
        map.doubleTap(); log("double tap")
        map.swipeLeft(); log("swipe")
        map.pinch(withScale: 0.6, velocity: -1.0); log("pinch out")
    }
}
