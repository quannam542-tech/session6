create schema luyentap7;
set search_path to luyentap7;
CREATE TABLE Department (
                            id SERIAL PRIMARY KEY,
                            name VARCHAR(50)
);
CREATE TABLE Employee (
                          id SERIAL PRIMARY KEY,
                          full_name VARCHAR(100),
                          department_id INT,
                          salary NUMERIC(10,2)
);
INSERT INTO Department (name)
VALUES
    ('Kế toán'),
    ('Nhân sự'),
    ('Kỹ thuật'),
    ('Marketing'),
    ('Bán hàng');
INSERT INTO Employee (full_name, department_id, salary)
VALUES
    ('Nguyễn Văn A', 1, 12000000.00),
    ('Trần Thị B', 2, 10000000.00),
    ('Lê Văn C', 3, 15000000.00),
    ('Phạm Thị D', 4, 11000000.00),
    ('Hoàng Văn E', 5, 9000000.00),
    ('Nguyễn Thị F', 3, 16000000.00);
--1
select e.full_name,d.name
from Employee e
join Department D on e.department_id = D.id;
--2
SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM Employee e
         INNER JOIN Department d ON e.department_id = d.id
GROUP BY d.name;
--3
SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM Employee e
         INNER JOIN Department d ON e.department_id = d.id
GROUP BY d.name
HAVING AVG(e.salary) > 10000000;
--4
SELECT
    d.name AS department_name
FROM Department d
         LEFT JOIN Employee e ON d.id = e.department_id
WHERE e.full_name IS NULL;