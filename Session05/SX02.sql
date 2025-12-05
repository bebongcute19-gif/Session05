create schema session05_06;
-- Bảng phòng ban
CREATE TABLE departments (
                             dept_id SERIAL PRIMARY KEY,
                             dept_name VARCHAR(100)
);

-- Bảng nhân viên
CREATE TABLE employees (
                           emp_id SERIAL PRIMARY KEY,
                           emp_name VARCHAR(100),
                           dept_id INT REFERENCES departments(dept_id),
                           salary NUMERIC(10,2),
                           hire_date DATE
);

-- Bảng dự án
CREATE TABLE projects (
                          project_id SERIAL PRIMARY KEY,
                          project_name VARCHAR(100),
                          dept_id INT REFERENCES departments(dept_id)
);
-- Thêm phòng ban
INSERT INTO departments (dept_name) VALUES
                                        ('Kế toán'),
                                        ('Kỹ thuật'),
                                        ('Nhân sự'),
                                        ('Marketing');

-- Thêm nhân viên
INSERT INTO employees (emp_name, dept_id, salary, hire_date) VALUES
                                                                 ('Nguyễn Văn A', 1, 12000000, '2022-01-15'),
                                                                 ('Trần Thị B', 2, 18000000, '2021-03-10'),
                                                                 ('Lê Văn C', 2, 22000000, '2020-07-25'),
                                                                 ('Phạm Thị D', 3, 14000000, '2023-05-01'),
                                                                 ('Hoàng Văn E', 4, 16000000, '2022-11-20');

-- Thêm dự án
INSERT INTO projects (project_name, dept_id) VALUES
                                                 ('Hệ thống kế toán mới', 1),
                                                 ('Phát triển phần mềm', 2),
                                                 ('Tuyển dụng 2025', 3),
                                                 ('Chiến dịch quảng cáo Tết', 4);

--ALIAS – Hiển thị tên nhân viên, phòng ban, lương
SELECT e.emp_name AS "Tên nhân viên",
       d.dept_name AS "Phòng ban",
       e.salary AS "Lương"
FROM employees e
         JOIN departments d ON e.dept_id = d.dept_id;

--Aggregate Functions – Tổng quỹ lương, trung bình, cao nhất, thấp nhất, số nhân viên
SELECT
    SUM(salary) AS "Tổng quỹ lương",
    AVG(salary) AS "Lương trung bình",
    MAX(salary) AS "Lương cao nhất",
    MIN(salary) AS "Lương thấp nhất",
    COUNT(*) AS "Số nhân viên"
FROM employees;

--GROUP BY / HAVING – Lương trung bình từng phòng ban > 15 triệu
SELECT d.dept_name AS "Phòng ban",
       AVG(e.salary) AS "Lương trung bình"
FROM employees e
         JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
HAVING AVG(e.salary) > 15000000;

--JOIN – Dự án + phòng ban + nhân viên thuộc phòng ban đó
SELECT p.project_name AS "Dự án",
       d.dept_name AS "Phòng ban phụ trách",
       e.emp_name AS "Nhân viên"
FROM projects p
         JOIN departments d ON p.dept_id = d.dept_id
         JOIN employees e ON d.dept_id = e.dept_id;

--Subquery – Nhân viên có lương cao nhất trong mỗi phòng ban
SELECT e.emp_name AS "Tên nhân viên",
       d.dept_name AS "Phòng ban",
       e.salary AS "Lương"
FROM employees e
         JOIN departments d ON e.dept_id = d.dept_id
WHERE e.salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE dept_id = e.dept_id
);

--UNION – Phòng ban có nhân viên hoặc có dự án
-- Phòng ban có nhân viên
SELECT DISTINCT d.dept_name
FROM departments d
         JOIN employees e ON d.dept_id = e.dept_id

UNION

-- Phòng ban có dự án
SELECT DISTINCT d.dept_name
FROM departments d
         JOIN projects p ON d.dept_id = p.dept_id;

--INTERSECT – Phòng ban vừa có nhân viên vừa có dự án
-- Phòng ban có nhân viên
SELECT DISTINCT d.dept_name
FROM departments d
         JOIN employees e ON d.dept_id = e.dept_id

INTERSECT

-- Phòng ban có dự án
SELECT DISTINCT d.dept_name
FROM departments d
         JOIN projects p ON d.dept_id = p.dept_id;

