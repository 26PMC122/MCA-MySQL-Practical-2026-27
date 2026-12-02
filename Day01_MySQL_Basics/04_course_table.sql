/*
Topic   : Course Table Creation
Purpose : Creates a table to store course information
*/

USE college_db;

CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,

    course_name VARCHAR(100) NOT NULL,

    course_code VARCHAR(20) UNIQUE,

    duration INT CHECK (duration > 0),

    course_fee DECIMAL(10,2) CHECK (course_fee >= 0),

    status VARCHAR(20) DEFAULT 'Active'
);

-- Display course structure
DESCRIBE course;