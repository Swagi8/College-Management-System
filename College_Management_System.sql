CREATE DATABASE college_management_system;
USE college_management_system;

-- 1. TABLE CREATION

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    hod_name VARCHAR(100)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    duration_years INT NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT chk_course_duration CHECK (duration_years > 0),
    CONSTRAINT fk_course_department
	FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    course_id INT NOT NULL,
    admission_date DATE NOT NULL,
    CONSTRAINT fk_student_course
	FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    department_id INT NOT NULL,
    hire_date DATE,
    salary DECIMAL(10,2),
    CONSTRAINT chk_faculty_salary CHECK (salary IS NULL OR salary >= 0),
    CONSTRAINT fk_faculty_department
	FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE subjects (
    subject_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_name VARCHAR(100) NOT NULL,
    subject_code VARCHAR(20) NOT NULL UNIQUE,
    semester INT NOT NULL,
    course_id INT NOT NULL,
    CONSTRAINT chk_subject_semester CHECK (semester BETWEEN 1 AND 8),
    CONSTRAINT fk_subject_course
	FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Late') NOT NULL,
     CONSTRAINT uq_student_attendance UNIQUE (student_id, attendance_date),
    CONSTRAINT fk_attendance_student
	FOREIGN KEY (student_id) REFERENCES students(student_id)
);

CREATE TABLE fees (
    fee_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL UNIQUE,
    total_fees DECIMAL(10,2) NOT NULL,
    paid_amount DECIMAL(10,2) NOT NULL DEFAULT 0,
    payment_date DATE,
    payment_status ENUM('Paid', 'Partial', 'Pending') NOT NULL,
    CONSTRAINT chk_total_fees CHECK (total_fees >= 0),
    CONSTRAINT chk_paid_amount CHECK (paid_amount >= 0 AND paid_amount <= total_fees),
    CONSTRAINT fk_fees_student
	FOREIGN KEY (student_id) REFERENCES students(student_id)
);

CREATE TABLE examinations (
    exam_id INT PRIMARY KEY AUTO_INCREMENT,
    exam_name VARCHAR(100) NOT NULL,
    subject_id INT NOT NULL,
    exam_date DATE,
    total_marks INT NOT NULL,
    CONSTRAINT chk_exam_total_marks CHECK (total_marks > 0),
    CONSTRAINT fk_exam_subject
        FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

CREATE TABLE results (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    exam_id INT NOT NULL,
    marks_obtained DECIMAL(6,2) NOT NULL,
    result_status ENUM('Pass', 'Fail') NOT NULL,
    CONSTRAINT uq_student_exam_result UNIQUE (student_id, exam_id),
    CONSTRAINT chk_marks_nonnegative CHECK (marks_obtained >= 0),
    CONSTRAINT fk_result_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_result_exam
        FOREIGN KEY (exam_id) REFERENCES examinations(exam_id)
);

-- 2. INSERT DATA

INSERT INTO departments (department_name, department_code, hod_name) VALUES
('Information Technology', 'IT', 'Prof. Balaji Chaugule'),
('Computer Engineering', 'COMP', 'Prof. Nishant Patil'),
('Mechanical Engineering', 'MECH', 'Prof. Shivaji Jadhav'),
('Civil Engineering', 'CIVIL', 'Prof. Swati Deshmukh'),
('Electronics and Telecommunication', 'ENTC', 'Prof. Vijay Kulkarni');

INSERT INTO courses (course_name, course_code, duration_years, department_id) VALUES
('BE Information Technology', 'BE-IT', 4, 1),
('BE Computer Engineering', 'BE-COMP', 4, 2),
('BE Mechanical Engineering', 'BE-MECH', 4, 3),
('BE Civil Engineering', 'BE-CIVIL', 4, 4),
('BE Electronics and Telecommunication', 'BE-ENTC', 4, 5);

INSERT INTO students
(first_name, last_name, gender, date_of_birth, email, phone, course_id, admission_date)
VALUES
('Rahul', 'Patil', 'Male', '2004-05-15', 'rahulpatil@gmail.com', '8798090045', 1, '2025-06-10'),
('Priya', 'Shinde', 'Female', '2005-02-20', 'priyashinde@gmail.com', '5647890376', 2, '2025-06-10'),
('Amit', 'Jadhav', 'Male', '2004-11-10', 'amitjadhav@gmail.com', '7666687909', 1, '2025-06-12'),
('Sneha', 'Kulkarni', 'Female', '2005-07-25', 'snehakulkarni@gmail.com', '8989090965', 3, '2025-06-12'),
('Neha', 'Deshmukh', 'Female', '2004-09-18', 'nehadeshmukh@gmail.com', '7654324567', 2, '2025-06-15');

INSERT INTO faculty (first_name, last_name, email, phone, department_id, hire_date, salary) VALUES
('Rajesh', 'Joshi', 'rajeshjoshi@gmail.com', '7897898888', 1, '2020-06-15', 55000.00),
('Sunita', 'Patil', 'sunitapatil@gmail.com', '8799095432', 2, '2019-07-10', 60000.00),
('Amit', 'Sharma', 'amitsharma@gmail.com', '9955664453', 3, '2021-08-20', 50000.00),
('Pooja', 'Deshmukh', 'poojadeshmukh@gmail.com', '9876789098', 1, '2022-01-10', 45000.00);

INSERT INTO subjects (subject_name, subject_code, semester, course_id) VALUES
('Database Management System', 'DBMS-IT', 3, 1),
('Java Programming', 'JAVA-IT', 4, 1),
('Operating System', 'OS-IT', 4, 1),
('Computer Networks', 'CN-IT', 5, 1),
('Data Structures', 'DS-COMP', 3, 2),
('Engineering Mathematics', 'MATH-MECH', 1, 3);

INSERT INTO attendance (student_id, attendance_date, status) VALUES
(1, '2026-12-01', 'Present'),
(2, '2026-12-01', 'Absent'),
(3, '2026-12-01', 'Present'),
(4, '2026-12-01', 'Late'),
(5, '2026-12-01', 'Present'),
(1, '2026-12-02', 'Absent'),
(2, '2026-12-02', 'Present');

INSERT INTO fees (student_id, total_fees, paid_amount, payment_date, payment_status) VALUES
(1, 50000.00, 50000.00, '2026-12-01', 'Paid'),
(2, 50000.00, 25000.00, '2026-12-02', 'Partial'),
(3, 55000.00, 0.00, '2026-12-05', 'Pending'),
(4, 50000.00, 30000.00, '2026-12-03', 'Partial'),
(5, 55000.00, 55000.00, '2026-12-04', 'Paid');

INSERT INTO examinations (exam_name, subject_id, exam_date, total_marks) VALUES
('Mid Term Exam', 1, '2026-12-10', 30),
('End Semester Exam', 1, '2026-12-20', 100),
('Mid Term Exam', 5, '2026-12-12', 30),
('End Semester Exam', 5, '2026-12-22', 100),
('Mid Term Exam', 6, '2026-12-15', 30);

INSERT INTO results (student_id, exam_id, marks_obtained, result_status) VALUES
(1, 1, 25, 'Pass'),
(3, 1, 12, 'Fail'),
(1, 2, 85, 'Pass'),
(3, 2, 42, 'Fail'),
(2, 3, 22, 'Pass'),
(2, 4, 75, 'Pass'),
(4, 5, 24, 'Pass');

-- 3. BASIC SQL: SELECT, WHERE, ORDER BY, UPDATE

-- Display all tables in the selected database.
SHOW TABLES;

-- View table structures.
DESCRIBE departments;
DESCRIBE students;

-- Display records.
SELECT * FROM departments;
SELECT * FROM students;
SELECT * FROM faculty;
SELECT * FROM courses;
SELECT * FROM subjects;

-- WHERE condition.
SELECT * FROM students WHERE course_id = 1;

-- ORDER BY.
SELECT * FROM students ORDER BY last_name ASC;

-- UPDATE Query: Update the HOD name for the IT department.
UPDATE departments SET hod_name = 'Prof. Smita Patil' WHERE department_code = 'IT';

-- 4. JOINS AND REPORTS

-- Faculty with department names.
SELECT
    f.faculty_id,
    CONCAT(f.first_name, ' ', f.last_name) AS faculty_name,
    d.department_name
FROM faculty AS f
INNER JOIN departments AS d
    ON f.department_id = d.department_id;

-- Student, course and department details.
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    d.department_name
FROM students AS s
INNER JOIN courses AS c ON s.course_id = c.course_id
INNER JOIN departments AS d ON c.department_id = d.department_id;

-- LEFT JOIN: include departments even if they have no faculty.
SELECT
    d.department_name,
    COUNT(f.faculty_id) AS total_faculty
FROM departments AS d
LEFT JOIN faculty AS f ON d.department_id = f.department_id
GROUP BY d.department_id, d.department_name;

-- RIGHT JOIN example.
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name
FROM courses AS c
RIGHT JOIN students AS s ON c.course_id = s.course_id;

-- Attendance report.
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    a.attendance_date,
    a.status
FROM attendance AS a
INNER JOIN students AS s ON a.student_id = s.student_id
ORDER BY a.attendance_date, s.student_id;

-- Fees report with remaining balance.
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    f.total_fees,
    f.paid_amount,
    (f.total_fees - f.paid_amount) AS remaining_fees,
    f.payment_status
FROM fees AS f
INNER JOIN students AS s ON f.student_id = s.student_id;

-- Academic result report
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    sub.subject_name,
    e.exam_name,
    e.total_marks,
    r.marks_obtained,
    r.result_status
FROM results AS r
INNER JOIN students AS s ON r.student_id = s.student_id
INNER JOIN examinations AS e ON r.exam_id = e.exam_id
INNER JOIN subjects AS sub ON e.subject_id = sub.subject_id
ORDER BY s.student_id, sub.subject_name;

-- Faculty salary report.
SELECT
    d.department_name,
    COUNT(f.faculty_id) AS faculty_count,
    AVG(f.salary) AS average_salary,
    MAX(f.salary) AS highest_salary,
    MIN(f.salary) AS lowest_salary
FROM departments AS d
INNER JOIN faculty AS f ON d.department_id = f.department_id
GROUP BY d.department_id, d.department_name;

-- 5. AGGREGATE FUNCTIONS, GROUP BY, HAVING, SUBQUERY

SELECT COUNT(*) AS total_students FROM students;
SELECT AVG(marks_obtained) AS average_marks FROM results;
SELECT MAX(marks_obtained) AS highest_marks FROM results;
SELECT MIN(marks_obtained) AS lowest_marks FROM results;
SELECT SUM(paid_amount) AS total_fees_collected FROM fees;

-- Count students department-wise.
SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM departments AS d
LEFT JOIN courses AS c ON d.department_id = c.department_id
LEFT JOIN students AS s ON c.course_id = s.course_id
GROUP BY d.department_id, d.department_name;

-- HAVING filters grouped results.
SELECT course_id, COUNT(*) AS total_students
FROM students
GROUP BY course_id
HAVING COUNT(*) > 1;

-- Subquery: results above the overall average.
SELECT student_id, marks_obtained
FROM results
WHERE marks_obtained > (SELECT AVG(marks_obtained) FROM results);

-- 6. VIEW

CREATE VIEW student_details AS
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    s.email,
    c.course_name,
    d.department_name
FROM students AS s
INNER JOIN courses AS c ON s.course_id = c.course_id
INNER JOIN departments AS d ON c.department_id = d.department_id;

SELECT * FROM student_details;

-- 7. INDEX

-- Create an index on last_name to demonstrate a non-unique index.
CREATE INDEX idx_student_last_name ON students(last_name);
SELECT * FROM students WHERE last_name = 'Patil';
SHOW INDEX FROM students;
