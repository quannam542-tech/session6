create schema luyentap8;
set search_path to luyentap8;
CREATE TABLE Customer (
                          id SERIAL PRIMARY KEY,
                          name VARCHAR(100)
);
CREATE TABLE Orders (
                        id SERIAL PRIMARY KEY,
                        customer_id INT,
                        order_date DATE,
                        total_amount NUMERIC(10,2)
);
INSERT INTO Customer (name)
VALUES
    ('Nguyễn Văn A'),
    ('Trần Thị B'),
    ('Lê Văn C'),
    ('Phạm Thị D'),
    ('Hoàng Văn E');
INSERT INTO Orders (customer_id, order_date, total_amount)
VALUES
    (1, '2025-12-01', 150000.00),
    (2, '2025-12-02', 320000.00),
    (3, '2025-12-03', 510000.00),
    (4, '2025-12-04', 750000.00),
    (5, '2025-12-05', 980000.00);
INSERT INTO Orders (customer_id, order_date, total_amount)
VALUES
    (5, '2025-12-05', 1.00);
--1
select c.name,sum(o.total_amount)

from Customer c
join Orders O on c.id = O.customer_id
group by c.name
order by sum(o.total_amount) desc;

--2
select c.name,sum(o.total_amount)
from Customer c join Orders O on c.id = O.customer_id
group by c.name
having sum(o.total_amount) =(select sum(o.total_amount)

                             from Orders o
                             group by o.customer_id
                             order by sum(o.total_amount) desc
                             limit 1);
--cách 2
select c.name,sum(o.total_amount)
from Customer c
join Orders O on c.id = O.customer_id
group by c.name,o.customer_id
having sum(o.total_amount)=(select max(tong)
                            from (select sum(o.total_amount) as tong from Orders o group by o.customer_id));

--3
select c.name
from Customer c left join Orders O on c.id = O.customer_id
where c.name is null;
--4
select c.name
from Customer c join Orders O on c.id = O.customer_id
group by c.name
having sum(o.total_amount) >(
    SELECT AVG(total_spent)
    FROM (
             SELECT SUM(total_amount) AS total_spent
             FROM Orders
             GROUP BY customer_id
         )
);





