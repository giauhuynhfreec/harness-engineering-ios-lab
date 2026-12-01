# Build

Áp dụng khi sửa project.yml, dependency, toolchain hoặc build.
Chỉnh project.yml rồi chạy xcodegen generate. File .xcodeproj được sinh lại.
Xcode 26.3, deployment target iOS 18.0. Lấy UUID iPhone từ xcrun simctl list devices available, rồi chạy ./verify.sh <Simulator UUID> để kiểm package, lint và hai ca UI.
Nếu fail, đọc lỗi đầu tiên. Bundle nằm ở đường dẫn được in khi verify bắt đầu.
