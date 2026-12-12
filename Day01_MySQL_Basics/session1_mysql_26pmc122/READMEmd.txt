# MCA MySQL Practical – Extended DDL Assignment

A comprehensive collection of MySQL practical exercises covering Advanced Data Definition Language (DDL) operations, including index management, table modification, truncation, table deletion, constraints, and database management.

This assignment demonstrates the practical implementation of SQL DDL commands using MySQL Workbench as part of the Master of Computer Applications (MCA) programme.

---

## Student Information

| Detail                 | Information                           |
| ---------------------- | ------------------------------------- |
| **Name**               | Chriswin Joseph                       |
| **Register Number**    | 26PMC122                              |
| **Programme**          | Master of Computer Applications (MCA) |
| **Academic Year**      | 2026–2027                             |
| **Date of Submission** | 11-12-2026                            |
| **Subject**            | MySQL Database Management             |
| **Software Used**      | MySQL Workbench                       |

---

## 1. Objective

The main objective of this assignment is to gain practical knowledge of advanced Data Definition Language (DDL) operations in MySQL.

This exercise focuses on creating and managing indexes, modifying existing table structures, understanding the differences between TRUNCATE, DELETE, and DROP operations, and maintaining database integrity through appropriate constraints and foreign-key relationships.

It also provides experience in executing SQL scripts, verifying database structures, identifying errors, and documenting the results of database operations.

---

## 2. Topics Covered

| Part   | Topic                       | Questions | Description                                            |
| ------ | --------------------------- | --------- | ------------------------------------------------------ |
| Part A | CREATE INDEX and DROP INDEX | Q1–Q5     | Creating, managing, and removing indexes               |
| Part B | ALTER TABLE Operations      | Q6–Q12    | Adding, modifying, renaming, and dropping columns      |
| Part C | TRUNCATE TABLE              | Q13–Q15   | Removing records and understanding TRUNCATE operations |
| Part D | DROP TABLE                  | Q16–Q18   | Creating and deleting tables safely                    |
| Part E | Integrated Library Database | Q19–Q20   | Applying DDL operations to a library database          |
| Theory | Written Explanation         | Q21       | Understanding ALTER TABLE and DROP TABLE               |

---

## 3. Detailed Practical Exercises

### Part A – Index Management (Q1–Q5)

This section focuses on creating and managing indexes to improve data retrieval and enforce uniqueness.

**Concepts Practised:**

- Creating an index using `CREATE INDEX`.
- Creating unique indexes using `CREATE UNIQUE INDEX`.
- Creating composite indexes using multiple columns.
- Displaying index information using `SHOW INDEX`.
- Removing indexes using `DROP INDEX`.
- Understanding the difference between PRIMARY KEY and UNIQUE indexes.

**Important SQL Commands:**

```sql
CREATE INDEX idx_student_name
ON student(student_name);

CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

DROP INDEX idx_student_name
ON student;
```

**Learning Outcome:**

Understood how indexes work, how they improve data retrieval, and how unique and composite indexes help maintain database consistency.

### Part B – ALTER TABLE Operations (Q6–Q12)

This section demonstrates how to modify an existing database table without recreating the entire table.

**Concepts Practised:**

- Adding a new column using `ADD COLUMN`.
- Modifying column data types using `MODIFY COLUMN`.
- Changing column positions using `AFTER`.
- Renaming columns using `RENAME COLUMN`.
- Adding CHECK constraints.
- Setting DEFAULT values.
- Removing columns using `DROP COLUMN`.
- Renaming tables using `RENAME TO`.

**Important SQL Commands:**

```sql
ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20)
AFTER email;

ALTER TABLE student
RENAME COLUMN phone TO mobile_number;

ALTER TABLE student
ADD CONSTRAINT chk_age_max
CHECK (age <= 60);

ALTER TABLE department
ALTER COLUMN building
SET DEFAULT 'Main Block';

ALTER TABLE student
DROP COLUMN mobile_number;

ALTER TABLE course
RENAME TO course_master;
```

**Learning Outcome:**

Learned how to modify database structures, change column properties, implement constraints, and rename database objects using ALTER TABLE.

### Part C – TRUNCATE TABLE (Q13–Q15)

This section explains how to remove all records from a table while preserving its structure.

**Concepts Practised:**

- Creating a copy of an existing table.
- Inserting sample records.
- Removing all records using `TRUNCATE TABLE`.
- Verifying records using `COUNT()`.
- Comparing TRUNCATE and DELETE.
- Understanding foreign-key restrictions.

**Important SQL Commands:**

```sql
CREATE TABLE department_copy AS
SELECT * FROM department;

TRUNCATE TABLE department_copy;

SELECT COUNT(*)
FROM department_copy;
```

**Difference Between TRUNCATE and DELETE:**

| TRUNCATE                              | DELETE                                           |
| ------------------------------------- | ------------------------------------------------ |
| Removes all records                   | Removes selected or all records                  |
| Does not support WHERE                | Supports WHERE                                   |
| Generally faster for clearing a table | Can take longer for large deletions              |
| Resets AUTO_INCREMENT in MySQL        | Does not normally reset AUTO_INCREMENT           |
| Causes an implicit commit             | Can be rolled back within a suitable transaction |

**Learning Outcome:**

Understood how to remove table records, verify empty tables, and identify the restrictions associated with foreign-key relationships.

### Part D – DROP TABLE (Q16–Q18)

This section covers the permanent removal of database tables and the importance of handling dependent relationships.

**Concepts Practised:**

- Creating temporary test tables.
- Inserting sample records.
- Removing tables using `DROP TABLE`.
- Using `DROP TABLE IF EXISTS`.
- Understanding foreign-key dependencies.
- Maintaining referential integrity.

**Important SQL Commands:**

```sql
CREATE TABLE temp_test
(
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test
VALUES (1, 'Temporary test record');

DROP TABLE temp_test;

SHOW TABLES;

DROP TABLE IF EXISTS department_copy;
```

**Learning Outcome:**

Learned how to create and remove tables, prevent unnecessary errors using IF EXISTS, and understand why parent tables cannot be dropped while dependent foreign-key relationships remain.

### Part E – Integrated Library Database Challenge (Q19–Q20)

This section applies the previously learned DDL concepts to the `library_db` database.

**Concepts Practised:**

- Selecting the library database.
- Listing all available tables.
- Displaying BOOK and MEMBER table structures.
- Creating an index on the book title.
- Adding a publisher column.
- Renaming publisher to publisher_name.
- Displaying the final table structure.
- Resetting the BOOK table for fresh testing.

**Important SQL Commands:**

```sql
USE library_db;

SHOW TABLES;

DESCRIBE book;

DESCRIBE member;

CREATE INDEX idx_book_title
ON book(title);

ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);

ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;

DESCRIBE book;

TRUNCATE TABLE book;

SELECT COUNT(*) AS total_books
FROM book;
```

**Learning Outcome:**

Applied multiple DDL operations within an integrated database environment and understood how to modify and reset tables while preserving their structures.

---

## 4. Theory Question – Q21

### Question

A colleague says, "I always use DROP TABLE and recreate it whenever I need to change a column — it's faster than ALTER TABLE."

Give two reasons why ALTER TABLE is generally the better choice in a production database, and one situation where dropping and recreating is acceptable.

### Answer

**1. Preservation of Existing Data**

ALTER TABLE allows database administrators to modify the structure of an existing table without intentionally deleting the records stored in it.

On the other hand, DROP TABLE permanently removes the entire table, including its data. Therefore, ALTER TABLE reduces the risk of accidental data loss.

**2. Maintaining Database Relationships and Integrity**

ALTER TABLE is generally safer because it modifies the existing database object rather than unnecessarily removing and recreating it.

It helps preserve existing indexes, constraints, and relationships with other database objects. However, some schema modifications may still require careful planning to avoid affecting dependent objects.

**Situation Where DROP TABLE Is Acceptable**

DROP TABLE is acceptable when working with temporary, testing, or development tables that do not contain important data or have dependent relationships.

In such cases, dropping and recreating the table may be a reasonable approach.

**Conclusion:**

ALTER TABLE is generally preferred in production databases because it allows structural modifications while preserving existing data and maintaining database integrity. DROP TABLE should be used carefully because it permanently removes the table and its contents.

---

## 5. SQL Script Files

The following SQL files are maintained in the practical assignment folder.

| File Name                           | Description                                                          |
| ----------------------------------- | -------------------------------------------------------------------- |
| `01_part_A_indexes.sql`             | Index creation, unique indexes, composite indexes, and index removal |
| `02_part_B_alter_table.sql`         | Adding, modifying, renaming, and dropping columns                    |
| `03_part_C_truncate.sql`            | Table copying, truncation, and comparison with DELETE                |
| `04_part_D_drop_table.sql`          | Creating and dropping tables safely                                  |
| `Part E – Integrated Challenge.sql` | Integrated Library Database DDL operations                           |

---

## 6. Repository Structure

```text
MCA-MySQL-Practical-2026-27/
│
├── README.md
│
└── Day01_MySQL_Basics/
    │
    └── session1_mysql_26pmc122/
        │
        ├── 01_part_A_indexes.sql
        │
        ├── 02_part_B_alter_table.sql
        │
        ├── 03_part_C_truncate.sql
        │
        ├── 04_part_D_drop_table.sql
        │
        └── Part E – Integrated Challenge.sql
```

---

## 7. Tools and Technologies Used

| Tool / Technology      | Purpose                                     |
| ---------------------- | ------------------------------------------- |
| MySQL Community Server | Database management and SQL execution       |
| MySQL Workbench        | SQL development and database interface      |
| SQL                    | Database creation and manipulation          |
| Git                    | Version control and tracking changes        |
| GitHub                 | Online repository hosting and documentation |

---

## 8. Learning Outcomes

After completing this assignment, I gained practical knowledge of the following:

1. Creating and managing different types of database indexes.
2. Understanding unique and composite indexes.
3. Modifying table structures using ALTER TABLE.
4. Adding and implementing CHECK and DEFAULT constraints.
5. Understanding the differences between TRUNCATE, DELETE, and DROP.
6. Managing foreign-key relationships and referential integrity.
7. Creating, modifying, and deleting database tables.
8. Executing SQL scripts using MySQL Workbench.
9. Identifying SQL errors and understanding their causes.
10. Maintaining practical records and organising SQL programs using GitHub.

---

## 9. Conclusion

This Extended DDL Assignment provided practical experience with advanced MySQL database operations.

Through the different exercises, I developed a better understanding of index management, table modifications, constraints, data removal operations, and referential integrity.

The assignment also helped improve my ability to write, execute, debug, and organise SQL scripts using MySQL Workbench.

Overall, this practical exercise strengthened my understanding of database structure management and the importance of performing DDL operations safely and efficiently.

---

## Submission Details

**Student Name:** Chriswin Joseph

**Register Number:** 26PMC122

**Programme:** Master of Computer Applications (MCA)

**Academic Year:** 2026–2027

**Date:** 11 December 2026

**Assignment:** Extended DDL Assignment

**Subject:** MySQL Database Management
