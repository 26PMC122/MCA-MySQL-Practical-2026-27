/*
Extended DDL Assignment - Part D
Student: Chriswin Joseph
Register Number: 26PMC122
Database: college_db
*/

USE college_db;

-- Q16. Create temporary test table

CREATE TABLE temp_test
(
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

-- Insert one record

INSERT INTO temp_test
(id, note)
VALUES
(1, 'Temporary test record');

-- Display the record

SELECT * FROM temp_test;

-- Drop the table

DROP TABLE temp_test;

-- Verify using SHOW TABLES

SHOW TABLES;

-- Q17. Drop department_copy only if it exists

DROP TABLE IF EXISTS department_copy;

/*
Explanation:

IF EXISTS prevents MySQL from displaying an error
when the specified table does not exist.

It is useful when running SQL scripts multiple times.
*/

-- Q18. Why DROP TABLE department will fail

/*
Do not execute the following statement:

DROP TABLE department;

Reason:

The student table contains a FOREIGN KEY that references
the department table.

MySQL prevents dropping the parent table while the
foreign-key relationship exists.

Steps to perform it safely:

1. Identify the dependent student records.
2. Reassign or delete those records if appropriate.
3. Verify that no dependent records remain.
4. Drop the department table only if it is required.
*/