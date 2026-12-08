USE college_db;
SET SQL_SAFE_UPDATES = 0;
UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';