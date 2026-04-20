create database user_management;
use user_management;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    email VARCHAR(100),
    total_orders INT DEFAULT 0 CHECK (total_orders >= 0)
);

INSERT INTO Users (full_name, email, total_orders) 
VALUES
	('Nguyen Van A', 'a@gmail.com', 500),
	('Tran Thi B', 'b@gmail.com', 100),
	('Le Van C', 'c@gmail.com', 30),
	('Pham Thi D', 'd@gmail.com', 501),
	('Hoang Van E', 'e@gmail.com', 150),
	('Do Thi F', 'f@gmail.com', NULL);
    
SELECT full_name as 'Ten khac hang', 
	CASE
		WHEN total_orders IS NULL THEN 'Khách mới'
		WHEN total_orders > 500 THEN 'Kim Cuong'
		WHEN total_orders BETWEEN 100 and 500 THEN 'Vang'
		ELSE 'Bac'
	END AS 'Xep Hang'
FROM Users;

-- Công cụ SQL sử dụng để rẽ nhánh Logic và tự tạo cột áo là CASE 
	-- Nếu điều kiện trong WHEN đúng trả về giá trị tương ứng
	-- Nếu điều kiện sai sẽ chạy điều kiện trong ELSE
    
-- Xử lí ngoại lệ: nếu 'total_orders' nhận NULL thì khi xét sẽ đặt NULL ở đầu CASE để có thể giải quyết luôn vấn đề vì trong SQL CASE sẽ chạy theo thứ tự nên nếu NULL thì sẽ dừng luôn và ko chạy các điều kiện bên dưới