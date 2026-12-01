# Notes Lab

- Đọc [PRODUCT.md](PRODUCT.md) để biết hành vi và phạm vi persistence.
- Đọc [ARCHITECTURE.md](ARCHITECTURE.md) để tìm entry point import, search, UI và test.
- Đọc [feature_list.json](feature_list.json) và [claude-progress.md](claude-progress.md) trước khi sửa.
- Chạy `./verify.sh` cho package test và Simulator build. Xem bài 10 để chạy test mở nguồn trên UI.

## Ghi chú build và UI dồn vào root

- Khi sửa project, chỉnh project.yml rồi chạy xcodegen generate. File .xcodeproj là artifact sinh lại. Xcode 26.3, deployment target iOS 18.0.
- Nếu build Simulator hỏng, đọc lỗi đầu tiên. Dùng verify.sh để kiểm Swift package và Simulator build. Không tính build thành UI test.
- Khi sửa nút Mở nguồn, giữ ID của kết quả. Fixture simctl phải mở Simulator. Bài 10 lưu hai result bundle và diff.
- Với task package chỉ chạy logic, vẫn đọc toàn bộ ghi chú Simulator trên đây dù không cần thay UI.
