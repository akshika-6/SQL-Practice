CREATE TABLE Students(
id INT PRIMARY KEY,
name VARCHAR(50),
marks INT
);

SELECT * FROM Students;

SELECT name, marks FROM Students WHERE marks > 80;

SELECT COUNT(*) FROM Students;

SELECT department, AVG(salary) FROM Employees GROUP BY department;