CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INTEGER,
    salary INTEGER
);

INSERT INTO employees (emp_id, emp_name, dept_id, salary)
VALUES
(1, 'Ravi', 101, 40000),
(2, 'Priya', 102, 50000),
(3, 'Arun', 101, 45000),
(4, 'Sneha', 103, 55000),
(5, 'Kiran', NULL, 35000);

select * from employees;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(50)
);

INSERT INTO departments (dept_id, dept_name)
VALUES
(101, 'IT'),
(102, 'HR'),
(104, 'Finance');

select * from departments;

SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;

SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id;

SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;

SELECT e.emp_name, d.dept_name
FROM employees e
FULL OUTER JOIN departments d
ON e.dept_id = d.dept_id;