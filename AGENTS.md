# Notes Lab

NotesCore xử lý logic tìm kiếm. NotesLab cung cấp giao diện SwiftUI.
Giữ nguyên app trong bài audit hướng dẫn. Đọc feature_list.json và claude-progress.md trước khi sửa.
Chạy ./init.sh để sinh project và kiểm baseline package.

- Đọc [PRODUCT.md](PRODUCT.md) và [ARCHITECTURE.md](ARCHITECTURE.md) khi cần xác nhận hành vi hoặc tìm entry point.
- Khi sửa project.yml, dependency hoặc build, đọc [Build](docs/build.md).
- Khi sửa import, search hoặc điều hướng qua UI, đọc [Kiểm UI](docs/ui-verification.md).

## Phạm vi làm việc

- Mỗi phiên chỉ giữ một feature ở trạng thái in_progress. Nếu có nhiều mục cùng mở, chọn theo priority và trả mục chưa làm về not_started.
- Đọc task-prompt.md để biết tiêu chí, file được sửa và điểm dừng. Chỉ chuyển sang passing khi đã chạy kiểm và ghi evidence.
- Khi bị chặn, ghi lỗi và điều kiện cần giải quyết. Dừng phiên trước khi mở thêm feature.

## Kiểm bản ghi feature

- Dùng jq -er -f scripts/check-feature-list.jq feature_list.json để kiểm trạng thái và trường evidence.
- Chạy đúng verification của feature trước khi ghi evidence; checker chỉ đọc dữ liệu, không chạy lệnh trong JSON.
