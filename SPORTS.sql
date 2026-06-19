CREATE DATABASE SPORTS;
USE SPORTS;
CREATE TABLE memberss (
    MemberID INT PRIMARY KEY,
    MemberName VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    Sport VARCHAR(50),
    MembershipFee DECIMAL(10,2),
    City VARCHAR(50)
);
INSERT INTO memberss VALUES (1, 'Ali Khan', 'Male', 25, 'Tennis', 8800.00, 'Lahore');
INSERT INTO memberss VALUES (2, 'Ayesha Maq', 'Male', 22, 'Tennis', 8800.00, 'Karachi');
INSERT INTO memberss VALUES (3, 'Ayesha Maq', 'Female', 30, 'Cricket', 12000.00, 'Islamabad');
INSERT INTO memberss VALUES (4, 'Fatima Noor', 'Female', 28, 'Football', 15000.00, 'Multan');
INSERT INTO memberss VALUES (5, 'Sara Iqbal', 'Female', 26, 'Badminton', 8000.00, 'Karachi');
INSERT INTO memberss VALUES (6, 'Uzma Ali', 'Female', 24, 'Tennis', 9350.00, 'Faisalabad');
INSERT INTO memberss VALUES (7, 'Ahmed Raza', 'Male', 29, 'Football', 14000.00, 'Islamabad');
INSERT INTO memberss VALUES (9, 'Bilal Noor', 'Male', 26, 'Tennis', 13200.00, 'Islamabad');
INSERT INTO memberss VALUES (10, 'Hassan Mehmood', 'Female', 25, 'Football', 15000.00, 'Faisalabad');
INSERT INTO memberss VALUES (11, 'Shehza', 'Male', 23, 'Football', 14000.00, 'Islamabad');
SELECT * FROM memberss WHERE MemberName LIKE 'A%';
SELECT * FROM memberss WHERE MembershipFee BETWEEN 8000 AND 13000;
SELECT * FROM memberss ORDER BY Age DESC;
SELECT Sport, COUNT(*) as Count FROM memberss GROUP BY Sport;
SELECT MAX(MembershipFee) as MaxFee, MIN(MembershipFee) as MinFee FROM memberss;
SELECT SUM(MembershipFee) as TotalFee FROM memberss;
SELECT AVG(MembershipFee) as AvgFee FROM memberss;
SELECT DISTINCT City FROM memberss;
UPDATE memberss SET MembershipFee = MembershipFee * 1.1 WHERE Sport = 'Tennis';
DELETE FROM memberss WHERE MembershipFee < 8000;
select * FROM memberss;
