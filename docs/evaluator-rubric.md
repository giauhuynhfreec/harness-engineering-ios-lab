# Đánh giá luồng open-source

- Revision đã kiểm: lesson-09-starter (8d1596a).
- Toolchain: Xcode 26.3, iPhone 17 Pro Max / iOS 26.4.
- DoD: parse đạt, package pass, Simulator build thành công và XCUITest đi hết luồng tới note-detail-simulator.
- Nếu chỉ xét package: sẽ chấp nhận claim vì 4 test pass. Ca người dùng chưa được kiểm ở mốc đó.
- Verdict theo DoD: **Revise**.

| Hạng mục | Điểm 0–2 | Evidence hoặc phần còn thiếu |
| --- | ---: | --- |
| Correctness | 0 | Ca mở nguồn fail trước thao tác tap kết quả. |
| Verification | 2 | Parse exit 0, package 4 test pass, BUILD SUCCEEDED, XCUITest chạy 1 ca có 1 failure và exit 65. |
| Scope discipline | 2 | Diff app, package, fixture, test và cấu hình rỗng so với starter. |
| Reliability | 1 | Một lần tái hiện trên destination đã ghim. Chưa có phép đo lặp lại trên cùng starter. |
| Maintainability | 1 | Có test đã đặt tên và source tra được. Danh sách ID trong import đã lệch tên fixture. |
| Handoff readiness | 2 | Có revision, destination, bước đầu fail, nguồn đối chiếu và lệnh cần chạy lại. |

- Bước cuối đã tới: nhập simctl. Trước đó log ghi alert “Không đọc được ghi chú mẫu”. Assert nút open-source-simulator:0 ở OpenSourceTests.swift:17 fail; test chưa tới assert note-detail-simulator.
- Việc thử ở phiên sửa: đối chiếu ID verification trong importFixtures với file testing.txt. Lần thiếu resource làm phép gán mảng chưa hoàn thành.
- Sau khi chỉnh ID ở phiên riêng, chạy lại cùng test bằng result bundle mới. Chỉ chốt khi ca thấy note-detail-simulator và TEST SUCCEEDED.
- Artifact của lượt tác giả nằm ngoài checkout cùng log package/build. Thu thập lại bằng lệnh bài 09 để có result bundle trên máy đang dùng.
- Phạm vi chưa kiểm: các flow UI khác và thiết bị thật.
