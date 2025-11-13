Question 1: 1
Create a table `employees` with columns id (INT PK, AUTO_INCREMENT), name
(VARCHAR(100)), department
(VARCHAR(50)), salary (DECIMAL(10,2)), hire_date (DATE). Provide the
CREATE TABLE statement.
-- Solution:
CREATE TABLE employees (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 department VARCHAR(50),
 salary DECIMAL(10,2),
 hire_date DATE
);
--------------------------------------------------------------------------
------
Question 2: 2
Insert three sample rows into `employees`.
-- Solution:
INSERT INTO employees (name, department, salary, hire_date) VALUES
('Alice Johnson','Sales',55000.00,'2020-03-15'),
('Bob Lee','Engineering',75000.00,'2019-07-01'),
('Carol Kim','HR',62000.00,'2021-11-20');
--------------------------------------------------------------------------
------
Question 3: 3
Select all employees ordered by salary descending.
-- Solution:
SELECT * FROM employees ORDER BY salary DESC;
--------------------------------------------------------------------------
------
Question 4: 4
Select only name and department for employees with salary > 60000.
-- Solution:
SELECT name, department FROM employees WHERE salary > 60000;
--------------------------------------------------------------------------
------
Question 5: 5
Count number of employees in each department.
-- Solution:
SELECT department, COUNT(*) AS emp_count FROM employees GROUP BY
department;
--------------------------------------------------------------------------
------
Question 6: 6
Find average salary per department and show departments having average >
60000.
-- Solution:
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000;
--------------------------------------------------------------------------
------
Question 7: 7
Add a column `email` to employees and update one employee's email.
-- Solution:
ALTER TABLE employees ADD COLUMN email VARCHAR(150);
UPDATE employees SET email = 'alice.johnson@example.com' WHERE name =
'Alice Johnson';
--------------------------------------------------------------------------
------
Question 8: 8
Delete employees hired before 2020-01-01.
-- Solution:
DELETE FROM employees WHERE hire_date < '2020-01-01';
--------------------------------------------------------------------------
------
Question 9: 9
Create a `departments` table and show an INNER JOIN of employees with
departments (by department
name).
-- Solution:
CREATE TABLE departments (
 dept_id INT AUTO_INCREMENT PRIMARY KEY,
 dept_name VARCHAR(50) UNIQUE,
 location VARCHAR(50)
);
-- Example join
SELECT e.id, e.name, e.department, d.location
FROM employees e
JOIN departments d ON e.department = d.dept_name;
--------------------------------------------------------------------------
------
Question 10: 10
Left join: List all departments and any employees in them (show NULL when
none).
-- Solution:
SELECT d.dept_name, e.name
FROM departments d
LEFT JOIN employees e ON e.department = d.dept_name;
--------------------------------------------------------------------------
------
Question 11: 11
Use UNION to combine rows from two queries: names from employees and a
second table `contractors`.
-- Solution:
CREATE TABLE contractors (id INT AUTO_INCREMENT PRIMARY KEY, name
VARCHAR(100));
SELECT name FROM employees
UNION
SELECT name FROM contractors;
--------------------------------------------------------------------------
------
Question 12: 12
Demonstrate a subquery: select employees with salary above the company
average.
-- Solution:
SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);
--------------------------------------------------------------------------
------
Question 13: 13
Show how to use a correlated subquery: find employees whose salary is
above the average salary of
their department.
-- Solution:
SELECT e.* FROM employees e
WHERE e.salary > (
 SELECT AVG(e2.salary) FROM employees e2 WHERE e2.department =
e.department
);
--------------------------------------------------------------------------
------
Question 14: 14
Create an index on employees' department to speed queries.
-- Solution:
CREATE INDEX idx_employees_department ON employees(department);
--------------------------------------------------------------------------
------
Question 15: 15
Use LIMIT and OFFSET to return the 2nd page of results (page size 5).
-- Solution:
SELECT * FROM employees ORDER BY id LIMIT 5 OFFSET 5; -- page 2 (rows
6-10)
--------------------------------------------------------------------------
------
Question 16: 16
Use DATE functions: list employees hired in the last 365 days.
-- Solution:
SELECT * FROM employees WHERE hire_date >= CURDATE() - INTERVAL 365 DAY;
--------------------------------------------------------------------------
------
Question 17: 17
Update salaries by giving a 10% raise to employees in Engineering.
-- Solution:
UPDATE employees SET salary = salary * 1.10 WHERE department =
'Engineering';
--------------------------------------------------------------------------
------
Question 18: 18
Demonstrate a transaction: transfer bonus (deduct from one employee and
add to another) with
rollback on error.
-- Solution:
START TRANSACTION;
UPDATE employees SET salary = salary - 500 WHERE id = 1;
UPDATE employees SET salary = salary + 500 WHERE id = 2;
COMMIT; -- or ROLLBACK; on error
--------------------------------------------------------------------------
------
Question 19: 19
Create a view `v_high_earners` for employees with salary > 70000 and query
it.
-- Solution:
CREATE VIEW v_high_earners AS
SELECT id, name, department, salary FROM employees WHERE salary > 70000;
SELECT * FROM v_high_earners;
--------------------------------------------------------------------------
------
Question 20: 20
Use CASE: produce a column `salary_grade` categorizing salary: Low
(<60000), Mid (60000-80000), High
(>80000).
-- Solution:
SELECT name, salary,
CASE
 WHEN salary < 60000 THEN 'Low'
 WHEN salary <= 80000 THEN 'Mid'
 ELSE 'High'
END AS salary_grade
FROM employees;
--------------------------------------------------------------------------
------
Question 21: 21
Show how to use a CTE (WITH) to compute department averages and then
select departments below
overall average.
-- Solution:
WITH dept_avg AS (
 SELECT department, AVG(salary) AS avg_salary FROM employees GROUP BY
department
)
SELECT department, avg_salary FROM dept_avg
WHERE avg_salary < (SELECT AVG(salary) FROM employees);
--------------------------------------------------------------------------
------
Question 22: 22
Window function: show each employee with rank by salary within their
department.
-- Solution:
SELECT id, name, department, salary,
RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS salary_rank
FROM employees;
--------------------------------------------------------------------------
------
Question 23: 23
String functions: extract first name from `name` assuming 'First Last'.
-- Solution:
SELECT name, SUBSTRING_INDEX(name, ' ', 1) AS first_name FROM employees;
--------------------------------------------------------------------------
------
Question 24: 24
Aggregate with GROUP_CONCAT: list employee names per department in a
single row.
-- Solution:
SELECT department, GROUP_CONCAT(name ORDER BY name SEPARATOR ', ') AS
employees
FROM employees
GROUP BY department;
--------------------------------------------------------------------------
------
Question 25: 25
Create a stored procedure `give_raise(dept, pct)` that gives a percent
raise to a department.
-- Solution:
DELIMITER $$
CREATE PROCEDURE give_raise(IN dept_name VARCHAR(50), IN pct DECIMAL(5,2))
BEGIN
 UPDATE employees SET salary = salary * (1 + pct/100) WHERE department =
dept_name;
END$$
DELIMITER ;
-- Call using: CALL give_raise('Sales', 5.0);
--------------------------------------------------------------------------
------
Question 26: 26
Explain how to export query results to CSV using SELECT ... INTO OUTFILE
(MySQL server path).
-- Solution:
SELECT id, name, department, salary
INTO OUTFILE '/tmp/employees_export.csv'
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
FROM employees;
--------------------------------------------------------------------------
------
Question 27: 27
Pivot-like query: show counts per department per year of hire (simple
approach with SUM + CASE).
-- Solution:
SELECT department,
SUM(CASE WHEN YEAR(hire_date)=2019 THEN 1 ELSE 0 END) AS hires_2019,
SUM(CASE WHEN YEAR(hire_date)=2020 THEN 1 ELSE 0 END) AS hires_2020,
SUM(CASE WHEN YEAR(hire_date)=2021 THEN 1 ELSE 0 END) AS hires_2021
FROM employees
GROUP BY department;
--------------------------------------------------------------------------
------
Question 28: 28
Show how to drop and recreate a table safely (use RENAME then CREATE).
-- Solution:
-- Keep backup
RENAME TABLE employees TO employees_backup;
-- Recreate
CREATE TABLE employees (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100),
 department VARCHAR(50),
 salary DECIMAL(10,2),
 hire_date DATE
);
-- Optionally copy data back
INSERT INTO employees (name, department, salary, hire_date)
SELECT name, department, salary, hire_date FROM employees_backup;
--------------------------------------------------------------------------
------
Question 29: 29
Demonstrate EXISTS: select departments that have at least one employee.
-- Solution:
SELECT d.dept_name FROM departments d
WHERE EXISTS (
 SELECT 1 FROM employees e WHERE e.department = d.dept_name
);
--------------------------------------------------------------------------
------
Question 30: 30
Explain how to safely change a column type from VARCHAR(50) to
VARCHAR(150) with minimal downtime.
-- Solution:
-- 1) Add new column
ALTER TABLE employees ADD COLUMN name_new VARCHAR(150);
-- 2) Copy data in batches
UPDATE employees SET name_new = name;
-- 3) Drop old column and rename
ALTER TABLE employees DROP COLUMN name;
ALTER TABLE employees CHANGE COLUMN name_new name VARCHAR(150);
--------------------------------------------------------------------------
------