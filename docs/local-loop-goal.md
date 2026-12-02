# Goal · Vòng lặp output tìm kiếm

- Goal: candidate khớp đủ blank_query, body_only, title_only, title_and_body về noteID, index và passage.
- Maker: scripts/make-loop-candidate.sh phát lại candidate tương ứng với feedback.
- Evaluator: scripts/evaluate-loop-candidate.sh đối chiếu độc lập với LoopFixtures/expected.json.
- Dừng: ACCEPT khi PASS; STOP_BUDGET sau tối đa ba lượt chưa đạt; BLOCKED khi dữ liệu hoặc tool lỗi.
- Phạm vi: chỉ ghi candidate và loop-state.tsv ngoài checkout. Giữ source, fixture và evaluator.
