create schema luyentap6;
set search_path to luyentap6;
CREATE TABLE Orders (
                        id SERIAL PRIMARY KEY,
                        customer_id INT,
                        order_date DATE,
                        total_amount NUMERIC(10,2)
);
INSERT INTO Orders (customer_id, order_date, total_amount)
VALUES
    (101, '2025-12-01', 150000.00),
    (102, '2025-12-02', 320000.00),
    (103, '2025-12-03', 510000.00),
    (104, '2025-12-04', 750000.00),
    (105, '2025-12-05', 980000.00);
--1
SELECT
    SUM(total_amount) AS total_revenue,
    COUNT(*) AS total_orders,
    AVG(total_amount) AS average_order_value
FROM Orders;
--2
select  EXTRACT(YEAR FROM o.order_date)
,sum(o.total_amount)
from Orders o
group by  EXTRACT(YEAR FROM order_date);
--3
select  EXTRACT(YEAR FROM o.order_date)
     ,sum(o.total_amount)
from Orders o
group by  EXTRACT(YEAR FROM order_date)
having EXTRACT(YEAR FROM order_date)>50000000;
--4
SELECT * FROM Orders
ORDER BY total_amount DESC
LIMIT 5;


