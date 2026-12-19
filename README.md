# College Management System

## Project Overview
The **College Management System** is a database management project developed using MySQL. It is designed to store and manage important college-related information such as students, faculty, departments, courses, subjects, attendance, fees, examinations, and examination results.

The project demonstrates the practical use of SQL queries, database relationships, constraints, joins, aggregate functions, and reports.

## Technologies Used
- MySQL
- MySQL Workbench
- SQL

## Database Name
`college_management_system`

## Modules
The database contains the following modules:

1. **Departments** – Stores department names, department codes, and HOD details.
2. **Courses** – Stores course names, course codes, duration, and department information.
3. **Students** – Stores student personal and admission details.
4. **Faculty** – Stores faculty details, department information, and salary.
5. **Subjects** – Stores subject names, codes, semesters, and course details.
6. **Attendance** – Maintains student attendance records.
7. **Fees** – Stores total fees, paid amount, payment date, and payment status.
8. **Examinations** – Stores examination names, subjects, dates, and total marks.
9. **Results** – Stores students' examination marks and result status.

## SQL Concepts Implemented

### 1. Database and Table Creation
- CREATE DATABASE
- USE
- CREATE TABLE

### 2. Constraints
- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- UNIQUE
- AUTO_INCREMENT
- DEFAULT
- CHECK
- ENUM

### 3. Data Manipulation
- INSERT
- UPDATE

### 4. Data Retrieval
- SELECT
- WHERE
- ORDER BY
- DESCRIBE
- SHOW TABLES

### 5. Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN

### 6. Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MAX()
- MIN()

### 7. Advanced Queries
- GROUP BY
- HAVING
- Subqueries
- Views
- Indexes

## Reports
The project includes SQL queries to generate:

- Student and course details
- Faculty and department details
- Department-wise faculty count
- Student attendance report
- Student fees report with remaining balance
- Academic examination results
- Faculty salary report
- Department-wise student count

## Database Relationships
- One department can have multiple courses.
- One department can have multiple faculty members.
- One course can have multiple students.
- One course can have multiple subjects.
- One student can have multiple attendance records.
- One student has one fee summary record.
- One subject can have multiple examinations.
- Students and examinations are connected through the Results table.

## How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench and connect to your MySQL server.
3. Open the `College_Management_System.sql` file.
4. Execute the SQL script in a fresh database environment.
5. The database and tables will be created, and sample records will be inserted.
6. Execute the SELECT and report queries to view the results.
