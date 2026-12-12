/*
Extended DDL Assignment - Part E
Student: Chriswin Joseph
Register Number: 26PMC122
Database: library_db
*/

USE library_db;

-- Q19. List all tables

SHOW TABLES;

-- Display BOOK table structure
USE library_db;
DESCRIBE book;

-- Display MEMBER table structure

DESCRIBE `member`;

-- Create an index on book title

CREATE INDEX idx_book_title
ON book(title);

-- Add publisher column

ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);

-- Rename publisher to publisher_name

-- MySQL 8.0 and above:

ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;

-- MySQL 5.7 alternative:
-- ALTER TABLE book
-- CHANGE COLUMN publisher publisher_name VARCHAR(80);

-- Display final BOOK table structure

DESCRIBE book;

-- Q20. Reset book table for a fresh test run

TRUNCATE TABLE book;

-- Confirm that the table contains zero records

SELECT COUNT(*) AS total_books
FROM book;

/*
Explanation:

TRUNCATE TABLE removes all records but preserves
the table structure.

It also resets the AUTO_INCREMENT counter to 1
in MySQL.

It is preferable here because we need to remove
all records and reset the counter without dropping
the table structure.

Note:
TRUNCATE may fail if another table has a FOREIGN KEY
referencing book.
*/
/*
Q21. Why is ALTER TABLE better than DROP TABLE?
Reason 1: ALTER TABLE preserves existing data while modifying the table structure. DROP TABLE removes the entire table and its data.

Reason 2: ALTER TABLE is safer for production databases because it avoids unnecessarily removing the table and its relationships with other database objects.

When is DROP TABLE acceptable?

DROP TABLE is acceptable when working with temporary or test tables that contain no important data and have no dependent relationships.
*/