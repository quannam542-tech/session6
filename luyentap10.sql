create schema luyentap10;
set search_path to luyentap10;
CREATE TABLE OldCustomers (
                              id SERIAL PRIMARY KEY,
                              name VARCHAR(100),
                              city VARCHAR(50)
);
CREATE TABLE NewCustomers (
                              id SERIAL PRIMARY KEY,
                              name VARCHAR(100),
                              city VARCHAR(50)
);
INSERT INTO OldCustomers (name, city)
VALUES
    ('Nguyễn Văn A', 'Hà Nội'),
    ('Trần Thị B', 'Đà Nẵng'),
    ('Lê Văn C', 'Hồ Chí Minh'),
    ('Phạm Thị D', 'Cần Thơ'),
    ('Hoàng Văn E', 'Hải Phòng');
INSERT INTO NewCustomers (name, city)
VALUES
    ('Nguyễn Văn A', 'Hà Nội'),
    ('Lê Văn C', 'Hồ Chí Minh'),
    ('Nguyễn Thị F', 'Huế'),
    ('Trần Văn G', 'Nha Trang'),
    ('Phạm Thị H', 'Bình Dương');
--1
SELECT name, city FROM OldCustomers
UNION
SELECT name, city FROM NewCustomers;
--2
SELECT name, city FROM OldCustomers
INTERSECT
SELECT name, city FROM NewCustomers;
--3
select  city, COUNT(*) AS customer_count

from (
         SELECT name, city FROM OldCustomers
         UNION ALL
         SELECT name, city FROM NewCustomers
     ) AS all_customers
GROUP BY city;
--4
SELECT city, customer_count
FROM (
         SELECT city, COUNT(*) AS customer_count
         FROM (
                  SELECT name, city FROM OldCustomers
                  UNION ALL
                  SELECT name, city FROM NewCustomers
              ) AS all_customers
         GROUP BY city
     ) AS city_counts
WHERE customer_count = (
    SELECT MAX(customer_count)
    FROM (
             SELECT city, COUNT(*) AS customer_count
             FROM (
                      SELECT name, city FROM OldCustomers
                      UNION ALL
                      SELECT name, city FROM NewCustomers
                  ) AS all_customers
             GROUP BY city
         ) AS max_counts
);
