-- ==========================================
-- WEEK 1 - DAY 2: SQL JOINS
-- ==========================================

-- WEEK 1 - DAY 2: SQL JOINS

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- Create Employees Table
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    emp_name TEXT NOT NULL,
    salary REAL,
    dept_id INTEGER
);

-- Create Departments Table
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT NOT NULL
);

-- Insert Employees
INSERT INTO employees VALUES
(101, 'Ravi', 45000, 10),
(102, 'Priya', 55000, 20),
(103, 'Arjun', 40000, 10),
(104, 'Sneha', 60000, 30),
(105, 'Kiran', 35000, NULL),
(106, 'Divya', 50000, 50);

-- Insert Departments
INSERT INTO departments VALUES
(10, 'HR'),
(20, 'IT'),
(30, 'Finance'),
(40, 'Marketing');


-- 1. INNER JOIN
SELECT
    e.emp_id,
    e.emp_name,
    e.salary,
    d.dept_name
FROM employees AS e
INNER JOIN departments AS d
ON e.dept_id = d.dept_id;


-- 2. LEFT JOIN
SELECT
    e.emp_id,
    e.emp_name,
    e.salary,
    d.dept_name
FROM employees AS e
LEFT JOIN departments AS d
ON e.dept_id = d.dept_id;


-- 3. RIGHT JOIN
SELECT
    e.emp_id,
    e.emp_name,
    d.dept_id,
    d.dept_name
FROM employees AS e
RIGHT JOIN departments AS d
ON e.dept_id = d.dept_id;


-- 4. FULL OUTER JOIN
SELECT
    e.emp_id,
    e.emp_name,
    e.salary,
    d.dept_id,
    d.dept_name
FROM employees AS e
FULL OUTER JOIN departments AS d
ON e.dept_id = d.dept_id;


-- 5. Demonstrate duplicate rows caused by JOINs
DROP TABLE IF EXISTS employee_projects;

CREATE TABLE employee_projects (
    project_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    project_name TEXT
);

INSERT INTO employee_projects VALUES
(1, 101, 'Sales Analysis'),
(2, 101, 'Customer Analysis'),
(3, 102, 'Website Development'),
(4, 103, 'Sales Analysis'),
(5, 103, 'Inventory Analysis'),
(6, 103, 'Reporting Dashboard');

-- Join employees with projects
SELECT
    e.emp_id,
    e.emp_name,
    p.project_name
FROM employees AS e
INNER JOIN employee_projects AS p
ON e.emp_id = p.emp_id;