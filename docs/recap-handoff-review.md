# Tổng kết · Phiếu nhận bàn giao Notes Lab

- Khởi động ở checkout mới bằng `./init.sh`. Chọn UUID iPhone available với `xcrun simctl list devices available`, chạy `./verify.sh <Simulator UUID>` và đợi lệnh thoát trước khi đọc result bundle. Nguồn: `AGENTS.md` và `session-handoff.md`.
- `claude-progress.md` ghi kết quả lịch sử: verify exit 0 trên iPhone 17 Pro Max / iOS 26.4, 5 package test pass, 0 SwiftLint violation, 2 XCUITest pass. Hai ca UI của checkpoint là mở ghi chú nguồn và tìm đoạn cuối đã import. Bản ghi không xác minh thiết bị thật, highlight hoặc empty state.
- Giữ `highlight-matches` ở `not_started`: mục này có 0 evidence trong `feature_list.json` và cần test xác minh chính phần chữ khớp được tô đậm.
- Chọn `highlight-matches` (priority 3) làm việc kế. Giữ noteID, fixture và hành vi mở nguồn, chờ đến khi ca liên quan pass và có evidence đúng revision mới cập nhật trạng thái.
