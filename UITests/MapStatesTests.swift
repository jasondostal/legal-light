import XCTest

/// The map across states: reading a spot in North Dakota, its zone layers, a
/// spot picked in Minnesota from the map, and flying back to Wisconsin when
/// the spot changes from the sheet.
final class MapStatesTests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    func testMapAcrossStates() {
        let app = XCUIApplication()
        app.launchArguments = ["-store", "-layers", "", "-place", "ND:Bismarck", "-rules", "ducks", "-scroll", "map"]
        app.launch()
        let map = app.descendants(matching: .any)["zonemap"]
        XCTAssertTrue(map.waitForExistence(timeout: 10))
        func z() -> String { app.descendants(matching: .any)["mapzoom"].value as? String ?? "?" }
        func text(_ s: String) -> XCUIElement { app.staticTexts.matching(NSPredicate(format: "label CONTAINS %@", s)).firstMatch }
        func shot(_ n: String) { try? app.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "/tmp/claude-501/mapstates-\(n).png")) }

        XCTAssertTrue(text("NORTH DAKOTA").exists, "header names the state")
        XCTAssertTrue(app.buttons["Duck units"].isSelected, "ducks picks the duck units by default")
        print("STEP North Dakota fit: \(z())")

        // read a spot in eastern North Dakota
        map.coordinate(withNormalizedOffset: CGVector(dx: 0.72, dy: 0.55)).tap()
        let nd = text("Co., ND")
        XCTAssertTrue(nd.waitForExistence(timeout: 3), "a tap in ND reads an ND county")
        print("STEP ND pick: \(nd.label)")
        XCTAssertTrue(text("duck unit").exists)
        XCTAssertTrue(text("crane Unit").exists, "cranes read the web's way: crane Unit N")
        shot("nd-pick")

        // layers are toggles: a second one on top, both on; tap again, it's off
        app.buttons["Crane units"].tap()
        XCTAssertTrue(app.buttons["Crane units"].isSelected)
        XCTAssertTrue(app.buttons["Duck units"].isSelected, "turning one on leaves the other on")
        XCTAssertEqual(app.buttons["Crane units"].value as? String, "on, shaded")
        XCTAssertEqual(app.buttons["Duck units"].value as? String, "on, outlined")
        app.buttons["Crane units"].tap()
        XCTAssertFalse(app.buttons["Crane units"].isSelected, "a second tap turns it off")
        app.buttons["Duck units"].tap()
        XCTAssertFalse(app.buttons["Duck units"].isSelected, "none on is allowed")
        app.buttons["Duck units"].tap()
        app.buttons["Clear"].tap()

        // out to see Minnesota, read it, use it: the map stays put (you're looking at it)
        app.buttons["Zoom out"].tap(); sleep(1)
        let before = z()
        print("STEP zoomed out: \(before)")
        map.coordinate(withNormalizedOffset: CGVector(dx: 0.86, dy: 0.45)).tap()
        let mn = text("Co., MN")
        XCTAssertTrue(mn.waitForExistence(timeout: 3), "a tap east of ND reads a Minnesota county")
        print("STEP MN pick: \(mn.label)")
        XCTAssertTrue(text("sunrise and sunset at this spot").exists)
        shot("mn-pick")
        app.buttons["Use this spot"].tap(); sleep(1)
        XCTAssertTrue(text("MINNESOTA").waitForExistence(timeout: 3), "the map lights Minnesota")
        XCTAssertTrue(text("You:").exists)
        print("STEP used MN spot: \(z())")
        XCTAssertEqual(z(), before, "a spot used from the map doesn't move the map")
        shot("mn-used")

        // a Wisconsin town from the sheet: the map flies to Wisconsin, fitted
        app.buttons["spotButton"].tap()
        let search = app.textFields["spotSearch"]
        if search.waitForExistence(timeout: 3) { search.tap(); search.typeText("Wausau") }
        let wausau = app.buttons.matching(NSPredicate(format: "label BEGINSWITH 'Wausau'")).firstMatch
        XCTAssertTrue(wausau.waitForExistence(timeout: 3)); wausau.tap()
        sleep(2)
        print("STEP after Wausau: \(z())")
        XCTAssertTrue(app.buttons["Hours zones"].exists, "Wisconsin's layer picker is back")
        XCTAssertEqual(z(), "zoom 1.00", "a new state fits the map to it")
        shot("wi-back")
    }

    /// Screenshot aid: zoomed in outside Wisconsin (towns, county names, zone
    /// labels), and Michigan's waterfowl layer.
    func testZoomedShots() {
        for (place, name) in [("MI:Marquette", "mi"), ("IL:Peoria", "il"), ("ND:Bismarck", "nd")] {
            let app = XCUIApplication()
            app.launchArguments = ["-store", "-layers", "", "-place", place, "-scroll", "map"]
            app.launch()
            XCTAssertTrue(app.descendants(matching: .any)["zonemap"].waitForExistence(timeout: 10))
            app.buttons["Center on your spot"].tap(); sleep(1)
            try? app.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "/tmp/claude-501/mapzoom-\(name).png"))
            if name == "mi" {
                app.buttons["Whole state"].tap()
                // the rule picker has a "Waterfowl" too; the map's picker comes after it
                app.buttons["Waterfowl zones"].tap(); sleep(1)
                try? app.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "/tmp/claude-501/mapzoom-mi-waterfowl.png"))
                app.buttons["Waterfowl zones"].tap()
            }
            app.terminate()
        }
    }
}
