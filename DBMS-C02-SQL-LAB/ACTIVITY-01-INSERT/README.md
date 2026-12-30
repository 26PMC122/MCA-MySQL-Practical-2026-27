# Student Management System – SQL Practical

## Activity 1: Inserting Records into Tables

### Aim
To create a Student Management database, create tables and insert student details, training programme details and student registration records using SQL commands.

### Database Name
`StudentManagement`

### Tables Created

**1. Students**

Stores student details:
- StudentID
- StudentName
- Gender
- Department
- Semester
- CGPA
- City

**2. TrainingPrograms**

Stores training programme details:
- ProgramID
- ProgramName
- Trainer
- Fee
- Duration

**3. Registrations**

Stores student registration details:
- RegistrationID
- StudentID
- ProgramID
- RegistrationDate
- Status
- Score

### SQL Concepts Used

- CREATE DATABASE
- USE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- INSERT INTO
- VALUES
- SELECT *

### Records Inserted

| Table Name | Number of Records |
|---|---:|
| Students | 10 |
| TrainingPrograms | 5 |
| Registrations | 12 |
| **Total** | **27** |

### Registration Status

The following registration statuses were used:

- Registered
- Completed
- Cancelled

### Table Relationships

- `StudentID` in the Registrations table references `StudentID` in the Students table.
- `ProgramID` in the Registrations table references `ProgramID` in the TrainingPrograms table.

These foreign keys establish relationships between the tables.

### Verification Queries

The following SELECT statements are used to verify the inserted records:

```sql
SELECT * FROM Students;

SELECT * FROM TrainingPrograms;

SELECT * FROM Registrations;
```

### Software Used

- MySQL
- MySQL Workbench

### Result

Successfully created the StudentManagement database, created three tables, inserted 27 records and verified the inserted records using SELECT statements.
