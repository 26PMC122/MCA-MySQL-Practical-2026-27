/*
Extended DDL Assignment - Part C
Student:Chriswin Joseph
Register Number: 26PMC122
Database: college_db
*/

USE college_db;

-- Q13. Create a copy of department table

CREATE TABLE department_copy AS
SELECT * FROM department;

-- Insert three records

INSERT INTO department_copy
(department_name, building)
VALUES
('Science Copy', 'Block C'),
('Arts Copy', 'Block D'),
('Commerce Copy', 'Block E');

-- Display records

SELECT * FROM department_copy;

-- Remove all records using TRUNCATE

TRUNCATE TABLE department_copy;

-- Verify that the table is empty

SELECT COUNT(*) AS total_records
FROM department_copy;

-- Q14. Difference between TRUNCATE and DELETE

/*
TRUNCATE:
1. Removes all records from a table.
2. Generally faster when removing all records.
3. Cannot use WHERE condition.
4. Resets AUTO_INCREMENT in MySQL.
5. Causes an implicit commit and generally cannot be rolled back.

DELETE:
1. Removes records from a table.
2. Can use WHERE to delete selected records.
3. Does not normally reset AUTO_INCREMENT.
4. Can be rolled back when used in a suitable
   active transaction with InnoDB.
*/

-- Q15. Test TRUNCATE on department

-- This statement is expected to fail because student
-- references department through a FOREIGN KEY.

-- Uncomment and execute separately to record the error.

-- TRUNCATE TABLE department;

/*
Expected error:
Error Code: 1701

Cannot truncate a table referenced in a foreign key constraint.

Explanation:
The student table contains department_id as a foreign key.
Therefore, MySQL prevents truncating the department table
while it is referenced by the student table.

Safe solution:
First reassign or remove the dependent student records
as appropriate. Then perform the required operation safely.
*/