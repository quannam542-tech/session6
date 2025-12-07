create schema luyentap5;
set search_path to luyentap5;
CREATE TABLE Course (
                        id SERIAL PRIMARY KEY,
                        title VARCHAR(100),
                        instructor VARCHAR(50),
                        price NUMERIC(10,2),
                        duration INT
);
INSERT INTO Course (title, instructor, price, duration)
VALUES
    ('Lập trình Python cơ bản', 'Nguyễn Văn A', 1200000.00, 40),
    ('Phân tích dữ liệu với Excel', 'Trần Thị B', 850000.00, 30),
    ('Thiết kế Web với HTML/CSS', 'Lê Văn C', 950000.00, 35),
    ('Machine Learning nâng cao', 'Phạm Thị D', 2200000.00, 50),
    ('Kỹ năng mềm trong công việc', 'Hoàng Văn E', 500000.00, 20);
INSERT INTO Course (title, instructor, price, duration)
VALUES
    ('SQL cơ bản cho người mới bắt đầu', 'Nguyễn Văn F', 750000.00, 25),
    ('Phân tích dữ liệu với SQL nâng cao', 'Trần Thị G', 1800000.00, 40),
    ('Demo khóa học thử nghiệm', 'Lê Văn H', 0.00, 5),
    ('Lập trình Java từ A đến Z', 'Phạm Thị I', 1600000.00, 45),
    ('Thiết kế UI/UX chuyên sâu', 'Hoàng Văn J', 2000000.00, 30),
    ('Kỹ thuật lập trình C++', 'Nguyễn Thị K', 1300000.00, 35);
--2
UPDATE Course
SET price = price * 1.15
WHERE duration > 30;
--3
DELETE FROM Course
WHERE title LIKE '%Demo%';
--4
SELECT * FROM Course
WHERE title iLIKE '%sql%';
--5
SELECT * FROM Course
WHERE price BETWEEN 500000 AND 2000000
ORDER BY price DESC
LIMIT 3;
