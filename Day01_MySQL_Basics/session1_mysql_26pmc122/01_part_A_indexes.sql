/*
Extended DDL Assignment - Part A
Student: Chriswin Joseph
Register Number: 26PMC122
Database: college_db
*/

USE college_db;

-- Q1. Create an index on student_name

CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;

-- Identify these columns in the output:
-- Key_name = idx_student_name
-- Column_name = student_name
-- Non_unique = 1 (non-unique index)


-- Q2. Create a UNIQUE index on course_code

-- First check whether duplicate course codes exist.

SELECT course_code, COUNT(*) AS total
FROM course
GROUP BY course_code
HAVING COUNT(*) > 1;

-- Create the UNIQUE index if there are no duplicates.

CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

-- Explanation:
-- A non-unique index permits duplicate values.
-- A UNIQUE index does not permit duplicate non-NULL values.
-- If duplicate values already exist, creating a UNIQUE index
-- generally produces Error 1062 (Duplicate entry).


-- Q3. Create a composite index

-- This question assumes that student.status exists.

CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

-- Explanation:
-- A composite index helps MySQL search records using
-- both department_id and status more efficiently.


-- Q4. Drop idx_student_name

DROP INDEX idx_student_name
ON student;

-- Verify that the index is removed.

SHOW INDEX FROM student;


-- Q5. PRIMARY KEY vs UNIQUE INDEX

/*
PRIMARY KEY:
1. Only one PRIMARY KEY is allowed per table.
2. It does not allow NULL values.
3. It ensures unique identification of each record.

UNIQUE INDEX:
1. Multiple UNIQUE indexes can exist in a table.
2. It generally permits multiple NULL values in MySQL.
3. It prevents duplicate non-NULL values.
*/