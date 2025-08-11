-- Find all ids of the employees that have sold over $30000 to a single client
SELECT emp_id, employee.first_name, employee.last_name
FROM employee
WHERE emp_id IN(
    SELECT works_with.emp_id
    FROM works_with
    WHERE works_with.total_sales > 30000
);

-- Find all the clients that are handled by the branch that Michael Scott manages
-- Assuming that you know Michael's ID (102)

SELECT client.client_id, client.client_name AS 'Michael Scott Clients'
FROM client
WHERE client.branch_id IN(
    SELECT branch.branch_id
    FROM branch
    WHERE mgr_id = 102 
);