-- Student Management System
-- RDBMS mini-project using MySQL 8+
-- Created as a learning project: customize and understand before submission.

CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS students;

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(20),
    date_of_birth DATE,
    department_id INT NOT NULL,
    admission_date DATE NOT NULL,
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(100) NOT NULL,
    credits TINYINT NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT chk_course_credits CHECK (credits BETWEEN 1 AND 10),
    CONSTRAINT fk_course_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester TINYINT NOT NULL,
    marks DECIMAL(5,2),
    enrollment_date DATE NOT NULL,
    CONSTRAINT uq_student_course_semester UNIQUE (student_id, course_id, semester),
    CONSTRAINT chk_semester CHECK (semester BETWEEN 1 AND 8),
    CONSTRAINT chk_marks CHECK (marks IS NULL OR marks BETWEEN 0 AND 100),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE CASCADE
);

INSERT INTO departments (department_name) VALUES
('Computer Science'), ('Electronics'), ('Mechanical');

INSERT INTO students
(full_name, email, phone, date_of_birth, department_id, admission_date) VALUES
('Aarav Sharma', 'aarav@example.com', '9876500001', '2005-04-12', 1, '2024-08-01'),
('Diya Verma', 'diya@example.com', '9876500002', '2005-09-23', 1, '2024-08-01'),
('Kabir Singh', 'kabir@example.com', '9876500003', '2004-12-05', 2, '2024-08-02'),
('Meera Joshi', 'meera@example.com', '9876500004', '2005-02-18', 3, '2024-08-02');

INSERT INTO courses (course_code, course_name, credits, department_id) VALUES
('CSE101', 'Database Management Systems', 4, 1),
('CSE102', 'Programming Fundamentals', 3, 1),
('ECE101', 'Digital Electronics', 4, 2),
('ME101', 'Engineering Mechanics', 3, 3);

INSERT INTO enrollments
(student_id, course_id, semester, marks, enrollment_date) VALUES
(1, 1, 3, 86.50, '2025-01-10'),
(1, 2, 3, 91.00, '2025-01-10'),
(2, 1, 3, 78.00, '2025-01-10'),
(2, 2, 3, 88.00, '2025-01-10'),
(3, 3, 3, 82.00, '2025-01-11'),
(4, 4, 3, 74.50, '2025-01-11');

-- 1. Display all students with their department.
SELECT s.student_id, s.full_name, s.email, d.department_name
FROM students AS s
JOIN departments AS d ON s.department_id = d.department_id;

-- 2. Display each student's enrolled courses and marks.
SELECT s.full_name, c.course_name, e.semester, e.marks
FROM enrollments AS e
JOIN students AS s ON e.student_id = s.student_id
JOIN courses AS c ON e.course_id = c.course_id
ORDER BY s.full_name, c.course_name;

-- 3. Find students scoring 80 or above.
SELECT s.full_name, c.course_name, e.marks
FROM enrollments AS e
JOIN students AS s ON e.student_id = s.student_id
JOIN courses AS c ON e.course_id = c.course_id
WHERE e.marks >= 80
ORDER BY e.marks DESC;

-- 4. Count students in each department (includes departments with zero students).
SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM departments AS d
LEFT JOIN students AS s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

-- 5. Average marks for each course.
SELECT c.course_name, ROUND(AVG(e.marks), 2) AS average_marks
FROM courses AS c
LEFT JOIN enrollments AS e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- 6. Update a student's phone number (example).
UPDATE students
SET phone = '9999900001'
WHERE student_id = 1;

-- 7. Delete an enrollment (example; run only if you want to remove it).
-- DELETE FROM enrollments WHERE enrollment_id = 6;
