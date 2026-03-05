CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(100),
    Specialty VARCHAR(100),
    YearsExperience INT CHECK (YearsExperience >= 0)
);


CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Address VARCHAR(200),
    City VARCHAR(100),
    Age INT CHECK (Age > 0),
    Phone VARCHAR(20),
    Email VARCHAR(100),
    MedicareNumber VARCHAR(50),
    PrimaryDoctorID INT NOT NULL,
    
    CONSTRAINT FK_Patient_Doctor
    FOREIGN KEY (PrimaryDoctorID)
    REFERENCES Doctor(DoctorID)
);


CREATE TABLE PharmaceuticalCompany (
    CompanyID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Address VARCHAR(200),
    Phone VARCHAR(20)
);



CREATE TABLE Drug (
    DrugID INT PRIMARY KEY,
    TradeName VARCHAR(100) NOT NULL,
    Strength VARCHAR(50),
    CompanyID INT NOT NULL,

    CONSTRAINT FK_Drug_Company
    FOREIGN KEY (CompanyID)
    REFERENCES PharmaceuticalCompany(CompanyID)
    ON DELETE CASCADE
);

CREATE TABLE Prescription (
    PrescriptionID INT PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    DrugID INT NOT NULL,
    PrescriptionDate DATE,
    Quantity INT CHECK (Quantity > 0),

    CONSTRAINT FK_Prescription_Patient
    FOREIGN KEY (PatientID)
    REFERENCES Patient(PatientID)
    ON DELETE CASCADE,

    CONSTRAINT FK_Prescription_Doctor
    FOREIGN KEY (DoctorID)
    REFERENCES Doctor(DoctorID),

    CONSTRAINT FK_Prescription_Drug
    FOREIGN KEY (DrugID)
    REFERENCES Drug(DrugID)
);


-----------1
SELECT *     
FROM Doctor;

------2
SELECT * 
FROM Patient
ORDER BY Age ASC;

-------3
SELECT * 
FROM Patient
ORDER BY PatientID
OFFSET 4 ROWS
FETCH NEXT 10 ROWS ONLY;

----------4
SELECT TOP 5 * 
FROM Doctor;

----------5
SELECT DISTINCT Address
FROM Patient;
--------6
SELECT *
FROM Patient
WHERE Age = 25;


-----------7
SELECT *
FROM Patient
WHERE Email IS NULL;

----------8
SELECT *
FROM Doctor
WHERE YearsExperience > 5
AND Specialty = 'Cardiology';

------------9
SELECT *
FROM Doctor
WHERE Specialty IN ('Dermatology', 'Oncology');

----------10
SELECT *
FROM Patient
WHERE Age BETWEEN 18 AND 30;

------11
SELECT *
FROM Doctor
WHERE Name LIKE 'Dr.%';

---------12
SELECT 
    Name AS DoctorName,
    Email AS DoctorEmail
FROM Doctor;


-----------13
SELECT PR.*, P.Name
FROM Prescription PR
JOIN Patient P 
ON PR.PatientID = P.PatientID;
---------14
SELECT City, COUNT(*) AS PatientCount
FROM Patient
GROUP BY City;
-------15
SELECT City, COUNT(*) AS PatientCount
FROM Patient
GROUP BY City
HAVING COUNT(*) > 3;
------16
SELECT *
FROM Patient P
WHERE EXISTS (
    SELECT 1
    FROM Prescription PR
    WHERE PR.PatientID = P.PatientID
);


-------17
SELECT Name, 'Doctor' AS Type
FROM Doctor
UNION
SELECT Name, 'Patient' AS Type
FROM Patient

-----18
INSERT INTO Doctor
(DoctorID, Name, Phone, Email, Specialty, YearsExperience)
VALUES
(120, 'Dr. Ahmed', '01', 'ahmed@clinic.com', 'Neurology', 8);

---19
INSERT INTO Patient
(PatientID, Name, Address, City, Age, Phone, Email, MedicareNumber, PrimaryDoctorID)
VALUES
(11, 'Ali Hassan', 'Street 1', 'Cairo', 22, '01011111111', NULL, 'M111', 120),
(12, 'Mona Adel', 'Street 2', 'Giza', 27, '01022222222', 'mona@mail.com', 'M222', 120);


---------20

UPDATE Doctor
SET Phone = '01099999999'
WHERE DoctorID = 120;

----21
UPDATE P
SET P.City = 'Tanta'
FROM Patient P
JOIN Prescription PR ON P.PatientID = PR.PatientID
WHERE PR.DoctorID = 120;

------22
DELETE FROM Patient
WHERE PatientID = 12;


---23
BEGIN TRANSACTION;

INSERT INTO Doctor
(DoctorID, Name, Phone, Email, Specialty, YearsExperience)
VALUES
(130, 'Dr. Khaled', '01088888888', 'khaled@mail.com', 'Cardiology', 12);

INSERT INTO Patient
(PatientID, Name, Address, City, Age, Phone, Email, MedicareNumber, PrimaryDoctorID)
VALUES
(20, 'Mostafa Ali', 'Main St', 'Cairo', 28, '01077777777', NULL, 'M555', 130);

COMMIT;



BEGIN TRANSACTION;

INSERT INTO Doctor
(DoctorID, Name, Phone, Email, Specialty, YearsExperience)
VALUES
(130, 'Dr. Khaled', '01088888888', 'khaled@mail.com', 'Cardiology', 12);

INSERT INTO Patient
(PatientID, Name, Address, City, Age, Phone, Email, MedicareNumber, PrimaryDoctorID)
VALUES
(20, 'Mostafa Ali', 'Main St', 'Cairo', 28, '01077777777', NULL, 'M555', 130);

COMMIT;