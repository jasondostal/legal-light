import XCTest

/// "See something wrong?": the Email us button is on the main screen and in
/// Settings, and a phone with no mail app gets the address instead of a dead button.
final class FeedbackTests: XCTestCase {
    func testEmailUsButton() {
        let app = XCUIApplication()
        app.launchArguments = ["-store", "-place", "Stevens Point", "-rules", "waterfowl", "-seenDisclaimer", "YES", "-seenWhatsNew.1.2", "YES", "-scroll", "feedback"]
        app.launch()
        let email = app.buttons["feedback.email"]
        XCTAssertTrue(email.waitForExistence(timeout: 10))
        XCTAssertTrue(email.isHittable)
        email.tap()
        // the simulator has no mail app: the address is copied and shown
        let copied = app.staticTexts.matching(NSPredicate(format: "label CONTAINS 'Address copied'")).firstMatch
        let left = app.wait(for: .runningBackground, timeout: 4)
        if !left { XCTAssertTrue(copied.waitForExistence(timeout: 3)) }
        try? app.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: "/tmp/claude-501/feedback-tapped.png"))
        print("STEP left the app: \(left), copied shown: \(copied.exists)")
    }

    func testSettingsHasIt() {
        let app = XCUIApplication()
        app.launchArguments = ["-store", "-seenDisclaimer", "YES", "-seenWhatsNew.1.2", "YES", "-settings", "-settingsat", "feedback"]
        app.launch()
        XCTAssertTrue(app.buttons["feedback.email"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts.matching(NSPredicate(format: "label BEGINSWITH 'Version 1.'")).firstMatch.exists)
    }
}
