create schema luyentap2;
set search_path to luyentap2;
CREATE TABLE Employee (
                          id INT PRIMARY KEY,
                          full_name VARCHAR(100),
                          department VARCHAR(50),
                          salary NUMERIC(10,2),
                          hire_date DATE
);
INSERT INTO Employee (id, full_name, department, salary, hire_date) VALUES
                                                                          (1, 'Nguyễn Văn A', 'Kế toán', 12000000, '2020-03-15'),
                                                                          (2, 'Trần Thị B', 'Nhân sự', 10000000, '2019-07-01'),
                                                                          (3, 'Lê Văn C', 'Công nghệ', 15000000, '2021-11-20'),
                                                                          (4, 'Phạm Thị D', 'Công nghệ', 14000000, '2022-05-10'),
                                                                          (5, 'Hoàng Văn E', 'Marketing', 9500000, '2023-01-05');
INSERT INTO Employee (id, full_name, department, salary, hire_date) VALUES
                                                                        (6, 'Vũ Thị An', 'IT', 11000000, '2023-02-10'),
                                                                        (7, 'Nguyễn Hoàng Anh', 'IT', 12500000, '2023-06-15'),
                                                                        (8, 'Phạm Văn Bình', 'Kế toán', 9500000, '2022-12-01'),
                                                                        (9, 'Trần An Khang', 'Marketing', 8800000, '2023-08-20'),
                                                                        (10, 'Lê Thị Lan', 'Nhân sự', 10200000, '2023-03-05'),
                                                                        (11, 'Đặng Văn An', 'IT', 9800000, '2023-11-30');
UPDATE Employee
SET salary = salary * 1.10
WHERE department = 'IT';
--3
DELETE FROM Employee
WHERE salary < 6000000
--4
DELETE FROM Employee
WHERE salary < 6000000;
--5
SELECT *
FROM Employee
WHERE full_name iLIKE '%an%';

--6
SELECT *
FROM Employee
WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';
