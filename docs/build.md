# Build

Áp dụng khi sửa project.yml, dependency, toolchain hoặc build.
Chỉnh project.yml rồi chạy xcodegen generate. File .xcodeproj được sinh lại.
Xcode 26.3, deployment target iOS 18.0. Chạy ./verify.sh để kiểm package và Simulator build.
Nếu fail, đọc lỗi đầu tiên. Build không xác nhận hành vi UI.
