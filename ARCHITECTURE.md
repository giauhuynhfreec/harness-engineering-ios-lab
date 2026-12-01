# Bản đồ Notes Lab

- `NotesLab/NotesLabApp.swift`: `NotesView.importFixtures()` đọc tài nguyên bundle vào `@State`. `NavigationLink("Mở nguồn")` dùng ghi chú lấy từ `SearchMatch.noteID`. Nếu bổ sung lưu giữ qua relaunch, xem nơi nạp và ghi mảng `notes` trước.
- `NotesLab/Fixtures/`: hai fixture được đóng gói cùng app. Title là đoạn đầu tiên; các đoạn còn lại là nội dung.
- `NotesCore/Sources/NotesCore/Note.swift`: kiểu `Note`, `SearchMatch` và hàm tìm theo đoạn `NotesSearch.matches`. Package không phụ thuộc SwiftUI.
- `NotesCore/Sources/NotesCore/NoteFixture.swift`: chuyển text đã đọc thành `Note` và giữ mọi đoạn body. App giữ bundle I/O, log theo mốc và UI.
- `project.yml`: nguồn cấu hình XcodeGen. `./verify.sh <Simulator UUID>` kiểm package, SwiftLint và XCUITest. `NotesLabUITests/OpenSourceTests.swift` giữ kịch bản end-to-end của bài 10.
- `feature_list.json` ghi tiêu chí và trạng thái feature. `claude-progress.md` ghi evidence và điểm tiếp tục giữa phiên.
