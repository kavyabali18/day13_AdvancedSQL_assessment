--Create Database
CREATE DATABASE IF NOT EXISTS studentsdb;
USE studentsdb;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
-- Students Table
CREATE TABLE students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Department VARCHAR(30),
    Year INT,
    Marks INT
);
-- Insert Student Data
INSERT INTO students VALUES
(1,'kavya','CSE',1,85),
(2,'satya','CSE',2,90),
(3,'sai','ECE',1,78),
(4,'geethika','ECE',2,88),
(5,'ram','MECH',3,72),
(6,'pooja','CSE',3,95);

-- Courses Table
CREATE TABLE courses (
    CourseID INT PRIMARY KEY,
    StudentID INT,
    CourseName VARCHAR(50)
);

-- Insert Course Data
INSERT INTO courses VALUES
(101,1,'Python'),
(102,2,'DBMS'),
(103,3,'Java'),
(104,7,'AI');

-- GROUP BY SINGLE COLUMN
SELECT Department, COUNT(*) AS Student_Count
FROM students
GROUP BY Department;

-- GROUP BY MULTIPLE COLUMNS
SELECT Department, Year, COUNT(*) AS Student_Count
FROM students
GROUP BY Department, Year;

-- HAVING WITH COUNT
SELECT Department, COUNT(*) AS Student_Count
FROM students
GROUP BY Department
HAVING COUNT(*) > 1;

-- HAVING WITH AVG
SELECT Department, AVG(Marks) AS Avg_Marks
FROM students
GROUP BY Department
HAVING AVG(Marks) > 80;

-- HAVING WITH SUM
SELECT Department, SUM(Marks) AS Total_Marks
FROM students
GROUP BY Department
HAVING SUM(Marks) > 150;

-- INNER JOIN
SELECT students.StudentName, courses.CourseName
FROM students
INNER JOIN courses
ON students.StudentID = courses.StudentID;

-- LEFT JOIN
SELECT students.StudentName, courses.CourseName
FROM students
LEFT JOIN courses
ON students.StudentID = courses.StudentID;

-- RIGHT JOIN
SELECT students.StudentName, courses.CourseName
FROM students
RIGHT JOIN courses
ON students.StudentID = courses.StudentID;

-- FULL JOIN (using UNION in MySQL)
SELECT students.StudentName, courses.CourseName
FROM students
LEFT JOIN courses
ON students.StudentID = courses.StudentID

UNION

SELECT students.StudentName, courses.CourseName
FROM students
RIGHT JOIN courses
ON students.StudentID = courses.StudentID;
USE studentsdb;

SELECT * FROM courses;
USE studentsdb;

TRUNCATE TABLE courses;

INSERT INTO courses VALUES
(101,1,'Python'),
(102,2,'DBMS'),
(103,3,'Java'),
(104,7,'AI');

COMMIT;

SELECT COUNT(*) FROM courses;
SELECT @@port;
SELECT DATABASE();
SELECT * FROM courses;
SELECT * FROM students;
