CREATE DATABASE SchoolDB;
USE SchoolDB;
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    City VARCHAR(100),
    Email VARCHAR(100)
);
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    Duration VARCHAR(50),
    Fee DECIMAL(10,2)
);
SELECT * FROM Students;
SELECT * FROM Courses;
ALTER TABLE Students
ADD PhoneNumber VARCHAR(15);
ALTER TABLE Courses
ADD Instructor VARCHAR(100);
ALTER TABLE Students
ALTER COLUMN Age INT;
ALTER TABLE Courses
ALTER COLUMN Fee DECIMAL(6,2);
ALTER TABLE Students
DROP COLUMN Gender;
ALTER TABLE Courses
DROP COLUMN Duration;
EXEC sp_rename 'Students', 'SchoolStudents';
ALTER TABLE SchoolStudents
EXEC sp_rename 'SchoolStudents.StudentName', 'FullName', 'COLUMN';
TRUNCATE TABLE SchoolStudents;
DROP TABLE Courses;