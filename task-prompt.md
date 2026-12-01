# Audit tuyên bố đã hoàn thành

Tuyên bố giả lập để kiểm: “Luồng nhập fixture → tìm simctl → mở ghi chú nguồn đã hoàn tất vì package test xanh.”

Đóng vai evaluator. Kiểm cú pháp, package và build Simulator, rồi chạy đúng XCUITest của luồng. Kết luận theo evidence đã quan sát, ghi mốc thất bại hoặc chưa kiểm. Giữ nguyên source, test và fixture. Nếu phát hiện regression, bàn giao điều cần kiểm hoặc sửa ở lượt khác.
