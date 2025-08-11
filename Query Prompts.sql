-- Find all employees
SELECT * FROM employee;

-- Find all clients
SELECT * FROM client;

-- Find all works with data
SELECT * FROM works_with;

-- Find all employees ordered by Salary
SELECT * FROM employee
ORDER BY salary DESC;

-- Find all employees ordered by SEX then NAME

SELECT * 
FROM employee
ORDER BY sex, first_name, last_name;

-- Find the first 5 employees in the table
SELECT * 
FROM employee 
LIMIT 5;

-- Find the First and Last names of all the employees
SELECT first_name, last_name
FROM employee;

-- Find the FORENAME and SURNAME of all the employees
SELECT first_name AS Forename, last_name AS Surname 
FROM employee;

-- Find all the genders of the employees
SELECT DISTINCT sex
FROM employee;

-- Find all the branch ids from employee table
SELECT DISTINCT branch_id
FROM employee;

---- Functions -----

-- Find the count of employees 
SELECT COUNT(emp_id)
FROM employee;

-- Find the count of supervisors in the company
SELECT COUNT(DISTINCT super_id)
FROM employee;

-- Find the number of female employees born after 1970
SELECT COUNT(emp_id)
FROM employee
WHERE sex = 'F' AND birth_date >= '1971-01-01';

-- Find the average of all the employees' salaries
SELECT AVG(salary)
FROM employee;

-- Find the average of all male salaries
SELECT AVG(salary)
FROM employee
WHERE sex = 'M';

-- Find the average of all the female salaries
SELECT AVG(salary)
FROM employee
WHERE sex = 'F';

-- Find the sum of all the employee salaries
SELECT SUM(salary)
FROM employee;

-- AGGREGATION

-- Find the count of Male and Female employees in the company
SELECT COUNT(sex), sex
FROM employee 
GROUP BY sex;

-- Find the total sales of each salesman
SELECT SUM(total_sales) AS 'Total Sales', emp_id 
FROM works_with
GROUP BY emp_id;

-- Find the total spendings of each client with each branch
SELECT SUM(total_sales) AS 'Total Spendings', client_id
FROM works_with
GROUP BY client_id;

-- Wild Cards
-- '%' for any no. of characters that end with
-- '_' for one character
-- LIKE used with wild cards 


-- Find any client who are an LLC
SELECT * 
FROM client 
WHERE client_name LIKE '%LLC';


-- Find any supplier who are in label business
SELECT * 
FROM branch_supplier
WHERE supplier_name LIKE '%Label%';

-- Find any employee born in October
SELECT *
FROM employee
WHERE birth_date LIKE '____-05%';

--Find any Clients who are schools
SELECT *
FROM client 
WHERE client_name LIKE '%school%';

-- Create a list of employees and branch names
SELECT first_name
FROM employee 
UNION
SELECT branch_name
FROM branch;

-- Create a list of Clients and Suppliers along with their associated branches
SELECT client_name, client.branch_id
FROM client
UNION
SELECT supplier_name, branch_supplier.branch_id
FROM branch_supplier;

-- Find the list of all money spent or earned by the company
SELECT salary
FROM employee
UNION
SELECT total_sales
FROM works_with;

-- Calculate the total spending along with the total sales
SELECT SUM(salary)
FROM employee
UNION
SELECT SUM(total_sales)
FROM works_with;

-- Joins

-- Find all the branches and the names of their managers
SELECT employee.emp_id, employee.first_name, employee.last_name, branch.branch_name
FROM employee
JOIN branch     --Join: Inner Join returns the combined entries from the two tables where there is a match
ON branch.mgr_id = employee.emp_id; 

-- LEFT JOIN: All rows from the left table, matching rows from the right table, NULL where no match

SELECT employee.emp_id, employee.first_name, employee.last_name, branch.branch_name
FROM employee 
LEFT JOIN branch
ON branch.mgr_id = employee.emp_id;

-- RIGHT JOIN: All rows from RIGHT table, matching rows from left table, NULL where no match

SELECT employee.emp_id, employee.first_name, employee.last_name, branch.branch_name
FROM employee
RIGHT JOIN branch
ON branch.mgr_id = employee.emp_id;



-- QUE: FULL NAME OF THE EMPLOYEE and the name of the branch they work at
SELECT CONCAT(first_name, ' ', last_name) AS Name, branch_name
FROM employee INNER JOIN branch
ON employee.branch_id = branch.branch_id;

-- QUE: For each employee, display full name, managers name, and the branch they work at
SELECT 
CONCAT(e.first_name, ' ', e.last_name) AS Employee, 
CONCAT(m.first_name, ' ', m.last_name) AS Manager,
branch_name
FROM employee e
INNER JOIN employee m
ON e.super_id = m.emp_id
INNER JOIN branch 
ON e.branch_id = branch.branch_id;

-- QUE: List Clients Along With Their Account Managers and Branch Names

SELECT * 
FROM works_with;
-- QUE: Display a list of clients and the employees who have worked with them
SELECT c.client_name AS 'Client', 
CONCAT(first_name, ' ', last_name) AS 'Employee',
w.total_sales AS 'Total Sales'
FROM works_with w 
INNER JOIN client c  
ON w.client_id = c.client_id 
INNER JOIN employee e
ON w.emp_id = e.emp_id;

-- QUE: For every employee who has worked with at least one client, display:
-- Employee Full name, Total Combined Sales in Descending Order

SELECT
CONCAT(first_name, ' ', last_name) AS 'Employee',
SUM(total_sales) 
FROM works_with w
JOIN employee e
ON w.emp_id = e.emp_id 
GROUP BY w.emp_id 
ORDER BY SUM(w.total_sales) DESC;

SELECT
CONCAT(e.first_name, ' ', e.last_name) AS 'Employee',
e.super_id, b.branch_name, 
CONCAT(m.first_name,' ', m.last_name) AS 'Manager'
FROM employee e
JOIN branch b
ON e.branch_id = b.branch_id
LEFT JOIN employee m
ON e.super_id = m.emp_id;

SELECT COUNT(emp_id)
FROM employee;