create schema luyentap9;
set search_path to luyentap9;
CREATE TABLE Product (
                         id SERIAL PRIMARY KEY,
                         name VARCHAR(100),
                         category VARCHAR(50),
                         price NUMERIC(10,2)
);
CREATE TABLE OrderDetail (
                             id SERIAL PRIMARY KEY,
                             order_id INT,
                             product_id INT,
                             quantity INT
);
INSERT INTO Product (name, category, price)
VALUES
    ('Laptop Dell XPS 13', 'Electronics', 25000000.00),
    ('Chuột Logitech M185', 'Accessories', 350000.00),
    ('Bàn phím cơ Akko 3068', 'Accessories', 1200000.00),
    ('Tai nghe Sony WH-1000XM4', 'Audio', 6000000.00),
    ('Điện thoại iPhone 15', 'Electronics', 28000000.00),
    ('Ổ cứng SSD Samsung 1TB', 'Storage', 3200000.00);
INSERT INTO OrderDetail (order_id, product_id, quantity)
VALUES
    (1, 1, 1),
    (1, 2, 2),
    (2, 3, 1),
    (2, 4, 1),
    (3, 5, 1),
    (3, 6, 2);

--1
select p.name,sum(p.price*OD.quantity)
from Product p join OrderDetail OD on p.id = OD.product_id
group by p.name,p.id;
--2
select p.category,
       AVG(p.price * od.quantity)
from Product p join OrderDetail OD on p.id = OD.product_id
group by  p.category;
--3
select p.category,
       AVG(p.price * od.quantity)
from Product p join OrderDetail OD on p.id = OD.product_id
group by  p.category
having AVG(p.price * od.quantity) >20000000;
--4
select p .category,  AVG(p.price * od.quantity)
from Product p join OrderDetail OD on p.id = OD.product_id
group by p.category
having AVG(p.price * od.quantity) >(select avg(total_sales)
from (    SELECT SUM(p.price * od.quantity) AS total_sales
    FROM Product p
    JOIN OrderDetail od ON p.id = od.product_id
    GROUP BY p.id
    ));

--select avg(p.price * od.quantity)
--from Product p join OrderDetail OD on p.id = OD.product_id;


--5
select p.category,COALESCE(SUM(od.quantity), 0)
from Product p left join OrderDetail OD on p.id = OD.product_id
group by p.category,od.quantity;




