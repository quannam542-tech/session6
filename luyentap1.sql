    create schema luyentap1;
    set search_path to luyentap1;
CREATE TABLE Product (
                         id INT PRIMARY KEY,
                         name VARCHAR(100),
                         category VARCHAR(50),
                         price NUMERIC(10,2),
                         stock INT
);
INSERT INTO Product (id, name, category, price, stock) VALUES
                                                           (1, 'Laptop Dell Inspiron', 'Electronics', 18500000, 10),
                                                           (2, 'Áo thun nam', 'Thời trang', 250000, 50),
                                                           (3, 'Bàn học gỗ thông', 'Nội thất', 1200000, 15),
                                                           (4, 'Chuột Logitech M331', 'Electronics', 450000, 30),
                                                           (5, 'Sách "Lập trình Python"', 'Giáo dục', 99000, 100);
--1
INSERT INTO Product (id, name, category, price, stock) VALUES
                                                           (6, 'Tai nghe Sony WH-CH520', 'Điện tử', 890000, 25),
                                                           (7, 'Tủ lạnh Panasonic 180L', 'Điện tử', 4900000, 5),
                                                           (8, 'Giày thể thao Adidas', 'Thời trang', 1500000, 20),
                                                           (9, 'Bàn phím cơ DareU EK1280', 'Điện tử', 650000, 40),
                                                           (10, 'Ghế xoay văn phòng', 'Nội thất', 980000, 12);
--2
SELECT * FROM Product;
--3
SELECT *
FROM Product
ORDER BY price DESC
LIMIT 3;
--4
SELECT *
FROM Product
WHERE category = 'Điện tử' AND price < 10000000;
--5
SELECT *
FROM Product
ORDER BY stock ASC;