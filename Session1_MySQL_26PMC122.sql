
/*
Course   : MySQL Practical
Session  : Session 1
Topic    : Library Database Assignment
Register : 26PMC122
Purpose  : Create Library database, BOOK and MEMBER tables
*/

/* 1. Create Database */

CREATE DATABASE IF NOT EXISTS library_db;

/* 2. Select Database */

USE library_db;

/* 3. Display Selected Database */

SELECT DATABASE();

/* 4. Create BOOK Table */

CREATE TABLE IF NOT EXISTS BOOK
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,

    title VARCHAR(100) NOT NULL,

    isbn VARCHAR(20) UNIQUE,

    price DECIMAL(10,2) CHECK (price > 0),

    publication_year INT CHECK (publication_year >= 1900)
);

/* 5. Create MEMBER Table */

CREATE TABLE IF NOT EXISTS MEMBER
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,

    member_name VARCHAR(100) NOT NULL,

    email VARCHAR(100) UNIQUE,

    membership_type VARCHAR(30) DEFAULT 'Regular',

    age INT CHECK (age >= 18)
);

/* 6. Insert BOOK Records */

INSERT INTO BOOK
(title, isbn, price, publication_year)
VALUES
('Database Systems', 'ISBN101', 450.00, 2022),
('Python Programming', 'ISBN102', 550.00, 2023);

/* 7. Insert MEMBER Records */

INSERT INTO MEMBER
(member_name, email, age)
VALUES
('Arun', 'arun@gmail.com', 22),
('Rahul', 'rahul@gmail.com', 25);

/* 8. Display BOOK Records */

SELECT * FROM BOOK;

/* 9. Display MEMBER Records */

SELECT * FROM MEMBER;

/* 10. Display Table Structures */

DESCRIBE BOOK;

DESCRIBE MEMBER;

/* 11. Display All Tables */

SHOW TABLES;
