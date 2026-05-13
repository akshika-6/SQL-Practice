-- Database Creation
CREATE DATABASE CollegeDB;
USE CollegeDB;

-- Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    marks INT
);

-- Insert Data
INSERT INTO Students VALUES
(1, 'Rahul', 'CSE', 85),
(2, 'Priya', 'IT', 92),
(3, 'Aman', 'ECE', 78),
(4, 'Sneha', 'CSE', 88);

-- Basic Select
SELECT * FROM Students;

-- Filter Records
SELECT name, marks FROM Students
WHERE marks > 80;

-- Sorting
SELECT * FROM Students
ORDER BY marks DESC;

-- Aggregate Function
SELECT AVG(marks) AS AverageMarks
FROM Students;

-- Group By
SELECT department, COUNT(*) AS TotalStudents
FROM Students
GROUP BY department;

-- Update Query
UPDATE Students
SET marks = 90
WHERE student_id = 3;

-- Delete Query
DELETE FROM Students
WHERE student_id = 4;

-- Join Example
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    student_id INT,
    course_name VARCHAR(50)
);

INSERT INTO Courses VALUES
(101,1,'Java'),
(102,2,'SQL'),
(103,3,'Python');

SELECT Students.name, Courses.course_name
FROM Students
INNER JOIN Courses
ON Students.student_id = Courses.student_id;