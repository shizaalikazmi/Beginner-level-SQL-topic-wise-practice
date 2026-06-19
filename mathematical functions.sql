create table products(
proID int,
proName varchar (50),
price decimal (10,2),
discount decimal (10,2),
quantity int);

insert into products (proID,proName,price,discount,quantity) values 
(1,'laptop',8500.750,1200.5,5),
(2,'mouse',1500.40,100.25,20),
(3,'keyboard',3200.99,150.90,15),
(4,'printer',45000.98,2800.75,7),
(5,'scanner',28000.54,1800.60,4);

SELECT proName, ABS(price) AS AbsolutePrice
FROM products;

SELECT proName, ceiling(price) AS RoundedUp
FROM products;

SELECT proName, floor (price) AS RoundedDown
FROM products;

SELECT proName,Round(price,1) AS RoundedPrice
FROM products;

SELECT proName, Power (quantity,2) AS SquareQuantity
FROM products;

SELECT proName, SQRT (quantity) AS SquareRoot
FROM products;
