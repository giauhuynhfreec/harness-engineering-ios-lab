# Tiến độ Notes Lab

- Checkpoint được kiểm: `lesson-05-starter` (`6906271`).
- Đã xác nhận: NotesSearch.matches trả đoạn khớp và noteID. SwiftUI dùng ID đó để tìm note rồi gọi detail(note).
- Evidence trên checkpoint: ./init.sh exit 0, XcodeGen sinh project, 2 Swift Testing test pass. Chưa chạy XCUITest hoặc Simulator build trong lượt này.
- Việc còn dở: tìm theo title-only chưa có test riêng, chưa sửa implementation.
- Bước tiếp theo: thêm một Swift Testing case trong NotesCore/Tests/NotesCoreTests/NotesSearchTests.swift. Cho title khớp nhưng body không chứa query, kiểm noteID. Chạy lại package test và ghi assertion, rồi dừng trước khi sửa implementation.
