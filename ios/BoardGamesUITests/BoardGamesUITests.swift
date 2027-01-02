import XCTest

@MainActor
final class BoardGamesUITests: XCTestCase {
    private var app: XCUIApplication!
    private var page: XCUIElementQuery { app.webViews }

    override func setUp() async throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
        XCTAssertTrue(page.buttons["About"].waitForExistence(timeout: 60), "The page did not open")
    }

    func testAboutShowsVersion() {
        picture("start")
        sleep(3)
        picture("map")
        page.buttons["About"].tap()
        XCTAssertTrue(text("Version 4.5, iOS app").waitForExistence(timeout: 10))
        picture("about")
    }

    func testPlayAgainstTheComputer() {
        page.links["Tapatan"].firstMatch.tap()
        XCTAssertTrue(tab("Play").waitForExistence(timeout: 10))
        picture("lesson")
        tab("Play").tap()
        XCTAssertTrue(text("Your turn").waitForExistence(timeout: 10))
        picture("play")
    }

    func testSettingsAreKept() {
        let skip = page.buttons["Skip"].firstMatch
        if skip.waitForExistence(timeout: 5) { skip.tap() }
        sleep(2)
        app.terminate()
        app.launch()
        XCTAssertTrue(page.buttons["About"].waitForExistence(timeout: 60))
        XCTAssertFalse(page.buttons["Skip"].exists, "The welcome note came back, so nothing was saved")
    }

    /// One simulator cannot scan a friend's code, but it can make its own, and the page then tests a direct link to itself.
    func testTwoPhonesCode() {
        page.buttons["About"].tap()
        let admin = page.switches.firstMatch
        XCTAssertTrue(admin.waitForExistence(timeout: 10))
        for _ in 0..<12 where !admin.isHittable { app.swipeUp() }
        admin.tap()
        XCTAssertTrue(page.switches["Admin view: on"].waitForExistence(timeout: 5))
        // Give the page a moment to save before the app is closed.
        sleep(3)
        app.terminate()
        app.launch()
        XCTAssertTrue(page.buttons["Two phones"].waitForExistence(timeout: 60))
        page.buttons["Two phones"].firstMatch.tap()
        page.buttons["Show my code"].firstMatch.tap()
        answerQuestions()
        XCTAssertTrue(page.images["Pairing code"].waitForExistence(timeout: 30), "No code was made")
        sleep(6)
        picture("code")
        page.buttons["Close"].firstMatch.tap()
        page.buttons["About"].tap()
        let fine = text("self test: fine")
        let found = fine.waitForExistence(timeout: 10)
        for _ in 0..<12 where !page.buttons["Copy log"].isHittable { app.swipeUp() }
        picture("log")
        XCTAssertTrue(found, "The direct link did not open")
    }

    func testOutsideLinkOpensOnTop() {
        page.buttons["About"].tap()
        let link = page.links["Netlify’s privacy page"].firstMatch
        XCTAssertTrue(link.waitForExistence(timeout: 10))
        for _ in 0..<12 where !link.isHittable { app.swipeUp() }
        link.tap()
        sleep(6)
        picture("link")
        XCTAssertEqual(app.state, .runningForeground)
        XCTAssertFalse(page.buttons["Delete what is saved on this phone"].isHittable, "The link did not open")
    }

    private func text(_ part: String) -> XCUIElement {
        page.staticTexts.containing(NSPredicate(format: "label CONTAINS %@", part)).firstMatch
    }

    /// A button that can be on or off is not a plain button to the test system, so this looks at the name only.
    private func tab(_ name: String) -> XCUIElement {
        page.descendants(matching: .any).matching(NSPredicate(format: "label == %@ AND elementType != %d", name, XCUIElement.ElementType.staticText.rawValue)).firstMatch
    }

    /// iOS asks about the camera and the local network.
    private func answerQuestions() {
        let springboard = XCUIApplication(bundleIdentifier: "com.apple.springboard")
        for _ in 0..<2 {
            let allow = springboard.buttons["Allow"].firstMatch
            if allow.waitForExistence(timeout: 5) { allow.tap() }
        }
    }

    private func picture(_ name: String) {
        let shot = XCTAttachment(screenshot: app.screenshot())
        shot.name = name
        shot.lifetime = .keepAlways
        add(shot)
    }
}
