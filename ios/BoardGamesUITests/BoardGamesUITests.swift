import XCTest

@MainActor
final class BoardGamesUITests: XCTestCase {
    private var app: XCUIApplication!
    private var page: XCUIElementQuery { app.webViews }

    override func setUp() async throws {
        continueAfterFailure = false
        app = XCUIApplication()
        open()
    }

    private func open() {
        app.launch()
        XCTAssertTrue(page.buttons["About"].waitForExistence(timeout: 60), "The page did not open")
        // On a slow simulator the page can be read before it is drawn, and a tap is lost then.
        sleep(4)
    }

    private func openAbout() {
        for _ in 0..<3 where !text("Version 4.5, iOS app").exists {
            page.buttons["About"].tap()
            if text("Version 4.5, iOS app").waitForExistence(timeout: 5) { return }
        }
        XCTAssertTrue(text("Version 4.5, iOS app").exists, "About did not open")
    }

    private func turnOnAdminView() {
        let off = page.switches["Admin view: off"], on = page.switches["Admin view: on"]
        // It may still be on from the check before this one.
        if on.waitForExistence(timeout: 2) { return }
        XCTAssertTrue(off.waitForExistence(timeout: 10))
        for _ in 0..<12 where !off.isHittable { app.swipeUp() }
        sleep(1)
        off.tap()
        XCTAssertTrue(on.waitForExistence(timeout: 5))
    }

    func testAboutShowsVersion() {
        picture("map")
        openAbout()
        picture("about")
    }

    func testPlayAgainstTheComputer() {
        page.links["Tapatan"].firstMatch.tap()
        XCTAssertTrue(page.switches["Play"].waitForExistence(timeout: 10))
        picture("lesson")
        page.switches["Play"].tap()
        XCTAssertTrue(text("Your turn").waitForExistence(timeout: 10))
        picture("play")
    }

    func testSettingsAreKept() {
        openAbout()
        turnOnAdminView()
        // Close and open the app twice. Give the page a moment to save first.
        for _ in 0..<2 {
            sleep(3)
            app.terminate()
            sleep(2)
            open()
            XCTAssertFalse(page.buttons["Skip"].exists, "The welcome note came back, so nothing was saved")
            openAbout()
            XCTAssertTrue(page.switches["Admin view: on"].waitForExistence(timeout: 5))
        }
    }

    /// One simulator cannot scan a friend's code, but it can make its own, and the page then tests a direct link to itself.
    func testTwoPhonesCode() {
        openAbout()
        turnOnAdminView()
        for _ in 0..<12 where !page.buttons["Close"].firstMatch.isHittable { app.swipeDown() }
        page.buttons["Close"].firstMatch.tap()
        XCTAssertTrue(page.buttons["Two phones"].waitForExistence(timeout: 60))
        page.buttons["Two phones"].firstMatch.tap()
        page.buttons["Show my code"].firstMatch.tap()
        answerQuestions()
        XCTAssertTrue(page.images["Pairing code"].waitForExistence(timeout: 30), "No code was made")
        sleep(6)
        picture("code")
        page.buttons["Close"].firstMatch.tap()
        openAbout()
        let fine = text("self test: fine")
        let found = fine.waitForExistence(timeout: 10)
        for _ in 0..<12 where !page.buttons["Copy log"].isHittable { app.swipeUp() }
        picture("log")
        XCTAssertTrue(found, "The direct link did not open")
    }

    func testOutsideLinkOpensOnTop() {
        openAbout()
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
