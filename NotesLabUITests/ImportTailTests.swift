import XCTest

final class ImportTailTests: XCTestCase {
    func testSearchFindsImportedTail() {
        let app = XCUIApplication()
        app.launch()
        app.buttons["import-fixtures"].tap()
        app.tabBars.buttons["Tìm kiếm"].tap()

        let query = app.textFields["search-query"]
        XCTAssertTrue(query.waitForExistence(timeout: 5))
        query.tap()
        query.typeText("tailmarker\n")

        let source = app.buttons["open-source-simulator:2"]
        XCTAssertTrue(source.waitForExistence(timeout: 5), "Đoạn cuối đã import phải có kết quả tìm.")
    }
}
