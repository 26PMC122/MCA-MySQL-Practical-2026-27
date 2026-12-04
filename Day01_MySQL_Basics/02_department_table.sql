/*
Topic   : Department Table Creation
Purpose : Creates a table to store department details
*/

USE college_db;

CREATE TABLE IF NOT EXISTS department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,

    department_name VARCHAR(50) NOT NULL UNIQUE,

    building VARCHAR(50) DEFAULT 'Main Block'
);

-- Display all tables
SHOW TABLES;

-- Display department structure
DESCRIBE department;