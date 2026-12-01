# Bàn giao Notes Lab

## Đã kiểm ở checkpoint này

- App, fixture, test, project giữ nguyên từ 4925a05. ./verify.sh <Simulator UUID> exit 0 trên iPhone 17 Pro Max / iOS 26.4. 5 package test, lint 0 violation, 2 XCUITest pass. Xem claude-progress.md và feature_list.json.
- Scratch log đã cất ngoài repo. Kết quả thật ở log và bundle theo dòng đầu của verify.

## Thay đổi và phần chưa kiểm

- Verify có lint và XCUITest; thêm checklist và quality document.
- Chưa kiểm thiết bị thật. highlight-matches và empty-search-message còn trong backlog.

## Bước tiếp

- Chọn highlight-matches vì là mục not_started có priority cao nhất. Đạt khi phần khớp trong đoạn trích được tô đậm trên UI, ca tương ứng chạy pass. Giữ noteID, fixture và hành vi mở nguồn.

## Lệnh

- Startup: ./init.sh.
- Verify: xcrun simctl list devices available, sau đó ./verify.sh <Simulator UUID>; đợi chạy xong trước khi đọc result bundle.
