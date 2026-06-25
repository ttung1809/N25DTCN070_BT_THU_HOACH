-- =========================
-- YÊU CẦU 1 + 2: TẠO BẢNG
-- =========================
CREATE DATABASE bt_thu_hoach;
USE bt_thu_hoach;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    gender VARCHAR(10),
    age INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    tuition_fee DECIMAL(10,2)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- =========================
-- YÊU CẦU 3: THÊM DỮ LIỆU
-- =========================

INSERT INTO students VALUES
(1,'Nguyen Van A','Male',20),
(2,'Tran Thi B','Female',21),
(3,'Le Van C','Male',22),
(4,'Pham Thi D','Female',20),
(5,'Hoang Van E','Male',23),
(6,'Vo Thi F','Female',19),
(7,'Dang Van G','Male',24),
(8,'Bui Thi H','Female',22),
(9,'Do Van I','Male',21),
(10,'Nguyen Thi K','Female',20);

INSERT INTO courses VALUES
(1,'Java',3000000),
(2,'Python',3500000),
(3,'MySQL',2500000),
(4,'ReactJS',4000000),
(5,'Testing',2000000);

INSERT INTO enrollments VALUES
(1,1,1,'2025-01-10',85),
(2,1,2,'2025-01-15',90),
(3,2,1,'2025-01-12',78),
(4,2,3,'2025-01-18',88),
(5,3,2,'2025-01-20',92),
(6,3,4,'2025-01-25',80),
(7,4,5,'2025-01-22',70),
(8,5,1,'2025-01-28',95),
(9,6,2,'2025-02-01',60),
(10,7,3,'2025-02-03',75),
(11,8,4,'2025-02-05',89),
(12,9,5,'2025-02-06',55),
(13,10,1,'2025-02-08',98),
(14,10,2,'2025-02-10',85),
(15,5,4,'2025-02-12',91);

-- =========================
-- CÂU 1
-- =========================

SELECT * FROM students;

-- =========================
-- CÂU 2
-- =========================

SELECT
    full_name AS student_name,
    age AS student_age
FROM students;

-- =========================
-- CÂU 3
-- =========================

UPDATE students
SET age = 25
WHERE student_id = 1;

-- =========================
-- CÂU 4
-- =========================

DELETE FROM enrollments
WHERE enrollment_id = 15;

-- =========================
-- CÂU 5
-- =========================

SELECT COUNT(*) AS total_students
FROM students;

-- =========================
-- CÂU 6
-- =========================

SELECT
    MAX(score) AS highest_score,
    MIN(score) AS lowest_score,
    AVG(score) AS average_score
FROM enrollments;

-- =========================
-- CÂU 7
-- =========================

SELECT SUM(tuition_fee) AS total_tuition
FROM courses;

-- =========================
-- CÂU 8
-- =========================

SELECT
    c.course_name,
    COUNT(e.student_id) AS total_student
FROM courses c
LEFT JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- =========================
-- CÂU 9
-- =========================

SELECT
    c.course_name,
    AVG(e.score) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- =========================
-- CÂU 10
-- =========================

SELECT
    c.course_name,
    COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.student_id) > 2;

-- =========================
-- CÂU 11
-- =========================

SELECT s.full_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score =
(
    SELECT MAX(score)
    FROM enrollments
);

-- =========================
-- CÂU 12
-- =========================

SELECT s.full_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score =
(
    SELECT MIN(score)
    FROM enrollments
);

-- =========================
-- CÂU 13
-- =========================

SELECT s.full_name, e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score >
(
    SELECT AVG(score)
    FROM enrollments
);

-- =========================
-- CÂU 14
-- =========================

SELECT *
FROM courses
WHERE tuition_fee =
(
    SELECT MAX(tuition_fee)
    FROM courses
);

-- =========================
-- CÂU 15
-- =========================

SELECT
    s.full_name,
    c.course_name,
    e.score
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id;

-- =========================
-- CÂU 16
-- =========================

SELECT
    s.full_name,
    c.course_name,
    e.enroll_date
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id;

-- =========================
-- CÂU 17
-- =========================

SELECT
    c.course_name,
    COUNT(e.student_id) AS total_student
FROM courses c
LEFT JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- =========================
-- CÂU 18
-- =========================

SELECT
    c.course_name,
    ROUND(AVG(e.score),2) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- =========================
-- CÂU 19
-- =========================

SELECT
    c.course_name,
    COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_student DESC
LIMIT 1;

-- =========================
-- CÂU 20
-- =========================

SELECT
    s.full_name,
    COUNT(e.course_id) AS total_course
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
ORDER BY total_course DESC
LIMIT 1;

-- =========================
-- CÂU 21
-- =========================

SELECT
    s.full_name,
    c.course_name,
    e.score
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id
WHERE e.score >
(
    SELECT AVG(e2.score)
    FROM enrollments e2
    WHERE e2.course_id = e.course_id
);