SELECT * FROM client;

INSERT INTO client (client_id, client_name, branch_id)
VALUES 
    (400, 'Dunmore Highschool', 2),
    (401, 'Lackawana Country', 2),
    (402, 'FedX', 3),
    (403, 'John Dally Law, LLC', 3),
    (404, 'Scranton Whitepages', 2),
    (405, 'Times Newspaper', 3),
    (406, 'FedX', 2);


-- Works With Table
SELECT * FROM works_with;

INSERT INTO works_with (emp_id, client_id, total_sales)
VALUES
    (105, 400, 55000),
    (102, 401, 267000),
    (108, 402, 22500),
    (107, 403, 5000),
    (108, 403, 12000),
    (105, 404, 33000),
    (107, 405, 26000),
    (102, 406, 15000),
    (105, 406, 130000);

-- Supplier Details

SELECT * from branch_supplier;

INSERT INTO branch_supplier 
VALUES
    (2, 'Hammer Mill', 'Paper'),
    (2, 'Uni-Ball', 'Writing Utensils'),
    (3, 'Patriot Paper', 'Paper'),
    (2, 'J.T. Forms & Labels', 'Custom Forms'),
    (3, 'Uni-Ball', 'Writing Utensils'),
    (3, 'Hammer Mill', 'Paper'),
    (3, 'Stamford Labels', 'Custom Forms');