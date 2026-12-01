import XCTest

final class OpenSourceTests: XCTestCase {
    func testSearchOpensMatchingNote() {
        let app = XCUIApplication()
        app.launch()

        app.buttons["import-fixtures"].tap()
        app.tabBars.buttons["Tìm kiếm"].tap()

        let query = app.textFields["search-query"]
        XCTAssertTrue(query.waitForExistence(timeout: 5))
        query.tap()
        query.typeText("simctl")

        let source = app.buttons["open-source-simulator:0"]
        XCTAssertTrue(source.waitForExistence(timeout: 5))
        source.tap()
        XCTAssertTrue(app.staticTexts["note-detail-simulator"].waitForExistence(timeout: 5))
    }
}
