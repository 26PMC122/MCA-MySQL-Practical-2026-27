/*
Extended DDL Assignment - Part B
Student: Chriswin Joseph
Register Number: 26PMC122
Database: college_db
*/

USE college_db;

-- Q6. Add phone column to student table

ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

DESCRIBE student;

-- Q7. Modify phone column to VARCHAR(20)
-- Place it immediately after email.

ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20)
AFTER email;

DESCRIBE student;

-- Q8. Rename phone to mobile_number

-- For MySQL 8.0 and above:

ALTER TABLE student
RENAME COLUMN phone TO mobile_number;

DESCRIBE student;

-- MySQL 5.7 alternative:
-- Run this instead of the RENAME COLUMN statement above.
--
-- ALTER TABLE student
-- CHANGE COLUMN phone mobile_number VARCHAR(20);

-- Q9. Add CHECK constraint to ensure age <= 60

ALTER TABLE student
ADD CONSTRAINT chk_age_max
CHECK (age <= 60);

-- Test the constraint.
-- Uncomment and execute separately to record the error.

-- INSERT INTO student
-- (student_name, email, age, admission_date, department_id)
-- VALUES
-- ('Test Student', 'test65@gmail.com', 65, '2026-12-11', 1);

-- Expected: CHECK constraint violation.
-- MySQL 8.0.16 and above enforces CHECK constraints.

-- Q10. Set default value for building
USE college_db;

ALTER TABLE department
ADD COLUMN building VARCHAR(50);
ALTER TABLE department
ALTER COLUMN building
SET DEFAULT 'Main Block';

-- Test by inserting a department without building.

INSERT INTO department (department_name)
VALUES ('Default Building Test');

SELECT * FROM department;

-- Q11. Drop mobile_number column

ALTER TABLE student
DROP COLUMN mobile_number;

DESCRIBE student;

-- Q12. Rename course table to course_master

ALTER TABLE course
RENAME TO course_master;

SHOW TABLES;

-- Rename course_master back to course

ALTER TABLE course_master
RENAME TO course;

SHOW TABLES;
