Create database employee;
use employee;
Select * from empinfo;
create table empinfo
(ID int primary key , Name varchar(50),
Department varchar (50), Salary decimal (8,2),
City varchar (20), Experience int);
Insert into empinfo(ID,Name,Department,Salary,City,Experience)
VALUES(123,'Ali','Student Affairs',150000,'ISB',4),(124,'Saad','HR',50000,'LHR',2);
Select Name , Salary from empinfo;
Select * from empinfo
Where Salary>=50000;
select * from empinfo
where city = 'LHR' AND Experience=2;
Select * From empinfo
ORDER BY Salary ASC;
SELECT * FROM empinfo
ORDER BY Experience DESC;
UPDATE empinfo
SET Salary=65000
WHERE ID=2;
UPDATE empinfo
SET Salary = Salary+5000;
UPDATE empinfo
SET Department='MARKETING'
WHERE Name='SAAD';
DELETE from empinfo
where ID=4;
SELECT * FROM empinfo
WHERE Name LIKE 'A%';
SELECT * FROM empinfo
WHERE Name LIKE '%D';
SELECT * FROM empinfo
WHERE Name LIKE '%A%';
SELECT * FROM empinfo
WHERE Salary BETWEEN 50000 AND 75000;
SELECT COUNT (*) FROM empinfo;
SELECT MAX (Salary) FROM empinfo;  
SELECT MIN (Salary) FROM empinfo;
SELECT SUM (Salary) FROM empinfo;
SELECT AVG (Salary) FROM empinfo;
SELECT DISTINCT Department FROM empinfo;