# Checklist trước khi bàn giao

| Điều kiện | Cách xác nhận | Evidence |
| --- | --- | --- |
| Build | Chạy ./verify.sh với UUID Simulator đã chọn. | Build trong lượt UI test; ghi destination và log vào progress. |
| Tests | Preflight, SwiftLint và tất cả ca UI của scheme NotesLab chạy đạt. | Ghi 5 package test, lint và kết quả hai ca UI từ bundle. |
| Tiến độ | Đối chiếu feature list, progress và handoff. | Mỗi mục passing có kết quả đã kiểm; backlog vẫn giữ. |
| Artifact | Đưa đúng scratch log ra ngoài checkout, giữ log kiểm và bundle. | Đối chiếu Git status và phạm vi diff. |
| Startup | Clone checkpoint rồi chạy ./init.sh. | Project generated, READY và package test pass. Ghi kết quả nhận bàn giao ngoài checkout. |
