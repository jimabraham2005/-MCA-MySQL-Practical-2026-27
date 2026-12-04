/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : course table Creation
Purpose      : Creates a table named course
Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. CHECK
6. FOREIGN KEY
Author       : Jim abraham
Date         : 02-12-2026
--------------------------------------------------
*/
USE college_db;
CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,

    course_name VARCHAR(100) NOT NULL,

    course_code VARCHAR(20) UNIQUE NOT NULL,

    course_duration INT CHECK (course_duration > 0),

    course_fee DECIMAL(10,2) CHECK (course_fee >= 0),

    course_status VARCHAR(20) DEFAULT 'Active'
);
DESCRIBE course;