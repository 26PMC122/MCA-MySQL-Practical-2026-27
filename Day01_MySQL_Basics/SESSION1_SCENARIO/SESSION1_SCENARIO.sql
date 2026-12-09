CREATE DATABASE citycare_db;

USE citycare_db;


SHOW DATABASES;

SELECT DATABASE();


CREATE TABLE department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);


CREATE TABLE doctor (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    medical_registration_number VARCHAR(30) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);


CREATE TABLE patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,

    CHECK (
        blood_group IN
        ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')
    )
);


CREATE TABLE appointment (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_datetime DATETIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',

    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),

    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),

    CHECK (status IN ('Scheduled', 'Completed', 'Cancelled'))
);



SHOW TABLES;

DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;


INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);


INSERT INTO doctor
(medical_registration_number, full_name, specialization, email, department_id)
VALUES
('MED1001', 'Dr. Anil Kumar', 'Cardiologist',
 'anil.kumar@citycare.com', 1),

('MED1002', 'Dr. Meera Nair', 'Pediatrician',
 'meera.nair@citycare.com', 2);
 
 
 INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Arun Raj', '1995-04-12', '9876500001', 'A+'),

('Diya Thomas', '2010-09-25', '9876500002', 'O-');


INSERT INTO appointment
(appointment_datetime, doctor_id, patient_id)
VALUES
('2026-12-10 10:00:00', 1, 1),

('2026-12-11 11:30:00', 2, 2);

SELECT * FROM department;

SELECT * FROM doctor;

SELECT * FROM patient;

SELECT * FROM appointment;

-- Test the constraints--

-- Test 1: Insert a doctor with a department ID that does not exist--

INSERT INTO doctor
(medical_registration_number, full_name, specialization, email, department_id)
VALUES
('MED9999', 'Dr. Test Doctor', 'General Physician',
 'test.doctor@citycare.com', 9999);
 
 -- Test 2: Insert a patient with an invalid blood group --
 
 INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Test Patient One', '1990-01-01', '9876599991', 'C+');

-- Test 3: Insert two patients with the same phone number --

INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Test Patient Two', '1992-02-02', '9876500001', 'B+');

-- Test 4: Insert a doctor without providing a name --

INSERT INTO doctor
(medical_registration_number, full_name, specialization, email, department_id)
VALUES
('MED9998', NULL, 'General Physician',
 'no.name@citycare.com', 1);
 
 
 SHOW TABLES;

SELECT * FROM department;
SELECT * FROM doctor;
SELECT * FROM patient;
SELECT * FROM appointment;