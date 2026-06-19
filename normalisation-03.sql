CREATE TABLE Patients_raw (
    PatientID INT,
    PatientName VARCHAR(50),
    DoctorName VARCHAR(50),
    DoctorSpecialization VARCHAR(50),
    RoomNumber INT
);
INSERT INTO Patients_raw VALUES
(1, 'Mark', 'Dr. Lee', 'Cardio', 101),
(2, 'Anna', 'Dr. Lee', 'Cardio', 102),
(3, 'John', 'Dr. Patel', 'Neuro', 201);

-- Doctors table
CREATE TABLE Doctors_3NF (
    DoctorID INT IDENTITY(1,1) PRIMARY KEY,
    DoctorName VARCHAR(50),
    DoctorSpecialization VARCHAR(50)
);
INSERT INTO Doctors_3NF (DoctorName, DoctorSpecialization)
SELECT DISTINCT DoctorName, DoctorSpecialization FROM Patients_raw;

-- Patients table (3NF)
CREATE TABLE Patients_3NF (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    DoctorID INT,
    RoomNumber INT,
    FOREIGN KEY (DoctorID) REFERENCES Doctors_3NF(DoctorID)
);
INSERT INTO Patients_3NF (PatientID, PatientName, DoctorID, RoomNumber)
SELECT p.PatientID, p.PatientName, d.DoctorID, p.RoomNumber
FROM Patients_raw p
JOIN Doctors_3NF d ON p.DoctorName = d.DoctorName AND p.DoctorSpecialization = d.DoctorSpecialization;
