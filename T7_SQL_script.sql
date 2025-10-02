-- Task 7: Creating Views
-- Author: Vaishnavi Bogireddy
-- Internship SQL Developer
CREATE DATABASE VIEWW;
USE VIEWW;

-- 1. Create Tables
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

-- 2. Insert Sample Data
INSERT INTO Departments VALUES (1, 'HR'), (2, 'IT'), (3, 'Finance');

INSERT INTO Employees VALUES
(101, 'Alice', 60000, 1),
(102, 'Bob', 75000, 2),
(103, 'Charlie', 50000, 1),
(104, 'David', 90000, 2),
(105, 'Eva', 65000, 3);

-- 3. Create Views

-- a. Simple view with employee details
CREATE VIEW emp_basic_view AS
SELECT emp_id, emp_name, salary
FROM Employees;

-- b. Join view with department info
CREATE VIEW emp_dept_view AS
SELECT e.emp_id, e.emp_name, e.salary, d.dept_name
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id;

-- c. Aggregated view with average salary per department
CREATE VIEW avg_salary_view AS
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- 4. Using the views
-- Fetch basic employee details
SELECT * FROM emp_basic_view;

-- Fetch employees with department info and salary > 60000
SELECT * FROM emp_dept_view WHERE salary > 60000;

-- Fetch average salary per department
SELECT * FROM avg_salary_view;

-- 5. Drop view (example)
-- DROP VIEW emp_basic_view;
