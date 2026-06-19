CREATE TABLE Orders_raw (
    OrderID INT,
    CustomerName VARCHAR(50),
    CustomerCity VARCHAR(50),
    ProductName VARCHAR(50),
    ProductPrice DECIMAL(10,2)
);
INSERT INTO Orders_raw VALUES
(1, 'John', 'NYC', 'Laptop', 800.00),
(1, 'John', 'NYC', 'Mouse', 20.00),
(2, 'Emma', 'LA', 'Phone', 500.00);
SELECT * INTO Orders_01NF FROM Orders_raw;
-- Customers table
CREATE TABLE Customers_2NF (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    CustomerCity VARCHAR(50)
);
INSERT INTO Customers_2NF SELECT DISTINCT OrderID, CustomerName, CustomerCity 
FROM Orders_01NF;

-- OrderDetails table (product info depends on OrderID + ProductName)
CREATE TABLE OrderDetails_02NF (
    OrderID INT,
    ProductName VARCHAR(50),
    ProductPrice DECIMAL(10,2),
    PRIMARY KEY (OrderID, ProductName)
);
INSERT INTO OrderDetails_02NF SELECT OrderID, ProductName, ProductPrice 
FROM Orders_01NF;

-- Products table
CREATE TABLE Products_3NF (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(50),
    ProductPrice DECIMAL(10,2)
);
INSERT INTO Products_3NF (ProductName, ProductPrice)
SELECT DISTINCT ProductName, ProductPrice FROM OrderDetails_02NF;

-- OrderDetails_3NF (references ProductID)
CREATE TABLE OrderDetails_03NF (
    OrderID INT,
    ProductID INT,
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID) REFERENCES Customers_2NF(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products_3NF(ProductID)
);
INSERT INTO OrderDetails_03NF (OrderID, ProductID)
SELECT od.OrderID, p.ProductID
FROM OrderDetails_2NF od
JOIN Products_3NF p ON od.ProductName = p.ProductName AND od.ProductPrice = p.ProductPrice;