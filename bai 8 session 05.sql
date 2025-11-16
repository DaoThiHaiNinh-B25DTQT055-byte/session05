INSERT INTO sakila.customer (
 store_id,
 first_name,
 last_name,
 email,
 address_id,
active
)
VALUES (
 2,
 'ANNA',
 'HILL',
 'ANNA.HILL@sakilacustomer.org',
 5,
 1
);

UPDATE sakila.customer
SET email = REPLACE(email, '@sakilacustomer.org', '@sakilacustomer.com')
WHERE first_name = 'JENNIFER';

UPDATE sakila.customer
SET active = 0
WHERE customer_id = 25;

/*
SOFT DELETE vs HARD DELETE

1. Giữ lại lịch sử giao dịch:
   - Trong các hệ thống kinh doanh như Sakila, khách hàng đã từng thuê phim, trả phim, và thanh toán.
   - Nếu xóa vĩnh viễn bằng DELETE, các bảng liên quan (payment, rental) có thể bị mất mối quan hệ
     hoặc gây lỗi khóa ngoại (foreign key).
   → Soft delete giúp giữ toàn bộ lịch sử giao dịch để phục vụ báo cáo và kiểm tra sau này.

2. Hỗ trợ khôi phục tài khoản:
   - Nhiều khách hàng quay lại sau thời gian dài ngừng sử dụng.
   - Nếu dữ liệu bị xóa vĩnh viễn, phải tạo lại từ đầu và mất dữ liệu cũ.
   → Soft delete cho phép kích hoạt lại chỉ bằng một UPDATE.

3. Phục vụ phân tích dữ liệu:
   - Dữ liệu khách hàng không hoạt động vẫn rất quan trọng cho phân tích churn rate (tỷ lệ rời bỏ),
     phân khúc khách hàng, và dự đoán doanh thu.
   - Nếu xóa cứng, doanh nghiệp mất dữ liệu quý giá phục vụ BI & Data Analytics.

Vì vậy, trong nhiều hệ thống, soft delete được ưu tiên vì tính an toàn, ổn định, và giá trị phân tích.
*/