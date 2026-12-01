# Tiến độ Notes Lab

- Bài 11 tái hiện lỗi trên 673ccc5: cùng ImportTailTests.testSearchFindsImportedTail fail ở assertion đoạn cuối, exit 65.
- Chỉ thêm Logger: import_parse fixture=simulator inputParagraphs=3 outputParagraphs=2, search_submit resultCount=0. Cùng ca vẫn đỏ.
- Sau chuyển parse sang NotesCore và giữ hết body: inputParagraphs=3 outputParagraphs=3, search_submit resultCount=1, cùng XCUITest pass (exit 0, iPhone 17 Pro Max / iOS 26.4).
- SwiftPM pass 5 test, gồm fixtureParserPreservesTailParagraph. Không có import SwiftUI, UIKit hoặc OSLog trong NotesCore/Sources. App giữ bundle I/O.
- Diff fixture, UI test và project rỗng. Log chứa ID fixture tổng hợp và số lượng. Đọc docs/sprint-contract.md để xem phạm vi và tiêu chí.
