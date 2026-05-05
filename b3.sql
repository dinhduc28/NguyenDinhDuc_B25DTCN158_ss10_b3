CREATE DATABASE edu_pro;
USE edu_pro;

CREATE TABLE teachers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(12,2) NOT NULL
);

CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT NOT NULL,
    tuition_fee DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10) NOT NULL
);

CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers(full_name, salary)
VALUES
('Nguyen Van An', 15000000),
('Tran Thi Bich', 18000000),
('Le Hoang IT', 20000000);

INSERT INTO courses(course_name, teacher_id, credits, tuition_fee)
VALUES
('Java Programming', 1, 3, 2500000),
('Database SQL', 1, 3, 2200000),
('Web Development', 2, 4, 3000000),
('Python Basic', 3, 3, 2400000),
('IT Security', 3, 4, 3500000),
('English Communication', NULL, 2, 1500000);

INSERT INTO students(full_name, date_of_birth, gender)
VALUES
('Pham Minh Duc', '2003-05-10', 'Male'),
('Nguyen Thi Lan', '2004-02-15', 'Female'),
('Tran Van Nam', '2002-11-20', 'Male'),
('Le Thu Ha', '2003-08-30', 'Female'),
('Vo Minh Quan', '2004-01-25', 'Male'),
('Dang Ngoc Anh', '2003-12-12', 'Female'),
('Bui Gia Bao', '2002-07-09', 'Male'),
('Hoang Kim Chi', '2004-03-18', 'Female'),
('Do Thanh Tung', '2003-09-21', 'Male'),
('Pham Ngoc Mai', '2002-06-14', 'Female');

INSERT INTO enrollments(student_id, course_id, enroll_date, score)
VALUES
(1, 1, '2026-04-01', 8.5),
(1, 2, '2026-04-02', 7.5),
(2, 1, '2026-04-03', 9.0),
(2, 3, '2026-04-03', 8.0),
(3, 2, '2026-04-04', 6.5),
(3, 4, '2026-04-05', 7.0),
(4, 3, '2026-04-06', 8.8),
(5, 5, '2026-04-07', 9.2),
(6, 1, '2026-04-08', 5.5),
(6, 2, '2026-04-08', 6.0),
(7, 4, '2026-04-09', 7.8),
(8, 5, '2026-04-10', 8.9),
(9, 6, '2026-04-11', NULL),
(10, 3, '2026-04-12', NULL),
(5, 2, '2026-04-13', 7.3);

UPDATE teachers
SET salary = salary * 1.10
WHERE full_name LIKE '%IT%';

-- b2
-- 1. Danh sách tất cả khóa học kèm tên giảng viên
-- khóa học chưa có giảng viên vẫn phải hiển thị

SELECT 
    c.id AS course_id,
    c.course_name,
    t.full_name AS teacher_name
FROM courses c
LEFT JOIN teachers t
ON c.teacher_id = t.id;

-- 2. Danh sách sinh viên sinh năm 2005

SELECT *
FROM students
WHERE YEAR(date_of_birth) = 2005;



