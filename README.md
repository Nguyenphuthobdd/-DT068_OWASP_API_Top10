# DT068 | Kiểm thử API theo OWASP API Top 10

**Báo cáo cuối kỳ môn An toàn và Bảo mật Hệ thống Thông tin**  
Trường Đại học Tài nguyên và Môi trường Thành phố Hồ Chí Minh

| Thông tin | Chi tiết |
| --- | --- |
| Sinh viên | Nguyễn Phú Thọ |
| Mã số sinh viên | 1150080158 |
| Lớp | 11_ĐH_CNPM2 |
| Giảng viên hướng dẫn | ThS. Phạm Trọng Huynh |

## Mục tiêu

Đồ án đánh giá 10 nhóm rủi ro trong [OWASP API Security Top 10 năm 2023](https://owasp.org/API-Security/editions/2023/en/0x11-t10/) trên hệ thống mô phỏng nhà hàng [Damn Vulnerable RESTaurant API](https://github.com/theowni/Damn-Vulnerable-RESTaurant-API-Game). Mã nguồn tại đây là phiên bản sinh viên đã chỉnh sửa. Chương 5 của báo cáo trình bày kết quả trên bản gốc. Chương 6 và 7 mô tả các thay đổi và đối chiếu kết quả kiểm tra lại.

## Phạm vi và kết quả

Sinh viên điều chỉnh 12 tệp mã nguồn. Việc đánh giá dựa trên mã trạng thái HTTP, nội dung phản hồi và trạng thái dữ liệu sau mỗi thao tác.

| Nhóm | Kết quả ghi nhận trong môi trường thực nghiệm |
| --- | --- |
| API1, API3, API5 | Hệ thống từ chối thao tác sửa hồ sơ người khác và xóa món trái quyền. Vai trò khách hàng được giữ nguyên khi cập nhật hồ sơ. |
| API2, API4, API6 | Hệ thống từ chối mật khẩu yếu, giới hạn đăng nhập và không cấp ưu đãi lần thứ hai cho cùng một mã. |
| API7, API10 | Hệ thống từ chối địa chỉ nội bộ trong cả hai trường hợp đã kiểm tra. |
| API8, API9 | Chức năng gỡ lỗi và các đường dẫn đã loại bỏ trả về mã 404. |

**Giới hạn kiểm chứng.** Ba nội dung cần thêm bằng chứng là xác minh chữ ký JWT, ngưỡng giới hạn đăng nhập và kiểm tra định dạng ảnh độc lập với kiểm tra địa chỉ. Kết quả chỉ áp dụng cho các trường hợp đã thực hiện.

## Cài đặt và chạy cục bộ

> Chỉ sử dụng trong môi trường thực hành cách ly với dữ liệu giả lập. Giữ cổng 8091 ở chế độ riêng tư. Không triển khai ứng dụng này trên máy chủ công cộng.

Cần có Docker và Docker Compose. Ứng dụng sử dụng Python 3.10, FastAPI và PostgreSQL 15. Trước khi chạy, kiểm tra cấu hình trong `docker-compose.yml`. Chỉ cho phép truy cập từ máy cục bộ bằng ánh xạ `127.0.0.1:8091:8091`, bỏ quyền `privileged` và `SYS_ADMIN` của dịch vụ web, đồng thời dùng thông tin kết nối riêng cho môi trường thực hành. Không đưa thông tin bí mật vào Git.

Tại thư mục chứa `docker-compose.yml`, chạy các lệnh sau để xây dựng ứng dụng và kiểm tra trạng thái dịch vụ.

```bash
docker compose up --build -d
docker compose ps
```

Khi dịch vụ `db` sẵn sàng và `web` đang chạy, mở [tài liệu API](http://localhost:8091/docs). Nếu dùng GitHub Codespaces, mở cổng 8091 từ thẻ Ports ở chế độ Private và thêm `/docs` vào cuối địa chỉ.

Để dừng ứng dụng và giữ lại dữ liệu, chạy `docker compose down`.

## Cấu trúc mã nguồn

| Đường dẫn | Nội dung |
| --- | --- |
| `app/apis/` | Các chức năng API và xử lý nghiệp vụ |
| `app/migrations/` | Các thay đổi cấu trúc cơ sở dữ liệu |
| `app/tests/` | Các kiểm thử Python đi kèm dự án gốc |
| `Dockerfile`, `docker-compose.yml` | Cấu hình xây dựng và triển khai ứng dụng |
| `pyproject.toml`, `poetry.lock` | Khai báo và cố định phiên bản thư viện |

Bộ 18 trường hợp kiểm thử Java được mô tả tại mục 4.9 của báo cáo chưa có trong bản mã nguồn này.

## Tài liệu và giấy phép

Bài báo nền của Assal và cộng sự (2025), [Software security in practice: knowledge and motivation](https://doi.org/10.1093/cybsec/tyaf005), là cơ sở để thảo luận về việc học bảo mật thông qua thực hành.

Dự án kế thừa mã nguồn của [theowni](https://github.com/theowni/Damn-Vulnerable-RESTaurant-API-Game) theo [GNU GPL phiên bản 3](LICENSE). Các thay đổi phục vụ đồ án DT068 do Nguyễn Phú Thọ thực hiện trong tháng 12 năm 2026.
