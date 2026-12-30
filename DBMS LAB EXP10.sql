USE dbms_lab;

-- Create employees1 table
CREATE TABLE IF NOT EXISTS employees1 (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(30),
    salary DECIMAL(10,2)
);

-- Insert sample employee records
INSERT IGNORE INTO employees1 VALUES
(10, 'Arun', 150000),
(11, 'Ravi', 160000),
(12, 'Priya', 140000),
(13, 'Anu', 180000),
(14, 'Kamal', 120000);

-- Q1. Create view v1
CREATE OR REPLACE VIEW v1 AS
SELECT employee_id, salary
FROM employees1;

SELECT * FROM v1;

-- Insert record through view
INSERT INTO v1 VALUES (15, 155000);

SELECT * FROM v1;

-- Delete record through view
DELETE FROM v1
WHERE employee_id = 15;

SELECT * FROM v1;

-- Q2. Create index for salary
CREATE INDEX index1 ON employees1(salary);

-- Display employees earning above 145000
SELECT first_name
FROM employees1
WHERE salary > 145000;

-- Drop salary index
DROP INDEX index1 ON employees1;

-- Q3. Create index for employee_id
CREATE INDEX index1 ON employees1(employee_id);

-- Display employee whose ID is 10
SELECT first_name
FROM employees1
WHERE employee_id = 10;

-- Drop index
DROP INDEX index1 ON employees1;