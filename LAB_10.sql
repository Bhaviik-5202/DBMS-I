-- Create Database
CREATE DATABASE LAB_10;
USE LAB_10;

-- Create Table
CREATE TABLE STUDENT_INFO (
    RNo INT PRIMARY KEY,
    Name VARCHAR(50),
    Branch VARCHAR(10),
    SPI DECIMAL(4,2),
    Bklog INT
);

INSERT INTO STUDENT_INFO VALUES
(101, 'Raju', 'CE', 8.80, 0),
(102, 'Amit', 'CE', 2.20, 3),
(103, 'Sanjay', 'ME', 1.50, 6),
(104, 'Neha', 'EC', 7.65, 1),
(105, 'Meera', 'EC', 5.52, 2),
(106, 'Mahesh', 'EC', 4.50, 3);

-- =========================
-- Part A – Views
-- =========================

-- 1. View with all columns
CREATE VIEW Personal AS
SELECT * FROM STUDENT_INFO;

-- 2. View with Name, Branch, SPI
CREATE VIEW Student_Details AS
SELECT Name, Branch, SPI FROM STUDENT_INFO;

-- 3. View with RNo, Name, Branch
CREATE VIEW AcademicData AS
SELECT RNo, Name, Branch FROM STUDENT_INFO;

-- 4. View for students with backlog more than 2
CREATE VIEW Student_bklog AS
SELECT * FROM STUDENT_INFO
WHERE Bklog > 2;

-- 5. View for students whose Name has 4 letters
CREATE VIEW Student_Pattern AS
SELECT RNo, Name, Branch
FROM STUDENT_INFO
WHERE LEN(Name) = 4;

-- 6. Insert into AcademicData view
INSERT INTO AcademicData (RNo, Name, Branch)
VALUES (107, 'Meet', 'ME');

-- 7. Update Amit's branch from CE to ME
UPDATE Student_Details
SET Branch = 'ME'
WHERE Name = 'Amit';

-- 8. Delete student whose RNo is 104
DELETE FROM AcademicData
WHERE RNo = 104;

-- 9. View for Name starting with M & ending with a, SPI > 6, backlog < 2
CREATE VIEW Student_Cond AS
SELECT * FROM STUDENT_INFO
WHERE Name LIKE 'M%a'
  AND SPI > 6
  AND Bklog < 2;

-- 10. View for students whose Name contains 'vowel'
CREATE VIEW Student_Vowel AS
SELECT * FROM STUDENT_INFO
WHERE Name LIKE '%a%'
   OR Name LIKE '%e%'
   OR Name LIKE '%i%'
   OR Name LIKE '%o%'
   OR Name LIKE '%u%';

-- =========================
-- Part B
-- =========================

-- 1. View with students having SPI > 8.5
CREATE VIEW SPI_Above_85 AS
SELECT * FROM STUDENT_INFO
WHERE SPI > 8.5;

-- 2. View with students having 0 backlog
CREATE VIEW No_Backlog AS
SELECT * FROM STUDENT_INFO
WHERE Bklog = 0;

-- 3. View with only CE branch data
CREATE VIEW ComputerView AS
SELECT * FROM STUDENT_INFO
WHERE Branch = 'CE';

-- =========================
-- Part C
-- =========================

-- 1. View Result_EC with students from EC having SPI < 5
CREATE VIEW Result_EC AS
SELECT Name, SPI
FROM STUDENT_INFO
WHERE Branch = 'EC'
  AND SPI < 5;

-- 2. Update Mahesh's SPI to 4.90 in Result_EC view
UPDATE Result_EC
SET SPI = 4.90
WHERE Name = 'Mahesh';

-- 3. View Stu_Bklog with Name starting with 'M' and backlog > 5
CREATE VIEW Stu_Bklog AS
SELECT RNo, Name, Bklog
FROM STUDENT_INFO
WHERE Name LIKE 'M%'
  AND Bklog > 5;

-- 4. Drop ComputerView
DROP VIEW ComputerView;
