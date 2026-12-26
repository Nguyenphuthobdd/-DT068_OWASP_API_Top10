# Bảng 7.1. So sánh kết quả trước và sau khi khắc phục

| Nhóm | Trước khắc phục | Sau khắc phục |
| --- | --- | --- |
| API1 | Thay đổi được hồ sơ người khác | Bị từ chối với mã 403 |
| API2 | Chấp nhận mật khẩu yếu | Từ chối mật khẩu yếu và khóa tài khoản tạm thời |
| API3 | Tự thay đổi vai trò | Giữ nguyên vai trò Customer |
| API4 | 30 lần phản hồi mã 401 | 30 lần phản hồi mã 429 |
| API5 | Xóa món ăn thành công | Bị từ chối với mã 403 |
| API6 | Nhận ưu đãi nhiều lần | Chỉ nhận ưu đãi lần đầu |
| API7 | Truy cập được địa chỉ nội bộ | Bị từ chối với mã 400 |
| API8 | Công khai thông tin hệ thống | Gỡ chức năng gỡ lỗi và giới hạn CORS |
| API9 | Truy cập được chức năng ẩn | Phản hồi mã 404 |
| API10 | Lưu dữ liệu JSON làm hình ảnh | Yêu cầu bị từ chối với mã 400 |

[Danh mục bảng biểu](README.md)
