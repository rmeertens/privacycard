import XCTest

/// Walks the main flows and keeps a screenshot of each screen (also used for the App Store listing).
final class PrivacyCardUITests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments = ["-PCDisableFeedback"]
        app.launch()
    }

    private func snap(_ name: String) {
        let a = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        a.name = name
        a.lifetime = .keepAlways
        add(a)
    }

    func testBrowseOpenCardAndFullScreen() {
        XCTAssertTrue(app.navigationBars["PrivacyCard"].waitForExistence(timeout: 10))
        let ah = app.buttons["store-albert-heijn"]
        XCTAssertTrue(ah.waitForExistence(timeout: 5))
        snap("01-list")

        ah.tap()
        XCTAssertTrue(app.buttons["barcode"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["barcode"].label.contains("2623068685576"))
        snap("02-card")

        app.buttons["fullscreen"].tap()
        XCTAssertTrue(app.buttons["done"].waitForExistence(timeout: 5))
        snap("03-fullscreen")

        app.buttons["done"].tap()
        XCTAssertTrue(app.buttons["copy"].waitForExistence(timeout: 5))
        app.buttons["copy"].tap()
        XCTAssertTrue(app.buttons["Copied"].waitForExistence(timeout: 2))
    }

    func testQRCard() {
        let coop = app.buttons["store-coop"]
        XCTAssertTrue(coop.waitForExistence(timeout: 10))
        coop.tap()
        XCTAssertTrue(app.buttons["barcode"].waitForExistence(timeout: 5))
        snap("04-qr")
    }

    func testSearchFilters() {
        let field = app.searchFields.firstMatch
        XCTAssertTrue(field.waitForExistence(timeout: 10))
        // Search sits at the top, above the first card.
        XCTAssertLessThan(field.frame.minY, app.buttons["store-tesco"].frame.minY)
        field.tap()
        field.typeText("nectar")
        XCTAssertTrue(app.buttons["store-sainsburys"].waitForExistence(timeout: 3))
        XCTAssertFalse(app.buttons["store-tesco"].exists)
        snap("05-search")

        field.typeText("zzz")
        XCTAssertTrue(app.staticTexts["no-match"].waitForExistence(timeout: 3))
    }

    func testReportWorked() {
        let tesco = app.buttons["store-tesco"]
        XCTAssertTrue(tesco.waitForExistence(timeout: 10))
        tesco.tap()
        let worked = app.buttons["report-worked"]
        if !worked.isHittable { app.swipeUp() }
        XCTAssertTrue(worked.waitForExistence(timeout: 5))
        worked.tap()
        XCTAssertTrue(app.staticTexts["report-thanks"].waitForExistence(timeout: 3))
        XCTAssertTrue(worked.isSelected)
        snap("07-report")
        app.buttons["report-failed"].tap()
        XCTAssertTrue(app.buttons["report-failed"].isSelected)
        XCTAssertFalse(worked.isSelected)
    }

    func testAbout() {
        app.buttons["About"].tap()
        XCTAssertTrue(app.staticTexts["Not affiliated"].waitForExistence(timeout: 5))
        snap("06-about")
    }

    /// Sends one real search and report to the live backend. Off by default; run with
    /// TEST_RUNNER_PC_E2E=1 xcodebuild ... -only-testing:PrivacyCardUITests/PrivacyCardUITests/testLiveFeedback
    func testLiveFeedback() throws {
        try XCTSkipUnless(ProcessInfo.processInfo.environment["PC_E2E"] == "1", "live backend test")
        app.terminate()
        app.launchArguments = []
        app.launch()
        let field = app.searchFields.firstMatch
        XCTAssertTrue(field.waitForExistence(timeout: 10))
        field.tap()
        field.typeText("zz-e2e-check")
        sleep(4) // search is sent after a 1.5 s pause
        field.typeText(String(repeating: XCUIKeyboardKey.delete.rawValue, count: 12))
        let tesco = app.buttons["store-tesco"]
        XCTAssertTrue(tesco.waitForExistence(timeout: 5))
        tesco.tap()
        let failed = app.buttons["report-failed"]
        if !failed.isHittable { app.swipeUp() }
        // An answer already given isn't sent again, so pick the one not selected yet.
        (failed.isSelected ? app.buttons["report-worked"] : failed).tap()
        sleep(3)
    }
}
