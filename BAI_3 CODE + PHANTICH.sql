CREATE DATABASE order_manag;
USE order_manag;


CREATE TABLE IF NOT exists CUSTOMER(
	CustomerId INT auto_increment PRIMARY KEY,
    FullName VARCHAR(30) NOT NULL ,
    email VARCHAR(50) UNIQUE NOT NULL,
    telephoen VARCHAR(15) UNIQUE NOT NULL,
    AccountMake DATE 
);

CREATE TABLE IF NOT EXISTS ORDERS(
   OrderID INT AUTO_INCREMENT PRIMARY KEY,
   DateOrder DATETIME DEFAULT (current_timestamp),
   Total DECIMAL(19,4) NOT NULL DEFAULT 0.0000,
   CustomerId INT NOT NULL,
   FOREIGN KEY (CustomerId) REFERENCES CUSTOMER(CustomerId)
);


-- bên customer ta có mã tự tăng bằng auto increment và là primary key 
-- có full name không được để trống , email không để trống và là duy nhất , điện thoại 
-- cũng vậy 


-- bên order ta có mã đơn hàng duy nhất orderID auto inrcrement 
-- Date order nếu không điền sẽ auto fill thành ngày hôm nay 
-- customer id sẽ là khóa ngoại và k được để trống , và liên kết với khách hàng

-- để mà không bị lỗi khi chạy ta đã có mẩu IF NOT EXIST tức là nó chỉ tạo khi cái bảng
-- đó chưa có trong phần schemas



