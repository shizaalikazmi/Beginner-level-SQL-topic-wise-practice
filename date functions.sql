-- Step-1: Create Table
CREATE TABLE orderss (
    OrderID INT,
    CustomerName VARCHAR(50),
    OrderDate DATE,
    DeliveryDate DATE
);

-- Step-2: Insert Data
INSERT INTO orderss VALUES
(1, 'Ali', '2026-05-01', '2026-05-05'),
(2, 'Sara', '2026-05-03', '2026-05-08'),
(3, 'Usman', '2026-05-06', '2026-05-10'),
(4, 'Ayesha', '2026-05-08', '2026-05-12'),
(5, 'Hamza', '2026-05-10', '2026-05-15');

-- Get Current Date
SELECT GETDATE() AS CurrentDate;

-- YEAR() — Extract Year
SELECT CustomerName, YEAR(OrderDate) AS OrderYear 
FROM orderss;

-- MONTH() — Extract Month
SELECT CustomerName, MONTH(OrderDate) AS OrderMonth 
FROM orderss;

-- DAY() — Extract Day
SELECT CustomerName, DAY(OrderDate) AS OrderDay 
FROM orderss;

-- Format() - Format Date
select format (OrderDate , 'dd/MM/yyyy') as FormattedDate
From orderss;

