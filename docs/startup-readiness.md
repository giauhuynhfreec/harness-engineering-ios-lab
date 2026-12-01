# Điều kiện bắt đầu một phiên Notes Lab

- Chạy ./init.sh từ checkout. READY nghĩa là XcodeGen sinh project và package test pass.
- Nếu thấy BLOCKED, ghi lỗi đầu tiên, exit code và điều kiện chạy. Dừng trước khi sửa feature.
- Đọc PRODUCT.md và ARCHITECTURE.md để tìm source. Đọc feature_list.json, claude-progress.md và session-handoff.md để chọn việc tiếp.
- Package preflight không chạy Simulator build hoặc XCUITest. Dùng docs/build.md và docs/ui-verification.md khi phạm vi yêu cầu.
