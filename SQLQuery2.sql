CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Class VARCHAR(20)
);
INSERT INTO Students VALUES
(1, 'Ali', 18, 'ICS'),
(2, 'Sara', 17, 'Pre-Medical'),
(3, 'Ahmed', 18, 'Pre-Engineering'),
(4, 'Ayesha', 17, 'ICS'),
(5, 'Usman', 19, 'Commerce');
SELECT * FROM Students;

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    BookName VARCHAR(100),
    Author VARCHAR(50)
);
INSERT INTO Books VALUES
(1, 'Database System Concepts', 'Silberschatz'),
(2, 'Introduction to Algorithms', 'Cormen'),
(3, 'Clean Code', 'Robert Martin'),
(4, 'The C Programming Language', 'Dennis Ritchie');
SELECT * FROM Books;

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary DECIMAL(10,2)
);
INSERT INTO Employees VALUES
(1, 'Hassan', 50000),
(2, 'Fatima', 60000),
(3, 'Bilal', 45000),
(4, 'Zainab', 70000),
(5, 'Omar', 55000);
SELECT * FROM Employees;

CREATE TABLE Cities (
    CityID INT PRIMARY KEY,
    CityName VARCHAR(50),
    Country VARCHAR(50)
);
INSERT INTO Cities VALUES
(1, 'Lahore', 'Pakistan'),
(2, 'Karachi', 'Pakistan'),
(3, 'Istanbul', 'Turkey'),
(4, 'London', 'UK');
SELECT * FROM Cities;

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    Duration VARCHAR(20)
);
INSERT INTO Courses VALUES
(1, 'Database Systems', '4 Months'),
(2, 'Web Development', '3 Months'),
(3, 'Graphic Design', '2 Months'),
(4, 'Digital Marketing', '3 Months'),
(5, 'Machine Learning', '6 Months');
SELECT * FROM Courses;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);
INSERT INTO Customers VALUES
(1, 'Ali', 'Faisalabad'),
(2, 'Sara', 'Lahore'),
(3, 'Ahmed', 'Karachi'),
(4, 'Ayesha', 'Islamabad'),
(5, 'Usman', 'Multan'),
(6, 'Hina', 'Peshawar'),
(7, 'Bilal', 'Quetta'),
(8, 'Zara', 'Sialkot'),
(9, 'Hamza', 'Gujranwala'),
(10, 'Noor', 'Hyderabad');
SELECT CustomerName, City FROM Customers;

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2)
);
INSERT INTO Products VALUES
(1, 'Laptop', 85000),(2, 'Mouse', 1500),(3, 'Keyboard', 3000),(4, 'Monitor', 25000),
(5, 'Printer', 20000),(6, 'Tablet', 45000),(7, 'Headphones', 5000),(8, 'Speaker', 7000),
(9, 'USB Drive', 1200),(10, 'Webcam', 4000);
SELECT ProductName, Price FROM Products;

CREATE TABLE Teachers (
    TeacherID INT PRIMARY KEY,
    Name VARCHAR(50),
    Subject VARCHAR(50));
INSERT INTO Teachers VALUES
(1, 'Mr. Ahmed', 'Mathematics'),(2, 'Ms. Sara', 'Biology'),(3, 'Mr. Ali', 'Physics'),
(4, 'Ms. Fatima', 'Chemistry'),(5, 'Mr. Hassan', 'English'),(6, 'Ms. Ayesha', 'Computer Science'),
(7, 'Mr. Bilal', 'Statistics'),(8, 'Ms. Zainab', 'Urdu'),(9, 'Mr. Omar', 'Economics'),
(10, 'Ms. Hina', 'Islamiat');
SELECT TeacherID, Name FROM Teachers;


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    TotalAmount DECIMAL(10,2)
);
INSERT INTO Orders VALUES
(1, 'Ali', 5000),(2, 'Sara', 7500),(3, 'Ahmed', 12000),(4, 'Ayesha', 3000),
(5, 'Usman', 15000),(6, 'Hina', 4500),(7, 'Bilal', 9800),(8, 'Zara', 6700),
(9, 'Hamza', 8200),
(10, 'Noor', 11000);
SELECT OrderID, TotalAmount FROM Orders;

