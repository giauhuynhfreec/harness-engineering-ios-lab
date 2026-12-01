# Bước kế · title-search

- Chọn title-search vì có priority cao nhất trong các mục đang mở.
- Pass khi title-only trả một kết quả có title và noteID gốc, body khớp vẫn trả đúng đoạn và chỉ số cũ, query trắng vẫn rỗng.
- Kiểm bằng swift test --package-path NotesCore. Sửa logic và test ở hai file Note.swift, NotesSearchTests.swift, cùng bản ghi harness.
- Giữ UI, fixture, cấu hình build và verification cũ. Ghi evidence, đặt title-search passing rồi kết thúc phiên; hai việc UI ở not_started.
