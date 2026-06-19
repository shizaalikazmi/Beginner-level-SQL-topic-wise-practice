CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Program VARCHAR(50)
);
INSERT INTO Student VALUES
(1, 'Ali', 19, 'BSCS'),(2, 'Sara', 20, 'BBA'),(3, 'Ahmed', 21, 'BSIT'),
(4, 'Ayesha', 19, 'BSSE'),(5, 'Usman', 22, 'BCom'),(6, 'Hina', 20, 'BSMath'),
(7, 'Bilal', 21, 'BSEng'),(8, 'Zainab', 19, 'BSCS'),(9, 'Omar', 23, 'BBA'),
(10, 'Fatima', 20, 'BSIT');
SELECT Name, Program FROM Student;

CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary DECIMAL(10,2),
    Department VARCHAR(50)
);
INSERT INTO Employee VALUES
(1, 'Hassan', 50000, 'HR'),(2, 'Fatima', 60000, 'Finance'),(3, 'Bilal', 45000, 'IT'),
(4, 'Zainab', 70000, 'Marketing'),(5, 'Omar', 55000, 'Operations'),(6, 'Ali', 48000, 'IT'),
(7, 'Sara', 52000, 'HR'),(8, 'Ahmed', 75000, 'Finance'),(9, 'Ayesha', 68000, 'Marketing'),
(10, 'Usman', 62000, 'Operations');
SELECT EmpName, Department FROM Employee;

CREATE TABLE Library (
    BookID INT PRIMARY KEY,
    BookTitle VARCHAR(100),
    Category VARCHAR(50)
);
INSERT INTO Library VALUES
(1, 'Database Systems', 'Education'),
(2, 'Python Programming', 'Technology'),
(3, 'Business Studies', 'Commerce'),
(4, 'Physics Fundamentals', 'Science'),
(5, 'English Grammar', 'Language');
SELECT BookTitle, Category FROM Library;

CREATE TABLE Hospital_Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    Age INT,
    Disease VARCHAR(50));
INSERT INTO Hospital_Patients VALUES
(1, 'Ali', 30, 'Flu'),
(2, 'Sara', 25, 'Fever'),
(3, 'Ahmed', 40, 'Diabetes'),
(4, 'Ayesha', 35, 'Asthma'),
(5, 'Usman', 50, 'Hypertension');
SELECT PatientName, Disease FROM Hospital_Patients;

CREATE TABLE OnlineCourses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    Instructor VARCHAR(50),
    Fee DECIMAL(10,2)
);
INSERT INTO OnlineCourses VALUES
(1, 'Web Development', 'Mr. Ali', 15000),
(2, 'Data Science', 'Ms. Sara', 20000),
(3, 'Graphic Design', 'Mr. Ahmed', 12000),
(4, 'Digital Marketing', 'Ms. Fatima', 10000),
(5, 'Machine Learning', 'Mr. Hassan', 25000);
SELECT CourseName, Fee FROM OnlineCourses;
