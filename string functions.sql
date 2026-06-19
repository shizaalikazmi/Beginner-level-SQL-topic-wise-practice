-- Step-1: Create Table
CREATE TABLE Employees (
    EmpID INT,
    FirstName VARCHAR(30),
    LastName VARCHAR(30),
    Department VARCHAR(30)
);

-- Step-2: Insert Data
INSERT INTO Employees VALUES
(1, 'Ali', 'Khan', 'HR'),
(2, 'Sara', 'Ahmed', 'Finance'),
(3, 'Usman', 'Raza', 'IT'),
(4, 'Ayesha', 'Malik', 'Marketing'),
(5, 'Hamza', 'Iqbal', 'Sales');

Select Upper (FirstName) as UpperName
From Employees;

Select Lower (FirstName) as LowerName
From Employees;

Select FirstName,LEN (FirstName) as NameLength
From Employees;

Select CONCAT (FirstName,' ',LastName) as FullName
From Employees;

Select substring (FirstName,1,4) as ShortName
From Employees;

Select Replace (Department,'IT','Software') as NewDept
From Employees;

Select TRim ('   SQL LAB   ') AS TrimmedText;

