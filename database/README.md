# Thiết lập database Quán Nước

Ứng dụng dùng MySQL cho cả menu, khách hàng, kho và đơn hàng. Chạy các script
tương ứng từ thư mục `database`:

```text
mysql -u root -p < menu_db.sql
mysql -u root -p < customer_db.sql
mysql -u root -p < inventory_db.sql
mysql -u root -p < order_db.sql
```

Các service kết nối `localhost:3306` với user `root` và đọc `MYSQL_PASSWORD`
từ file `.env` hoặc biến môi trường. Spring JPA tự cập nhật các cột cần thiết;
`inventory_db.sql` cung cấp schema kho trước khi chạy Inventory Service. Service
tự thêm dữ liệu mẫu nguyên liệu và công thức khi kho còn trống.

Trên máy phát triển này, MySQL đang chạy và đã được tạo các database `menu_db`,
`customer_db`, `inventory_db`, `order_db`. Menu Service đọc dữ liệu đồ uống từ
`menu_db`.
