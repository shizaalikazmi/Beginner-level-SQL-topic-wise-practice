-- Create Table
CREATE TABLE Sales (
    SaleID INT,
    SalesPerson VARCHAR(50),
    Region VARCHAR(30),
    Amount DECIMAL(10,2)
);

-- Step-2: Insert Data
INSERT INTO Sales VALUES
(1, 'Ali', 'North', 50000),
(2, 'Sara', 'South', 65000),
(3, 'Usman', 'East', 45000),
(4, 'Ayesha', 'West', 70000),
(5, 'Hamza', 'North', 55000);

-- COUNT() — Count Records
SELECT COUNT(*) AS TotalSales
FROM Sales;

-- SUM() — Total Sum
SELECT SUM(Amount) AS TotalAmount
FROM Sales;

-- AVG() — Average Value
SELECT AVG(Amount) AS AverageSales
FROM Sales;

-- MAX() — Highest Value
SELECT MAX(Amount) AS HighestSale
FROM Sales;

-- MIN() — Lowest Value
SELECT MIN(Amount) AS LowestSale
FROM Sales;

-- GROUP BY — Group Records
SELECT Region, SUM(Amount) AS RegionalSales
FROM Sales
GROUP BY Region;

-- HAVING — Filter Groups
SELECT Region, AVG(Amount) AS AverageSales
FROM Sales
GROUP BY Region
HAVING AVG(Amount) > 50000;
