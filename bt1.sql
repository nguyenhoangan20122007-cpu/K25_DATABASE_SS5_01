CREATE DATABASE restaurant_management;
USE restaurant_management;

CREATE TABLE restaurants(
	id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(255) NOT NULL,
    address VARCHAR(255),
    district VARCHAR(50),
    rating DECIMAL(2, 1)
);

INSERT INTO Restaurants (restaurant_name, address, district, rating) VALUES
('Phở Hùng', '123 Nguyễn Trãi', 'Quận 1', 4.5),
('Bún Bò Huế Xưa', '45 Võ Văn Tần', 'Quận 3', 4.2),
('Cơm Tấm Cali', '88 Lê Lai', 'Quận 1', 3.8),
('Ốc Đào', '212 Nguyễn Trãi', 'Quận 1', 4.7),
('Bánh Mì Huỳnh Hoa', '26 Lê Thị Riêng', 'Quận 3', 3.5);

SELECT restaurant_name , address , rating
FROM restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') AND rating > 4.0;

-- Nguyên nhân lỗi : sự ưu tiên toán tử trong SQL : toán tử AND sẽ chạy trước OR nên khi viết như đầu bài sẽ in sai dữ liệu của quận 1 
-- Cách sửa : thêm dấu ngoặc tròn để tách OR 1 phần và AND 1 phần