# Tiến độ Notes Lab

- Bài 08 đã kiểm title-search ở checkpoint eabff62 và điền verification, evidence vào feature_list.json. Test lọc chạy đúng 2 ca, exit 0; không có thay đổi source hoặc test.
- jq -er -f scripts/check-feature-list.jq feature_list.json trả FEATURE LIST OK. Checker kiểm nội dung bản ghi; log Swift Testing xác minh hành vi.
- Lượt này chỉ kiểm package. Open-source giữ evidence XCUITest lịch sử. Hai việc UI vẫn chờ trong feature_list.json.
