import XCTest

/// The state and game menus (build 12): the state line jumps states, the
/// hunting row picks the game.
final class MenuTests: XCTestCase {
    func testStateAndGameMenus() {
        let app = XCUIApplication()
        app.launchArguments = ["-store", "-layers", "", "-place", "ND:Bismarck", "-rules", "geese", "-forgetspots", "-favorites", ""]
        app.launch()
        func item(_ t: String) -> XCUIElement { app.buttons.matching(NSPredicate(format: "label BEGINSWITH %@", t)).firstMatch }
        func shot(_ n: String) { try? app.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "/tmp/claude-501/menus-\(n).png")) }
        let state = app.buttons["stateMenu"]
        XCTAssertTrue(state.waitForExistence(timeout: 10))
        state.tap(); sleep(1); shot("state-open")
        app.buttons["drop-MN"].tap(); sleep(2)
        XCTAssertTrue(app.staticTexts["Minnesota shooting hours"].exists || app.buttons["stateMenu"].label.contains("Minnesota"), "jumped to Minnesota")
        XCTAssertTrue(app.buttons["spotButton"].label.contains("Brainerd"), "at Minnesota's home town")
        let game = app.buttons["ruleMenu"]
        // below the fold when the What's New card is showing: scroll the page, not the button
        for _ in 0..<3 where !(game.exists && game.isHittable) { app.swipeUp() }
        game.tap(); sleep(1); shot("game-open")
        app.buttons["drop-pheasant"].tap(); sleep(1)
        XCTAssertTrue(app.buttons["ruleMenu"].label.contains("Pheasant"), "picked pheasant")
        shot("game-picked")
    }

    /// Picking a state goes back to the spot last used there, not its home town.
    func testStateRemembersItsSpot() {
        let app = XCUIApplication()
        app.launchArguments = ["-store", "-layers", "", "-place", "MN:Duluth", "-forgetspots", "-favorites", ""]
        app.launch()
        let state = app.buttons["stateMenu"], spot = app.buttons["spotButton"]
        XCTAssertTrue(state.waitForExistence(timeout: 10))
        XCTAssertTrue(spot.label.contains("Duluth"))
        state.tap(); sleep(1)
        app.buttons["drop-ND"].tap(); sleep(2)
        XCTAssertTrue(spot.label.contains("Bismarck"), "North Dakota's home town the first time")
        state.tap(); sleep(1)
        try? app.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "/tmp/claude-501/menus-remembered.png"))
        XCTAssertTrue(app.buttons["drop-MN"].label.contains("Minnesota"))
        app.buttons["drop-MN"].tap(); sleep(2)
        XCTAssertTrue(spot.label.contains("Duluth"), "back at Duluth, not Brainerd: \(spot.label)")
    }
}
