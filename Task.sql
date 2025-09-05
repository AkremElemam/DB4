--To start 
--1. Create a new database named "CompanyDB."
CREATE DATABASE CompanyDB
GO
USE CompanyDB
GO
--2. Create a schema named "Sales" within the "CompanyDB" database.
CREATE SCHEMA sales_1
GO
--3.Create a table named "employees" with columns: 
--o	employee_id (INT) - use sequence instead of identity,
--o	first_name (VARCHAR),
--o	last_name (VARCHAR),
--o	salary (DECIMAL)
--o	Within the "Sales" schema.

CREATE TABLE sales_1.employees (
    employee_id INT PRIMARY KEY NOT NULL ,
    first_name  VARCHAR(100),
    last_name   VARCHAR(100),
    salary      DECIMAL(8,2)
)
CREATE SEQUENCE i
AS INT
START WITH 1
INCREMENT BY 1
GO
ALTER TABLE sales_1.employees
ADD DEFAULT (NEXT VALUE FOR i) FOR employee_id
GO
--4.Alter the "employees" table to add a new column named "hire_date" with the data type DATE.
ALTER TABLE sales_1.employees 
ADD hire_date date
GO
--5.Add mock data to this table using Mockaroo.
-- في ملف خارجي لوحدها بره
--==========================================================================================================================
-- DATA MANIPULATION Exercises:
--1.Select all columns from the "employees" table.
SELECT *
FROM sales_1.employees
--2.	Retrieve only the "first_name" and "last_name" columns from the "employees" table.
SELECT first_name , last_name 
FROM sales_1.employees
--3.	Retrieve "full name" as a one column from "first_name" and "last_name" columns from the "employees" table.
SELECT first_name + ' ' + last_name Full_name
FROM sales_1.employees
--4.	Show the average salary of all employees. (Use AVG() function)
SELECT AVG(salary) AVG_salary
FROM sales_1.employees
--5.Select employees whose salary is greater than 50000.
SELECT *
FROM sales_1.employees
WHERE salary > 50000
--6.Retrieve employees hired in the year 2020.
SELECT * 
FROM sales_1.employees
WHERE YEAR(hire_date) = '2020'
--7.List employees whose last names start with 'S'.
SELECT *
FROM sales_1.employees
WHERE last_name like 's%'
--8.Display the top 10 highest-paid employees.
SELECT TOP(10) *
FROM sales_1.employees
ORDER BY salary DESC
--9.Find employees with salaries between 40000 and 60000.
SELECT *
FROM sales_1.employees
WHERE salary BETWEEN 40000 AND 60000
--10.Show employees with names containing the substring 'man'.
SELECT *
FROM sales_1.employees
WHERE first_name LIKE '%man%' OR last_name  LIKE '%man%'
--11.Display employees with a NULL value in the "hire_date" column.
SELECT *
FROM sales_1.employees
WHERE hire_date IS NULL
--12.Select employees with a salary in the set (40000, 45000, 50000).
SELECT *
FROM sales_1.employees
WHERE salary IN (40000, 45000, 50000)
--13.Retrieve employees hired between '2020-01-01' and '2021-01-01'.
SELECT *
FROM sales_1.employees
WHERE hire_date BETWEEN '2020-01-01' AND '2021-01-01'
--14.List employees with salaries in descending order.
SELECT *
FROM sales_1.employees
ORDER BY salary DESC
--15.Show the first 5 employees ordered by "last_name" in ascending order.
SELECT TOP(5)*
FROM sales_1.employees
ORDER BY last_name;
--16.Display employees with a salary greater than 55000 and hired in 2020.
SELECT *
FROM sales_1.employees
WHERE salary > 55000 AND YEAR(hire_date) = 2020;
--17.Select employees whose first name is 'John' or 'Jane'.
SELECT *
FROM sales_1.employees
WHERE first_name IN ('John', 'Jane')
--18.List employees with a salary ≤ 55000 and a hire date after '2022-01-01'.
SELECT *
FROM sales_1.employees
WHERE salary <=55000 AND hire_date > '2022-01-01'
--19.Retrieve employees with a salary greater than the average salary.
SELECT *
FROM sales_1.employees
WHERE salary >  (SELECT AVG(salary) FROM sales_1.employees)
--20.Display the 3rd to 7th highest-paid employees. (Use OFFSET and FETCH)
SELECT *
FROM sales_1.employees
ORDER BY salary DESC
OFFSET 2 ROWS
FETCH NEXT 5 ROWS ONLY
--21.List employees hired after '2021-01-01' in alphabetical order.
SELECT *
FROM sales_1.employees
WHERE hire_date > '2021-01-01'
ORDER BY last_name, first_name
--22.Retrieve employees with a salary > 50000 and last name not starting with 'A'.
SELECT *
FROM sales_1.employees
WHERE salary > 50000 AND last_name NOT LIKE 'A%'
--23.Display employees with a salary that is not NULL.
SELECT *
FROM sales_1.employees
WHERE salary IS NOT NULL
--24.Show employees with names containing 'e' or 'i' and a salary > 45000.
SELECT *
FROM sales_1.employees
WHERE (first_name LIKE '%e%' OR last_name LIKE '%e%' 
OR first_name LIKE '%i%' OR last_name LIKE '%i%')
AND salary > 45000;
--=======================================================================================================================
--JOIN-RELATED EXERCISES
--25.Create a new table named "departments" with columns:
--●	department_id (Primary Key, INT),
--●	department_name (VARCHAR),
--●	manager_id (INT, references "employees".employee_id).
CREATE TABLE sales_1.departments (
    department_id   INT          PRIMARY KEY NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    manager_id      INT          NULL REFERENCES sales_1.employees(employee_id)
)
GO
--26.Assign each employee to a department by creating a "department_id" column in "employees" and making it a foreign key referencing "departments".department_id.
ALTER TABLE sales_1.employees
ADD department_id INT NULL 
	FOREIGN KEY (department_id) REFERENCES sales_1.departments(department_id )
GO

-- جدول الاقسام فاضي، هضيف شوية بيانات عشان اعرف اشتغل
INSERT INTO sales_1.departments (department_id, department_name, manager_id)
VALUES (10, 'Sales',       NULL),
       (20, 'Marketing',   NULL),
       (30, 'IT',          NULL);
--27.Retrieve all employees with their department names (Use INNER JOIN).
SELECT e.employee_id, e.first_name, e.last_name, e.salary, d.department_name
FROM sales_1.employees e JOIN sales_1.departments d
 ON e.department_id  = d.department_id
--28.Retrieve employees who don’t belong to any department (Use LEFT JOIN and check for NULL).
SELECT e.first_name + ' ' + e.last_name full_name
FROM sales_1.employees e LEFT JOIN sales_1.departments d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL
--29.Show all departments and their employee count (Use JOIN and GROUP BY).
-- استخدمنا LEFT JOIN علشان نضمن إن الأقسام اللي مفيهاش موظفين برضه تظهر (بعدد = 0).
SELECT d.department_id, d.department_name, COUNT(e.employee_id)  employee_count
FROM sales_1.departments d LEFT JOIN sales_1.employees e
ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id
--30.Retrieve the highest-paid employee in each department (Use JOIN and MAX(salary)).
SELECT d.department_id, d.department_name, e.employee_id,
	   e.first_name, e.last_name, e.salary
FROM sales_1.employees e
JOIN sales_1.departments d
ON e.department_id = d.department_id
WHERE e.salary = (
SELECT MAX(e2.salary)
FROM sales_1.employees e2
WHERE e2.department_id = d.department_id
)
