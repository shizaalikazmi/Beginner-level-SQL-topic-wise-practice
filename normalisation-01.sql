CREATE TABLE Registration_raw (
    StudentID INT,
    StudentName VARCHAR(50),
    CourseID VARCHAR(10),
    CourseName VARCHAR(50),
    InstructorName VARCHAR(50)
);
INSERT INTO Registration_raw VALUES
(101, 'Alice', 'CS101', 'DB Design', 'Dr. Smith'),
(101, 'Alice', 'CS102', 'Algorithms', 'Dr. Jones'),
(102, 'Bob',   'CS101', 'DB Design', 'Dr. Smith');
-- Already in 1NF because no multi-valued columns
SELECT * INTO Registration_1NF FROM Registration_raw;
-- Students table
CREATE TABLE Students_2NF (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50));
INSERT INTO Students_2NF SELECT DISTINCT StudentID, StudentName 
FROM Registration_1NF;
-- Courses table
CREATE TABLE Courses_2NF (
    CourseID VARCHAR(10) PRIMARY KEY,
    CourseName VARCHAR(50),
    InstructorName VARCHAR(50));
INSERT INTO Courses_2NF SELECT DISTINCT CourseID, CourseName, InstructorName 
FROM Registration_1NF;
-- Registration (junction) table
CREATE TABLE Registration_2NF (
    StudentID INT,
    CourseID VARCHAR(10),
    PRIMARY KEY (StudentID, CourseID)
);
INSERT INTO Registration_2NF SELECT DISTINCT StudentID, CourseID 
FROM Registration_1NF;

-- Instructors table
CREATE TABLE Instructors_3NF (
    InstructorID INT IDENTITY(1,1) PRIMARY KEY,
    InstructorName VARCHAR(50)
);
INSERT INTO Instructors_3NF (InstructorName)
SELECT DISTINCT InstructorName FROM Courses_2NF;
-- Courses_3NF (without InstructorName)
CREATE TABLE Courses_3NF (
    CourseID VARCHAR(10) PRIMARY KEY,
    CourseName VARCHAR(50),
    InstructorID INT FOREIGN KEY REFERENCES Instructors_3NF(InstructorID));
INSERT INTO Courses_3NF (CourseID, CourseName, InstructorID)
SELECT c.CourseID, c.CourseName, i.InstructorID
FROM Courses_2NF c
JOIN Instructors_3NF i ON c.InstructorName = i.InstructorName;

-- Final Registration (same as 2NF)
CREATE TABLE Registration_3NF (
    StudentID INT FOREIGN KEY REFERENCES Students_2NF(StudentID),
    CourseID VARCHAR(10) FOREIGN KEY REFERENCES Courses_3NF(CourseID),
    PRIMARY KEY (StudentID, CourseID)
);
INSERT INTO Registration_3NF SELECT * FROM Registration_2NF;