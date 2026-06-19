CREATE TABLE EmpProj_raw (
    EmpID INT,
    EmpName VARCHAR(50),
    ProjectID INT,
    ProjectName VARCHAR(50),
    DepartmentName VARCHAR(50)
);
INSERT INTO EmpProj_raw VALUES
(1, 'Alice', 101, 'Alpha', 'IT'),
(1, 'Alice', 102, 'Beta', 'HR'),
(2, 'Bob',   101, 'Alpha', 'IT');
SELECT * INTO EmpProj_1NF FROM EmpProj_raw;
-- Employees table
CREATE TABLE Employees_2NF (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50)
);
INSERT INTO Employees_2NF SELECT DISTINCT EmpID, EmpName FROM EmpProj_1NF;
-- Projects table
CREATE TABLE Projects_2NF (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(50),
    DepartmentName VARCHAR(50)
);
INSERT INTO Projects_2NF SELECT DISTINCT ProjectID, ProjectName, DepartmentName FROM EmpProj_1NF;
-- Assignment table
CREATE TABLE Assignment_2NF (
    EmpID INT,
    ProjectID INT,
    PRIMARY KEY (EmpID, ProjectID)
);
INSERT INTO Assignment_2NF SELECT DISTINCT EmpID, ProjectID FROM EmpProj_1NF;
-- Departments table
CREATE TABLE Departments_3NF (
    DeptID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName VARCHAR(50)
);
INSERT INTO Departments_3NF (DepartmentName)
SELECT DISTINCT DepartmentName FROM Projects_2NF;
-- Projects_3NF
CREATE TABLE Projects_3NF (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(50),
    DeptID INT FOREIGN KEY REFERENCES Departments_3NF(DeptID)
);
INSERT INTO Projects_3NF (ProjectID, ProjectName, DeptID)
SELECT p.ProjectID, p.ProjectName, d.DeptID
FROM Projects_2NF p
JOIN Departments_3NF d ON p.DepartmentName = d.DepartmentName;
