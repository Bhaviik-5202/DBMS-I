-- =================================
-- CREATE & USE DATABASE
-- =================================
CREATE DATABASE IF NOT EXISTS LAB_14;
USE LAB_14;

-- =================================
-- TABLE CREATION
-- =================================
-- DEPARTMENT Table
CREATE TABLE IF NOT EXISTS DEPARTMENT (
    DID INT PRIMARY KEY,
    DName VARCHAR(50) NOT NULL
);

-- STUDENT_DATA Table
CREATE TABLE IF NOT EXISTS STUDENT_DATA (
    Rno INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    City VARCHAR(50) NOT NULL,
    DID INT,
    FOREIGN KEY (DID) REFERENCES DEPARTMENT(DID)
);

-- ACADEMIC Table
CREATE TABLE IF NOT EXISTS ACADEMIC (
    Rno INT PRIMARY KEY,
    SPI DECIMAL(3,1) NOT NULL,
    BKLOG INT NOT NULL,
    FOREIGN KEY (Rno) REFERENCES STUDENT_DATA(Rno)
);

-- =================================
-- INSERT DATA
-- =================================
-- DEPARTMENT
INSERT INTO DEPARTMENT VALUES
(10, 'Computer'),
(20, 'Electrical'),
(30, 'Mechanical'),
(40, 'Civil');

-- STUDENT_DATA
INSERT INTO STUDENT_DATA VALUES
(101, 'Raju', 'Rajkot', 10),
(102, 'Amit', 'Ahmedabad', 20),
(103, 'Sanjay', 'Baroda', 40),
(104, 'Neha', 'Rajkot', 20),
(105, 'Meera', 'Ahmedabad', 30),
(106, 'Mahesh', 'Baroda', 10);

-- ACADEMIC
INSERT INTO ACADEMIC VALUES
(101, 8.8, 0),
(102, 9.2, 2),
(103, 7.6, 1),
(104, 8.2, 4),
(105, 7.0, 2),
(106, 8.9, 3);

-- =================================
-- PART - A: SUBQUERIES
-- =================================
-- 1. Display details of students who are from computer department
SELECT sd.* 
FROM STUDENT_DATA sd
JOIN DEPARTMENT d ON sd.DID = d.DID
WHERE d.DName = 'Computer';

-- 2. Display name of students whose SPI is more than 8
SELECT sd.Name
FROM STUDENT_DATA sd
JOIN ACADEMIC a ON sd.Rno = a.Rno
WHERE a.SPI > 8;

-- 3. Display details of students of computer department who belongs to Rajkot city
SELECT sd.* 
FROM STUDENT_DATA sd
JOIN DEPARTMENT d ON sd.DID = d.DID
WHERE d.DName = 'Computer' AND sd.City = 'Rajkot';

-- 4. Find total number of students of electrical department
SELECT COUNT(*) AS TotalStudents
FROM STUDENT_DATA sd
JOIN DEPARTMENT d ON sd.DID = d.DID
WHERE d.DName = 'Electrical';

-- 5. Display name of student who is having maximum SPI
SELECT sd.Name
FROM STUDENT_DATA sd
JOIN ACADEMIC a ON sd.Rno = a.Rno
WHERE a.SPI = (SELECT MAX(SPI) FROM ACADEMIC);

-- 6. Display details of students having more than 1 backlog
SELECT sd.*, a.BKLOG
FROM STUDENT_DATA sd
JOIN ACADEMIC a ON sd.Rno = a.Rno
WHERE a.BKLOG > 1;

-- =================================
-- PART - B: SUBQUERIES (CONTINUED)
-- =================================
-- 1. Display name of students who are either from computer department or from mechanical department
SELECT sd.Name
FROM STUDENT_DATA sd
JOIN DEPARTMENT d ON sd.DID = d.DID
WHERE d.DName = 'Computer' OR d.DName = 'Mechanical';

-- 2. Display name of students who are in same department as student with Rno 102
SELECT sd.Name
FROM STUDENT_DATA sd
WHERE sd.DID = (SELECT DID FROM STUDENT_DATA WHERE Rno = 102)
AND sd.Rno != 102;

-- =================================
-- PART - C: ADVANCED SUBQUERIES
-- =================================
-- 1. Display name of students whose SPI is more than 9 and who is from electrical department
SELECT sd.Name
FROM STUDENT_DATA sd
JOIN DEPARTMENT d ON sd.DID = d.DID
JOIN ACADEMIC a ON sd.Rno = a.Rno
WHERE a.SPI > 9 AND d.DName = 'Electrical';

-- 2. Display name of student who is having second highest SPI
SELECT sd.Name
FROM STUDENT_DATA sd
JOIN ACADEMIC a ON sd.Rno = a.Rno
WHERE a.SPI = (
    SELECT MAX(SPI) 
    FROM ACADEMIC 
    WHERE SPI < (SELECT MAX(SPI) FROM ACADEMIC)
);

-- 3. Display city names whose students SPI is 9.2
SELECT sd.City
FROM STUDENT_DATA sd
JOIN ACADEMIC a ON sd.Rno = a.Rno
WHERE a.SPI = 9.2;

-- 4. Find the names of students who have more than the average number of backlogs across all students
SELECT sd.Name
FROM STUDENT_DATA sd
JOIN ACADEMIC a ON sd.Rno = a.Rno
WHERE a.BKLOG > (SELECT AVG(BKLOG) FROM ACADEMIC);

-- 5. Display the names of students who are in the same department as the student with the highest SPI
SELECT sd.Name
FROM STUDENT_DATA sd
WHERE sd.DID = (
    SELECT sd2.DID
    FROM STUDENT_DATA sd2
    JOIN ACADEMIC a ON sd2.Rno = a.Rno
    WHERE a.SPI = (SELECT MAX(SPI) FROM ACADEMIC)
);

-- =================================
-- SET OPERATORS - PART A
-- =================================
-- Create COMPUTER and ELECTRICAL tables
CREATE TABLE IF NOT EXISTS COMPUTER (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS ELECTRICAL (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL
);

-- Insert data
INSERT INTO COMPUTER VALUES
(101, 'Ajay'),
(109, 'Haresh'),
(115, 'Manish');

INSERT INTO ELECTRICAL VALUES
(105, 'Ajay'),
(107, 'Mahesh'),
(115, 'Manish');

-- 1. Display name of students who is either in Computer or in Electrical (UNION)
SELECT Name FROM COMPUTER
UNION
SELECT Name FROM ELECTRICAL;

-- 2. Display name of students who is either in Computer or in Electrical including duplicate data (UNION ALL)
SELECT Name FROM COMPUTER
UNION ALL
SELECT Name FROM ELECTRICAL;

-- 3. Display name of students who is in both Computer and Electrical (INTERSECT using IN)
SELECT Name FROM COMPUTER
WHERE Name IN (SELECT Name FROM ELECTRICAL);

-- 4. Display name of students who are in Computer but not in Electrical (EXCEPT using NOT IN)
SELECT Name FROM COMPUTER
WHERE Name NOT IN (SELECT Name FROM ELECTRICAL);

-- 5. Display name of students who are in Electrical but not in Computer (EXCEPT using NOT IN)
SELECT Name FROM ELECTRICAL
WHERE Name NOT IN (SELECT Name FROM COMPUTER);

-- 6. Display all the details of students who are either in Computer or in Electrical (UNION)
SELECT * FROM COMPUTER
UNION
SELECT * FROM ELECTRICAL;

-- 7. Display all the details of students who are in both Computer and Electrical (INTERSECT using INNER JOIN)
SELECT c.* 
FROM COMPUTER c
INNER JOIN ELECTRICAL e ON c.Name = e.Name;

-- =================================
-- SET OPERATORS - PART B
-- =================================
-- Create EMP_DATA and CUSTOMER tables
CREATE TABLE IF NOT EXISTS EMP_DATA (
    FID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS CUSTOMER (
    CID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL
);

-- Insert data
INSERT INTO EMP_DATA VALUES
(1, 'Ajay'),
(9, 'Haresh'),
(5, 'Manish');

INSERT INTO CUSTOMER VALUES
(5, 'Ajay'),
(7, 'Mahesh'),
(5, 'Manish');

-- 1. Display name of persons who is either Employee or Customer (UNION)
SELECT Name FROM EMP_DATA
UNION
SELECT Name FROM CUSTOMER;

-- 2. Display name of persons who is either Employee or Customer including duplicate data (UNION ALL)
SELECT Name FROM EMP_DATA
UNION ALL
SELECT Name FROM CUSTOMER;

-- 3. Display name of persons who is both Employee as well as Customer (INTERSECT using IN)
SELECT Name FROM EMP_DATA
WHERE Name IN (SELECT Name FROM CUSTOMER);

-- 4. Display name of persons who are Employee but not Customer (EXCEPT using NOT IN)
SELECT Name FROM EMP_DATA
WHERE Name NOT IN (SELECT Name FROM CUSTOMER);

-- 5. Display name of persons who are Customer but not Employee (EXCEPT using NOT IN)
SELECT Name FROM CUSTOMER
WHERE Name NOT IN (SELECT Name FROM EMP_DATA);

-- =================================
-- SET OPERATORS - PART C
-- =================================
-- 1. Perform all the queries of Part-B but display ID and Name columns instead of Name only

-- 1. Display ID and name of persons who is either Employee or Customer
SELECT FID AS ID, Name FROM EMP_DATA
UNION
SELECT CID AS ID, Name FROM CUSTOMER;

-- 2. Display ID and name of persons who is either Employee or Customer including duplicate data
SELECT FID AS ID, Name FROM EMP_DATA
UNION ALL
SELECT CID AS ID, Name FROM CUSTOMER;

-- 3. Display ID and name of persons who is both Employee as well as Customer
SELECT FID AS ID, Name FROM EMP_DATA
WHERE Name IN (SELECT Name FROM CUSTOMER);

-- 4. Display ID and name of persons who are Employee but not Customer
SELECT FID AS ID, Name FROM EMP_DATA
WHERE Name NOT IN (SELECT Name FROM CUSTOMER);

-- 5. Display ID and name of persons who are Customer but not Employee
SELECT CID AS ID, Name FROM CUSTOMER
WHERE Name NOT IN (SELECT Name FROM EMP_DATA);