USE college_db;

CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;

CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

CREATE TABLE course_test AS
SELECT course_code FROM course WHERE 1 = 0;

INSERT INTO course_test VALUES ('CS101');
INSERT INTO course_test VALUES ('CS101');

CREATE INDEX idx_test_code
ON course_test(course_code);
DROP TABLE course_test;

CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;
INSERT INTO course
(course_name, course_code, duration, fee)
VALUES
('Python', 'CS101', 6, 5000);

INSERT INTO course
(course_name, course_code, duration, fee)
VALUES
('Java', 'CS101', 6, 6000);

CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

DROP INDEX idx_student_name
ON student;

SHOW INDEX FROM student;
