# Graph fixture Notes Lab

State ghi mode, revision, thời điểm UTC, budget, attempts, feedback, node kế và history.
Một lượt có một writer vào thư mục riêng. Mỗi cạnh cập nhật state qua file tạm
cùng thư mục và thay file sau khi ghi thành công.

| Node | Điều kiện | Cạnh |
| --- | --- | --- |
| preflight | READY | implement |
| preflight | Thiếu hoặc sai điều kiện | BLOCKED, attempts = 0 |
| implement | Maker tạo được candidate | verify |
| implement | Maker lỗi | BLOCKED |
| verify | PASS | ACCEPT |
| verify | RETRY còn budget | implement |
| verify | RETRY hết budget | STOP_BUDGET |
| verify | Evaluator lỗi hoặc verdict lạ | BLOCKED |

Giữ app và fixture. ACCEPT nghĩa là output fixture đã đạt, không publish.
