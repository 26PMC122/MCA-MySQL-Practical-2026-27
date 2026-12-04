
USE college_db;

-- =========================================
-- PART A: POPULATING THE DATABASE
-- =========================================

-- 1. Insert additional departments

INSERT INTO department (department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D');

SELECT * FROM department;


-- 2. Insert additional students

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

SELECT * FROM student;


-- 3. Insert courses
-- The existing column name is course_fee.

INSERT INTO course
(course_name, course_code, duration, course_fee, status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

SELECT * FROM course;


-- =========================================
-- PART B: MODIFYING DATA
-- =========================================

-- Exercise 1: Update a single student record

UPDATE student
SET department_id = 2
WHERE student_id = 1;

SELECT * FROM student
WHERE student_id =1;


-- =========================================
-- PART A: POPULATING THE DATABASE
-- =========================================

-- 1. Insert additional departments

INSERT INTO department (department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D');

SELECT * FROM department;


-- 2. Insert additional students

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

SELECT * FROM student;


-- 3. Insert courses
-- The existing column name is course_fee.

INSERT INTO course
(course_name, course_code, duration, course_fee, status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

SELECT * FROM course;


-- =========================================
-- PART B: MODIFYING DATA
-- =========================================

-- Exercise 1: Update a single student record

UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';

SELECT * FROM student
WHERE student_name = 'Arun Kumar';


-- Exercise 2: Increase all course fees by 10%

UPDATE course
SET course_fee = course_fee * 1.10
WHERE course_id > 0;

SELECT * FROM course;

-- Exercise 3: Delete a record
DELETE FROM student
WHERE student_ID= 5;

SELECT * FROM student;


-- Exercise 4: Try to delete the Science department
INSERT INTO department (department_name, building)
VALUES ('Science', 'Block C');
SELECT * FROM department;
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 21);

DELETE FROM department
WHERE department_id = 21;

SELECT * FROM department;

-- PART C: ALTERING TABLE STRUCTURE

-- Exercise 5: Add phone_number column

ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);

DESCRIBE student;

-- Exercise 6: Modify student_name column

ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);

DESCRIBE student;

-- Exercise 7: Drop building column

ALTER TABLE department
DROP COLUMN building;

DESCRIBE department;

-- PART D: QUERYING DATA
-- Exercise 8: Students older than 20
-- and belonging to department 1

SELECT *
FROM student
WHERE age > 20 AND department_id = 1;

-- Exercise 9: Students whose email ends with @gmail.com

SELECT *
FROM student
WHERE email LIKE '%@gmail.com';

-- Exercise 10: Sort students by admission date
-- Newest students first

SELECT *
FROM student
ORDER BY admission_date DESC;

-- Exercise 11: Total number of students

SELECT COUNT(*) AS total_students
FROM student;

-- Exercise 12: Number of students in each department

SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;

-- Average age of students

SELECT AVG(age) AS average_age
FROM student;

-- Exercise 13: INNER JOIN student and department

SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;



