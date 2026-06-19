CREATE DATABASE studentDB;
USE  studentDB;
CREATE TABLE stdinfo(ID INT PRIMARY KEY,StdName VARCHAR (25),
Age INT,Gender VARCHAR (10),City VARCHAR(25), Email VARCHAR (30));
SELECT * FROM stdinfo;
ALTER TABLE stdinfo
ADD Telephone VARCHAR (15);
ALTER TABLE stdinfo 
ALTER COLUMN Age SMALLINT;
EXEC SP_RENAME 'stdinfo' , 'collegeinfo';
EXEC SP_RENAME 'collegeinfo.Age','StdAge','COLUMN';
INSERT INTO collegeinfo (ID,StdName,StdAge,Gender,City,Email)VALUES
(001,'Shiza',20,'FEMALE','FSD','shizaali@gmail.com'),
(002,'Faiza',27,'FEMALE','LHR','faizaahamad@gmail.com'),
(003,'Asif',18,'MALE','ISB','asifshah@gmail.com');
SELECT * FROM collegeinfo;
TRUNCATE TABLE collegeinfo;
DROP TABLE collegeinfo;