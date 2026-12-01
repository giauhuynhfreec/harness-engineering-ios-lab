# Notes Lab

Logic tìm kiếm nằm trong NotesCore, giao diện nằm trong NotesLab. Chỉ làm feature được chọn từ feature_list.json.

- Đọc claude-progress.md và chạy ./init.sh trước khi sửa.
- Khi tìm theo tiêu đề, trả một kết quả có thể mở nguồn nếu nội dung không khớp. Khi nội dung đã khớp, giữ đúng các đoạn hiện có, tránh kết quả trùng.
- Giữ tìm kiếm không phân biệt hoa thường và query trắng trả rỗng.
- Kiểm bằng `CLANG_MODULE_CACHE_PATH="$PWD/.build/clang-cache" swift test --package-path NotesCore --disable-sandbox --cache-path "$PWD/.build/swift-cache"`. Giữ sandbox Codex. Cờ SwiftPM dùng cho manifest của package Lab không có dependency ngoài. Ghi bằng chứng trước khi đổi trạng thái sang passing.
