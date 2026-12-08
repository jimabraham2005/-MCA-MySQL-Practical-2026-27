-- ==================================================
-- CITYCARE HOSPITAL DATABASE
-- Database Design and Implementation from a Scenario
-- Student: Jim abraham
-- Register Number: 26PMC133
-- ==================================================



CREATE DATABASE IF NOT EXISTS citycare_db;

USE citycare_db;




CREATE TABLE department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);



CREATE TABLE doctor
(
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    registration_no VARCHAR(30) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);




CREATE TABLE patient
(
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,

    CHECK (
        blood_group IN
        ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')
    )
);




CREATE TABLE appointment
(
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_datetime DATETIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',

    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),

    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),

    CHECK (
        status IN ('Scheduled', 'Completed', 'Cancelled')
    )
);




SHOW TABLES;

DESCRIBE department;

DESCRIBE doctor;

DESCRIBE patient;

DESCRIBE appointment;




INSERT INTO department
(department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);




INSERT INTO doctor
(registration_no, doctor_name, specialization, email, department_id)
VALUES
('MED1001', 'Dr. Arun Kumar', 'Cardiologist',
 'arun@citycare.com', 1),

('MED1002', 'Dr. Meera Thomas', 'Pediatrician',
 'meera@citycare.com', 2);




INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Rahul Joseph', '2000-05-15', '9876543210', 'A+'),

('Anjali Mathew', '1998-08-20', '9876543211', 'O+');




INSERT INTO appointment
(appointment_datetime, doctor_id, patient_id)
VALUES
('2026-12-10 10:00:00', 1, 1),

('2026-12-11 11:30:00', 2, 2);



SELECT * FROM department;

SELECT * FROM doctor;

SELECT * FROM patient;

SELECT * FROM appointment;




INSERT INTO doctor
(registration_no, doctor_name, specialization, email, department_id)
VALUES
('MED1003', 'Dr. Test', 'General Medicine',
 'testdoctor@citycare.com', 999);



INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Test Patient', '2001-01-10', '9876543212', 'C+');




INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Duplicate Patient', '2002-02-15', '9876543210', 'B+');




INSERT INTO doctor
(registration_no, specialization, email, department_id)
VALUES
('MED1004', 'Orthopedics',
 'missingname@citycare.com', 1);

