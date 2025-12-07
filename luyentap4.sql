create schema luyentap4;
set search_path to luyentap4;
CREATE TABLE OrderInfo (
                           id SERIAL PRIMARY KEY,
                           customer_id INT,
                           order_date DATE,
                           total NUMERIC(10,2),
                           status VARCHAR(20)
);
INSERT INTO OrderInfo (customer_id, order_date, total, status)
VALUES
    (101, '2025-12-01', 250.75, 'Pending'),
    (102, '2025-12-02', 180.50, 'Shipped'),
    (103, '2025-12-03', 99.99, 'Delivered'),
    (104, '2025-12-04', 320.00, 'Cancelled');
INSERT INTO OrderInfo (customer_id, order_date, total, status)
VALUES
    (201, '2025-11-01', 150000.00, 'Pending'),
    (202, '2025-11-02', 320000.00, 'Completed'),
    (203, '2025-11-03', 510000.00, 'Shipped'),
    (204, '2025-11-04', 750000.00, 'Delivered'),
    (205, '2025-11-05', 980000.00, 'Cancelled');
select *
from OrderInfo where total>500000;
--3
SELECT * FROM OrderInfo
WHERE order_date BETWEEN '2024-10-01' AND '2024-10-31';
--4
select *
from OrderInfo where status <>  'Completed';
--5
SELECT * FROM OrderInfo
ORDER BY order_date DESC
LIMIT 2;
