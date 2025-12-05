create schema session05_05;
CREATE TABLE students (
                          student_id SERIAL PRIMARY KEY,
                          full_name VARCHAR(100),
                          major VARCHAR(50)
);

-- Bảng môn học
CREATE TABLE courses (
                         course_id SERIAL PRIMARY KEY,
                         course_name VARCHAR(100),
                         credit INT
);

-- Bảng ghi danh (điểm)
CREATE TABLE enrollments (
                             student_id INT REFERENCES students(student_id),
                             course_id INT REFERENCES courses(course_id),
                             score NUMERIC(5,2)
);
INSERT INTO students (full_name, major) VALUES
                                            ('Nguyễn Văn A', 'Công nghệ thông tin'),
                                            ('Trần Thị B', 'Kinh tế'),
                                            ('Lê Văn C', 'Công nghệ thông tin'),
                                            ('Phạm Thị D', 'Khoa học dữ liệu'),
                                            ('Hoàng Văn E', 'Kinh tế');

-- Thêm môn học
INSERT INTO courses (course_name, credit) VALUES
                                              ('Toán cao cấp', 3),
                                              ('Lập trình Python', 4),
                                              ('Kinh tế vi mô', 3),
                                              ('Phân tích dữ liệu', 4),
                                              ('Quản trị kinh doanh', 3);

-- Thêm điểm ghi danh
INSERT INTO enrollments (student_id, course_id, score) VALUES
                                                           (1, 1, 8.5),
                                                           (1, 2, 9.0),
                                                           (2, 3, 7.0),
                                                           (2, 5, 9.2),
                                                           (3, 1, 6.5),
                                                           (3, 2, 7.5),
                                                           (4, 2, 8.0),
                                                           (4, 4, 9.5),
                                                           (5, 3, 9.0);

--ALIAS:
SELECT s.full_name AS "Tên sinh viên",
       c.course_name AS "Môn học",
       e.score AS "Điểm"
FROM students s
         JOIN enrollments e ON s.student_id = e.student_id
         JOIN courses c ON e.course_id = c.course_id;
-- Aggregate Functions
SELECT s.full_name AS "Tên sinh viên",
       AVG(e.score) AS "Điểm trung bình",
       MAX(e.score) AS "Điểm cao nhất",
       MIN(e.score) AS "Điểm thấp nhất"
FROM students s
         JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name;
--GROUP BY / HAVING:
SELECT s.major AS "Ngành học",
       AVG(e.score) AS "Điểm trung bình"
FROM students s
         JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.major
HAVING AVG(e.score) > 7.5;

--Join
SELECT s.full_name AS "Tên sinh viên",
       c.course_name AS "Môn học",
       c.credit AS "Số tín chỉ",
       e.score AS "Điểm"
FROM students s
         JOIN enrollments e ON s.student_id = e.student_id
         JOIN courses c ON e.course_id = c.course_id;

--Subquery:
SELECT s.full_name AS "Tên sinh viên",
       AVG(e.score) AS "Điểm trung bình"
FROM students s
         JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.score) > (
    SELECT AVG(score) FROM enrollments
);

--UNION – Sinh viên có điểm ≥ 9 hoặc đã học ít nhất một môn
-- Sinh viên có điểm >= 9
SELECT DISTINCT s.student_id, s.full_name
FROM students s
         JOIN enrollments e ON s.student_id = e.student_id
WHERE e.score >= 9

UNION

-- Sinh viên đã học ít nhất một môn
SELECT DISTINCT s.student_id, s.full_name
FROM students s
         JOIN enrollments e ON s.student_id = e.student_id;

--INTERSECT – Sinh viên thỏa cả hai điều kiện
-- Sinh viên có điểm >= 9
SELECT DISTINCT s.student_id, s.full_name
FROM students s
         JOIN enrollments e ON s.student_id = e.student_id
WHERE e.score >= 9

INTERSECT

-- Sinh viên đã học ít nhất một môn
SELECT DISTINCT s.student_id, s.full_name
FROM students s
         JOIN enrollments e ON s.student_id = e.student_id;
