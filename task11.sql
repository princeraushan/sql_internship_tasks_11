/* ============================================================
   TASK 10: Creating and Using SQL Views (MySQL)
   Tables used: employees, departments, students
   ============================================================ */
USE intern_training_db;
-- 0) Quick schema checks (optional)
SELECT * FROM employees LIMIT 5;
SELECT * FROM departments LIMIT 5;
SELECT * FROM students LIMIT 5;

-- 1) Write a JOIN query (employees + departments)
SELECT
    e.emp_id,
    e.name,
    e.email,
    e.department_id,
    d.department_name,
    d.location,
    e.salary,
    e.hire_date,
    e.created_at
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

-- 2) Convert the JOIN query into a VIEW
CREATE OR REPLACE VIEW vw_employee_department AS
SELECT
    e.emp_id,
    e.name,
    e.email,
    e.department_id,
    d.department_name,
    d.location,
    e.salary,
    e.hire_date,
    e.created_at
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

-- 3) Query data from the view
SELECT * FROM vw_employee_department;

-- 4) Filtering and sorting on the view
-- (A) Filter by location (replace 'Hyderabad' with an actual location in your departments table)
SELECT emp_id, name, department_name, location, salary
FROM vw_employee_department
WHERE location = 'Hyderabad'
ORDER BY salary DESC;

-- (B) Filter by salary and sort by hire date
SELECT emp_id, name, department_name, salary, hire_date
FROM vw_employee_department
WHERE salary > 50000
ORDER BY hire_date ASC;

-- 5) Use views for security (hide sensitive columns like email)
CREATE OR REPLACE VIEW vw_employee_public AS
SELECT
    emp_id,
    name,
    department_name,
    location,
    salary,
    hire_date
FROM vw_employee_department;

SELECT * FROM vw_employee_public;

-- 6) Try inserting through a view + understand limitations
-- NOTE:
-- JOIN-based views are generally NOT updatable in MySQL, so INSERT may fail.
-- We'll demonstrate with an UPDATABLE single-table view.

-- 6A) (Expected to fail in most setups) - Uncomment to test
-- INSERT INTO vw_employee_department (name, email, department_id, salary, hire_date)
-- VALUES ('View Insert Test', 'viewtest@example.com', 1, 60000, '2025-01-01');

-- 6B) Updatable view example (single table) + CHECK OPTION
CREATE OR REPLACE VIEW vw_it_employees AS
SELECT emp_id, name, email, department, salary, hire_date, department_id
FROM employees
WHERE department = 'IT'
WITH CHECK OPTION;

-- Insert through updatable view (this inserts into employees table)
-- If emp_id is AUTO_INCREMENT, do NOT include it.
INSERT INTO vw_it_employees (name, email, department, salary, hire_date, department_id)
VALUES ('IT View Insert Demo', 'itviewdemo@example.com', 'IT', 55000, '2025-01-15', 1);

-- Verify insert worked (shows in the view)
SELECT * FROM vw_it_employees ORDER BY emp_id DESC;

-- 7) Drop and recreate views (clean lifecycle)
DROP VIEW IF EXISTS vw_employee_public;
DROP VIEW IF EXISTS vw_it_employees;
DROP VIEW IF EXISTS vw_employee_department;

-- Recreate main view
CREATE OR REPLACE VIEW vw_employee_department AS
SELECT
    e.emp_id,
    e.name,
    e.email,
    e.department_id,
    d.department_name,
    d.location,
    e.salary,
    e.hire_date,
    e.created_at
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

-- 8) Dashboard/reporting style view (department summary)
CREATE OR REPLACE VIEW vw_department_salary_dashboard AS
SELECT
    d.department_id,
    d.department_name,
    d.location,
    COUNT(e.emp_id) AS total_employees,
    ROUND(AVG(e.salary), 2) AS avg_salary,
    ROUND(MIN(e.salary), 2) AS min_salary,
    ROUND(MAX(e.salary), 2) AS max_salary
FROM departments d
LEFT JOIN employees e
ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name, d.location;

SELECT * FROM vw_department_salary_dashboard
ORDER BY avg_salary DESC;
