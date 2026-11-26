CREATE DATABASE IF NOT EXISTS school_management;
USE school_management;

CREATE TABLE IF NOT EXISTS courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL
);

INSERT INTO courses (course_name, credits)
VALUES
('Java Programming', 15),
('Database Fundamentals', 10),
('Web Development', 20);

UPDATE courses
SET credits = 20
WHERE id = 1;
CREATE TABLE IF NOT EXISTS student (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    class_group VARCHAR(50) NOT NULL,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DELETE FROM courses
WHERE id = 3;
SELECT DATABASE();

SELECT * FROM student;

INSERT INTO student (name, class_group)
VALUES
('Emma', 'Group 1'),
('John', 'Group 1'),
('Anna', 'Group 2'),
('James', 'Group 2'),
('Emily', 'Group 1');

SELECT * FROM student;

SELECT *
FROM student
WHERE class_group = 'Group 1';

SELECT *
FROM student
WHERE name LIKE 'J%';

CREATE TABLE IF NOT EXISTS attendance (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES student(id)
);

INSERT INTO attendance (student_id, attendance_date, status)
VALUES
(1, '2026-11-24', 'Present'),
(2, '2026-11-24', 'Absent'),
(3, '2026-11-24', 'Present'),
(4, '2026-11-24', 'Present'),
(5, '2026-11-24', 'Absent'),
(1, '2026-11-25', 'Present'),
(2, '2026-11-25', 'Present'),
(3, '2026-11-25', 'Absent'),
(4, '2026-11-25', 'Present'),
(5, '2026-11-25', 'Present');

SELECT * FROM attendance;

SELECT student.name, attendance.status
FROM student
INNER JOIN attendance
    ON student.id = attendance.student_id;

SELECT student.name, attendance.status
FROM student
LEFT JOIN attendance
    ON student.id = attendance.student_id;

SELECT COUNT(*) AS total_students
FROM student;

SELECT status, COUNT(*) AS total
FROM attendance
GROUP BY status;

SELECT student.name, COUNT(*) AS present_days
FROM student
INNER JOIN attendance
    ON student.id = attendance.student_id
WHERE attendance.status = 'Present'
GROUP BY student.id, student.name;
