/*
Topic   : Constraint Testing
Purpose : Tests database constraints
*/

USE college_db;

-- Insert valid department records
INSERT INTO department
(department_name, building)
VALUES
('Computer Science', 'Block A'),
('Commerce', 'Block B');

-- Display departments
SELECT * FROM department;

-- Insert valid student record
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Arun', 'arun@gmail.com', 22, '2026-12-02', 1);

-- Display students
SELECT * FROM student;

-- Insert valid course
INSERT INTO course
(course_name, course_code, duration, course_fee)
VALUES
('Database Management','BS1234', 6, 5000.00);

-- Display courses
SELECT * FROM course;