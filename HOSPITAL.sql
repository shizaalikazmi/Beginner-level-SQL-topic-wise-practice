CREATE DATABASE HOSPITAL;
USE HOSPITAL;
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    Disease VARCHAR(100),
    City VARCHAR(50),
    AdmissionDate DATE,
    BillAmount DECIMAL(10,2)
);
-- Insert the data
INSERT INTO Patients VALUES
(1, 'Ali Khan', 45, 'Male', 'Diabetes', 'Faisalabad', '2026-02-01', 55000.00),
(2, 'Ayesha Malik', 30, 'Female', 'Dengue', 'Lahore', '2026-02-03', 40000.00),
(3, 'Ahmed Raza', 60, 'Male', 'Heart Disease', 'Karachi', '2026-01-28', 75000.00),
(4, 'Fatima Noor', 25, 'Female', 'Flu', 'Islamabad', '2026-02-05', 12000.00),
(5, 'Usman Ali', 50, 'Male', 'Blood Pressure', 'Multan', '2026-02-02', 65000.00),
(6, 'Zara Sheikh', 35, 'Female', 'Asthma', 'Faisalabad', '2026-02-06', 20000.00),
(7, 'Hassan Mehmood', 40, 'Male', 'Migraine', 'Lahore', '2026-02-04', 15000.00),
(8, 'Sana Iqbal', 28, 'Female', 'Typhoid', 'Karachi', '2026-01-30', 8000.00),
(9, 'Bilal Farooq', 55, 'Male', 'Arthritis', 'Islamabad', '2026-02-07', 90000.00),
(10, 'Hina Javed', 33, 'Female', 'Allergy', 'Multan', '2026-02-08', 25000.00);
SELECT * FROM Patients;
SELECT PatientName, Disease FROM Patients;
SELECT * FROM Patients WHERE City = 'Lahore';
SELECT * FROM Patients WHERE Age > 40;
SELECT * FROM Patients WHERE BillAMOUNT > 50000;
SELECT * FROM Patients WHERE Disease = 'Dengue';
SELECT * FROM Patients WHERE Age BETWEEN 20 AND 50;
SELECT * FROM Patients ORDER BY BillAmount DESC;
SELECT * FROM Patients ORDER BY PatientName ASC;
SELECT * FROM Patients WHERE PatientName LIKE 'A%';
SELECT COUNT(*) AS TotalPatients FROM Patients;
SELECT MAX(BillAmount) AS MaxBillAmount FROM Patients;
SELECT MIN(BillAmount) AS MinBillAmount FROM Patients;
UPDATE Patients SET BillAmount = BillAmount * 1.10;
UPDATE Patients SET City = 'Islamabad' WHERE City = 'Karachi';
DELETE FROM Patients WHERE PatientID = 3;
DELETE FROM Patients WHERE BillAmount < 10000;
SELECT DISTINCT City FROM Patients;
TRUNCATE TABLE Patients;