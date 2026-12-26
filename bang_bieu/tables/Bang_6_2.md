# Bảng 6.2. Tổng hợp kết quả kiểm tra lại sau khi khắc phục

| Nhóm | Biện pháp khắc phục | Kết quả kiểm tra lại |
| --- | --- | --- |
| API1 | Kiểm tra quyền sở hữu hồ sơ | Từ chối yêu cầu, mã 403 |
| API2 | Tăng cường xác thực | Từ chối mật khẩu yếu và khóa tài khoản tạm thời |
| API3 | Giới hạn thuộc tính cập nhật | Vai trò vẫn là Customer |
| API4 | Giới hạn tần suất đăng nhập | Ghi nhận mã 429, cần xác nhận lại ngưỡng |
| API5 | Kiểm tra quyền chức năng | Từ chối yêu cầu, mã 403 |
| API6 | Kiểm tra lịch sử sử dụng mã | Không cấp thêm ưu đãi |
| API7 | Kiểm soát địa chỉ nội bộ | Từ chối yêu cầu, mã 400 |
| API8 | Điều chỉnh cấu hình bảo mật | Gỡ chức năng gỡ lỗi và giới hạn CORS |
| API9 | Loại bỏ chức năng không cần thiết | Trả về mã 404 |
| API10 | Kiểm soát dữ liệu tiếp nhận | Ghi nhận mã 400, cần xác nhận riêng bước kiểm tra nội dung |

[Danh mục bảng biểu](README.md)
