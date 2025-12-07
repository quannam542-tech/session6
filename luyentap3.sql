create schema luyentap3;
set search_path to luyentap3;
CREATE TABLE Customer (
                          id INT PRIMARY KEY,
                          name VARCHAR(100),
                          email VARCHAR(100),
                          phone VARCHAR(20),
                          points INT
);
INSERT INTO Customer (id, name, email, phone, points) VALUES
                                                          (1, 'Nguyễn Văn An', 'an.nguyen@example.com', '0901234567', 120),
                                                          (2, 'Trần Thị Bình', 'binh.tran@example.com', '0912345678', 80),
                                                          (3, 'Lê Hoàng Anh', 'hoanganh.le@example.com', '0923456789', 150),
                                                          (4, 'Phạm Văn Cường', 'cuong.pham@example.com', '0934567890', 60),
                                                          (5, 'Đặng Thị Lan', 'lan.dang@example.com', '0945678901', 200),
                                                          (6, 'Vũ Minh An', 'minhan.vu@example.com', '0956789012', 95);
INSERT INTO Customer (id, name, email, phone, points) VALUES
                                                          (7, 'Nguyễn Thị Hoa', 'hoa.nguyen@example.com', '0967890123', 85),
                                                          (8, 'Phạm Văn Nam', 'nam.pham@example.com', '0978901234', 120),
                                                          (9, 'Trần Thị Hạnh', 'hanh.tran@example.com', '0989012345', 95),
                                                          (10, 'Lê Văn Long', NULL, '0990123456', 70), -- khách hàng không có email
                                                          (11, 'Hoàng Minh Tuấn', 'tuan.hoang@example.com', '0909876543', 150),
                                                          (12, 'Đặng Thị Mai', 'mai.dang@example.com', '0918765432', 200),
                                                          (13, 'Vũ Văn Quang', 'quang.vu@example.com', '0927654321', 110);
--2
SELECT DISTINCT name
FROM Customer;
--3
SELECT *
FROM Customer
WHERE email IS NULL;
--4
SELECT *
FROM Customer
ORDER BY points DESC
LIMIT 3 OFFSET 1;
--5
SELECT *
FROM Customer
ORDER BY name DESC;
