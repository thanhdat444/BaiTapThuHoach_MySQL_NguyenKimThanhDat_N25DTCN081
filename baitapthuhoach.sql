-- =========================
-- TẠO DATABASE
-- =========================

CREATE DATABASE CourseManagement;
USE CourseManagement;

-- =========================
-- TẠO BẢNG STUDENTS
-- =========================

CREATE TABLE students(
student_id INT PRIMARY KEY,
full_name VARCHAR(100),
gender VARCHAR(10),
age INT
);

-- =========================
-- TẠO BẢNG COURSES
-- =========================

CREATE TABLE courses(
course_id INT PRIMARY KEY,
course_name VARCHAR(100),
tuition_fee DECIMAL(10,2)
);

-- =========================
-- TẠO BẢNG ENROLLMENTS
-- =========================

CREATE TABLE enrollments(
enrollment_id INT PRIMARY KEY,
student_id INT,
course_id INT,
enroll_date DATE,
score DECIMAL(4,2),
FOREIGN KEY(student_id) REFERENCES students(student_id),
FOREIGN KEY(course_id) REFERENCES courses(course_id)
);

-- =========================
-- DỮ LIỆU STUDENTS (10 SV)
-- =========================

INSERT INTO students VALUES
(1,'Nguyen Van A','Male',20),
(2,'Tran Thi B','Female',19),
(3,'Le Van C','Male',21),
(4,'Pham Thi D','Female',22),
(5,'Hoang Van E','Male',20),
(6,'Vo Thi F','Female',19),
(7,'Dang Van G','Male',21),
(8,'Bui Thi H','Female',20),
(9,'Do Van I','Male',22),
(10,'Nguyen Thi K','Female',20);

-- =========================
-- DỮ LIỆU COURSES (5 KHÓA)
-- =========================

INSERT INTO courses VALUES
(1,'Java',2500000),
(2,'Python',3000000),
(3,'MySQL',2000000),
(4,'ReactJS',3500000),
(5,'Testing',1800000);

-- =========================
-- DỮ LIỆU ENROLLMENTS (15)
-- =========================

INSERT INTO enrollments VALUES
(1,1,1,'2025-01-10',8.5),
(2,1,2,'2025-01-15',9.0),
(3,2,1,'2025-01-12',7.5),
(4,3,3,'2025-01-20',8.0),
(5,4,2,'2025-01-22',9.5),
(6,5,4,'2025-02-01',6.5),
(7,6,5,'2025-02-03',7.0),
(8,7,1,'2025-02-05',8.8),
(9,8,2,'2025-02-06',9.2),
(10,9,4,'2025-02-10',6.8),
(11,10,3,'2025-02-12',8.9),
(12,2,5,'2025-02-15',7.8),
(13,3,2,'2025-02-18',8.7),
(14,4,4,'2025-02-20',9.3),
(15,5,1,'2025-02-22',7.9);

-- =========================
-- CÂU 1
-- =========================

SELECT * FROM students;

-- =========================
-- CÂU 2
-- =========================

SELECT
full_name AS Student_Name,
age AS Student_Age
FROM students;

-- =========================
-- CÂU 3
-- =========================

UPDATE students
SET age = 23
WHERE student_id = 1;

-- =========================
-- CÂU 4
-- =========================

DELETE FROM enrollments
WHERE enrollment_id = 15;

-- =========================
-- CÂU 5
-- =========================

SELECT COUNT(*) AS Total_Students
FROM students;

-- =========================
-- CÂU 6
-- =========================

SELECT
MAX(score) AS Highest_Score,
MIN(score) AS Lowest_Score,
AVG(score) AS Average_Score
FROM enrollments;

-- =========================
-- CÂU 7
-- =========================

SELECT SUM(tuition_fee) AS Total_Tuition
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
GROUP BY c.course_name;

-- =========================
-- CÂU 9
-- =========================

SELECT
c.course_name,
AVG(e.score) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- =========================
-- CÂU 10
-- =========================

SELECT
c.course_name,
COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name
HAVING COUNT(e.student_id) > 2;

-- =========================
-- CÂU 11
-- =========================

SELECT s.full_name,e.score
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

SELECT s.full_name,e.score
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

SELECT s.full_name,e.score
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
ON e.student_id=s.student_id
JOIN courses c
ON e.course_id=c.course_id;

-- =========================
-- CÂU 16
-- =========================

SELECT
s.full_name,
c.course_name,
e.enroll_date
FROM enrollments e
JOIN students s
ON e.student_id=s.student_id
JOIN courses c
ON e.course_id=c.course_id;

-- =========================
-- CÂU 17
-- =========================

SELECT
c.course_name,
COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name;

-- =========================
-- CÂU 18
-- =========================

SELECT
c.course_name,
AVG(e.score) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name;

-- =========================
-- CÂU 19
-- =========================

SELECT
c.course_name,
COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name
ORDER BY total_student DESC
LIMIT 1;

-- =========================
-- CÂU 20
-- =========================

SELECT
s.full_name,
COUNT(e.course_id) AS total_courses
FROM students s
JOIN enrollments e
ON s.student_id=e.student_id
GROUP BY s.student_id,s.full_name
ORDER BY total_courses DESC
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
ON e.student_id=s.student_id
JOIN courses c
ON e.course_id=c.course_id
WHERE e.score >
(
SELECT AVG(e2.score)
FROM enrollments e2
WHERE e2.course_id=e.course_id
);
