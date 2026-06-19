CREATE DATABASE STUDENTSS;
USE STUDENTSS;
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Age INT,
    City VARCHAR(100)
);
INSERT INTO Students (StudentID, StudentName, Age, City) VALUES
(1, 'Ahmed Khan', 20, 'Karachi'),
(2, 'Fatima Ali', 22, 'Lahore'),
(3, 'Hamza Ahmed', 19, 'Islamabad'),
(4, 'Zara Tariq', 21, 'Rawalpindi'),
(5, 'Omar Farooq', 23, 'Multan');
SELECT * FROM Students;
INSERT INTO Students (StudentID, StudentName, Age, City)
VALUES (1, 'Sara Riaz', 24, 'Peshawar');

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    CreditHours INT
);
INSERT INTO Courses (CourseID, CourseName, CreditHours) VALUES
(101, 'Mathematics', 3),
(102, 'Physics', 4),
(103, 'Computer Science', 3),
(104, 'English Literature', 2),
(105, 'Database Systems', 3);
SELECT * FROM Courses;

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);
-- Insert enrollments using valid StudentID and CourseID values
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
(1, 1, 101, '2024-01-15'),  -- Ahmed Khan enrolled in Mathematics
(2, 1, 103, '2024-01-15'),  -- Ahmed Khan enrolled in Computer Science
(3, 2, 102, '2024-01-16'),  -- Fatima Ali enrolled in Physics
(4, 2, 105, '2024-01-16'),  -- Fatima Ali enrolled in Database Systems
(5, 3, 101, '2024-01-17'),  -- Hamza Ahmed enrolled in Mathematics
(6, 3, 104, '2024-01-17'),  -- Hamza Ahmed enrolled in English Literature
(7, 4, 103, '2024-01-18'),  -- Zara Tariq enrolled in Computer Science
(8, 4, 105, '2024-01-18'),  -- Zara Tariq enrolled in Database Systems
(9, 5, 102, '2024-01-19'),  -- Omar Farooq enrolled in Physics
(10, 5, 104, '2024-01-19'); -- Omar Farooq enrolled in English Literature
SELECT * FROM Enrollments;

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES (11, 99, 101, '2024-03-30');
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES (11, 1, 999, '2024-03-30');
DELETE FROM Students WHERE StudentID = 1;
UPDATE Students 
SET StudentID = 100 
WHERE StudentID = 1;
-- Enroll Ahmed Khan in 3 additional courses in one statement
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
(11, 1, 102, '2024-03-30'),  -- Physics
(12, 1, 104, '2024-03-30'),  -- English Literature
(13, 1, 105, '2024-03-30');  -- Database Systems

-- Enroll multiple students in Database Systems
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES (14, 1, 105, '2024-03-30');  -- Ahmed Khan

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES (15, 3, 105, '2024-03-30');  -- Hamza Ahmed

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES (16, 5, 105, '2024-03-30');  -- Omar Farooq

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES (1, 5, 104, '2024-03-30');