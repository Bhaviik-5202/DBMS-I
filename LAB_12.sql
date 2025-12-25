-- =================================
-- CREATE & USE DATABASE
-- =================================
CREATE DATABASE LAB_12;
USE LAB_12;

-- =================================
-- TABLE CREATION
-- =================================
-- Department Table
CREATE TABLE Dept (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL,
    DepartmentCode VARCHAR(50) NOT NULL,
    Location VARCHAR(50) NOT NULL
);

-- Person Table
CREATE TABLE Person (
    PersonID INT PRIMARY KEY,
    PersonName VARCHAR(100) NOT NULL,
    DepartmentID INT NULL,
    Salary DECIMAL(8,2) NOT NULL,
    JoiningDate DATE NOT NULL,
    City VARCHAR(100) NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Dept(DepartmentID)
);

-- =================================
-- INSERT DATA
-- =================================
-- Dept
INSERT INTO Dept VALUES
(1,'Admin','Adm','A-Block'),
(2,'Computer','CE','C-Block'),
(3,'Civil','CI','G-Block'),
(4,'Electrical','EE','E-Block'),
(5,'Mechanical','ME','B-Block');

-- Person
INSERT INTO Person VALUES
(101,'Rahul Tripathi',2,56000,'2000-01-01','Rajkot'),
(102,'Hardik Pandya',3,18000,'2001-09-25','Ahmedabad'),
(103,'Bhavin Kanani',4,25000,'2000-05-14','Baroda'),
(104,'Bhoomi Vaishnav',1,39000,'2005-02-08','Rajkot'),
(105,'Rohit Topiya',2,17000,'2001-07-23','Jamnagar'),
(106,'Priya Menpara',NULL,9000,'2000-10-18','Ahmedabad'),
(107,'Neha Sharma',2,34000,'2002-12-25','Rajkot'),
(108,'Nayan Goswami',3,25000,'2001-07-01','Rajkot'),
(109,'Mehul Bhundiya',4,13500,'2005-01-09','Baroda'),
(110,'Mohit Maru',5,14000,'2000-05-25','Jamnagar');

-- =================================
-- PART – A : COMPLEX JOINS
-- =================================
-- Q1: CROSS JOIN
SELECT * FROM Person CROSS JOIN Dept;

-- Q2: Person with department name
SELECT p.PersonID, p.PersonName, d.DepartmentName
FROM Person p
LEFT JOIN Dept d ON p.DepartmentID = d.DepartmentID;

-- Q3: Person with department name & code
SELECT p.PersonName, d.DepartmentName, d.DepartmentCode
FROM Person p
LEFT JOIN Dept d ON p.DepartmentID = d.DepartmentID;

-- Q4: Person with department code & location
SELECT p.PersonName, d.DepartmentCode, d.Location
FROM Person p
LEFT JOIN Dept d ON p.DepartmentID = d.DepartmentID;

-- Q5: Person in Mechanical department
SELECT p.*
FROM Person p
JOIN Dept d ON p.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mechanical';

-- Q6: Person in Ahmedabad with department code & salary
SELECT p.PersonName, d.DepartmentCode, p.Salary
FROM Person p
LEFT JOIN Dept d ON p.DepartmentID = d.DepartmentID
WHERE p.City = 'Ahmedabad';

-- Q7: Person whose department is in C-Block
SELECT p.PersonName
FROM Person p
JOIN Dept d ON p.DepartmentID = d.DepartmentID
WHERE d.Location = 'C-Block';

-- Q8: Person name, salary & department from Jamnagar
SELECT p.PersonName, p.Salary, d.DepartmentName
FROM Person p
LEFT JOIN Dept d ON p.DepartmentID = d.DepartmentID
WHERE p.City = 'Jamnagar';

-- Q9: Persons who joined Civil after 01-Aug-2001
SELECT p.*
FROM Person p
JOIN Dept d ON p.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Civil'
  AND p.JoiningDate > '2001-08-01';

-- Q10: Persons with joining date difference > 365 days
SELECT p.PersonName, d.DepartmentName, p.JoiningDate,
       DATEDIFF(CURDATE(), p.JoiningDate) AS DaysSinceJoining
FROM Person p
LEFT JOIN Dept d ON p.DepartmentID = d.DepartmentID
WHERE DATEDIFF(CURDATE(), p.JoiningDate) > 365;

-- Q11: Department-wise person count
SELECT d.DepartmentName, COUNT(p.PersonID) AS PersonCount
FROM Dept d
LEFT JOIN Person p ON d.DepartmentID = p.DepartmentID
GROUP BY d.DepartmentName;

-- Q12: Department-wise max & min salary
SELECT d.DepartmentName,
       MAX(p.Salary) AS MaxSalary,
       MIN(p.Salary) AS MinSalary
FROM Dept d
LEFT JOIN Person p ON d.DepartmentID = p.DepartmentID
GROUP BY d.DepartmentName;

-- Q13: City-wise total, avg, max & min salary
SELECT p.City,
       SUM(p.Salary) AS TotalSalary,
       AVG(p.Salary) AS AvgSalary,
       MAX(p.Salary) AS MaxSalary,
       MIN(p.Salary) AS MinSalary
FROM Person p
GROUP BY p.City;

-- Q14: Average salary in Ahmedabad
SELECT AVG(Salary) AS AvgSalary_Ahmedabad
FROM Person
WHERE City = 'Ahmedabad';

-- Q15: "<PersonName> lives in <City> and works in <DepartmentName> Department."
SELECT CONCAT(p.PersonName,' lives in ',p.City,' and works in ',
       COALESCE(d.DepartmentName,'(No Department)'),' Department.') AS Info
FROM Person p
LEFT JOIN Dept d ON p.DepartmentID = d.DepartmentID;

-- =================================
-- PART – B : EXTRA QUERIES
-- =================================
-- B1: "<PersonName> earns <Salary> from <DepartmentName> department monthly."
SELECT CONCAT(p.PersonName,' earns ',p.Salary,
              ' from ',COALESCE(d.DepartmentName,'(No Department)'),
              ' department monthly.') AS Detail
FROM Person p
LEFT JOIN Dept d ON p.DepartmentID = d.DepartmentID;

-- B2: City & Department-wise total, avg & max salary
SELECT p.City, d.DepartmentName,
       SUM(p.Salary) AS TotalSalary,
       AVG(p.Salary) AS AvgSalary,
       MAX(p.Salary) AS MaxSalary
FROM Person p
LEFT JOIN Dept d ON p.DepartmentID = d.DepartmentID
GROUP BY p.City, d.DepartmentName
ORDER BY p.City;

-- B3: Persons without any department
SELECT *
FROM Person
WHERE DepartmentID IS NULL;

-- Q14: Average salary in Ahmedabad
SELECT AVG(Salary) AS AvgSalary_Ahmedabad
FROM Person
WHERE City = 'Ahmedabad';

-- Q15: Person lives in city & works in department (single column)
SELECT CONCAT(p.PersonName,' lives in ',p.City,' and works in ',
       COALESCE(d.DepartmentName,'(No Department)'),' Department.') AS Info
FROM Person p
LEFT JOIN Dept d ON p.DepartmentID = d.DepartmentID;

-- =================================
-- PART – B : EXTRA QUERIES
-- =================================
-- B1: Person earns salary from department (single column)
SELECT CONCAT(p.PersonName,' earns ',p.Salary,
              ' from ',COALESCE(d.DepartmentName,'(No Department)'),
              ' department monthly.') AS Detail
FROM Person p
LEFT JOIN Dept d ON p.DepartmentID = d.DepartmentID;

-- B2: City & Department wise total, avg & max salaries
SELECT p.City, d.DepartmentName,
       SUM(p.Salary) AS TotalSalary,
       AVG(p.Salary) AS AvgSalary,
       MAX(p.Salary) AS MaxSalary
FROM Person p
LEFT JOIN Dept d ON p.DepartmentID = d.DepartmentID
GROUP BY p.City, d.DepartmentName
ORDER BY p.City;

-- B3: Persons without any department
SELECT *
FROM Person
WHERE DepartmentID IS NULL;

-- B4: Departments whose total salary exceeds 100000
SELECT d.DepartmentName, SUM(p.Salary) AS TotalSalary
FROM Dept d
JOIN Person p ON d.DepartmentID = p.DepartmentID
GROUP BY d.DepartmentName
HAVING SUM(p.Salary) > 100000;

-- =================================
-- PART – C : DEPARTMENT ANALYSIS
-- =================================
-- C1: Departments with no person
SELECT d.DepartmentName
FROM Dept d
LEFT JOIN Person p ON d.DepartmentID = p.DepartmentID
WHERE p.PersonID IS NULL;

-- C2: Departments with more than two persons
SELECT d.DepartmentName, COUNT(p.PersonID) AS PersonCount
FROM Dept d
JOIN Person p ON d.DepartmentID = p.DepartmentID
GROUP BY d.DepartmentName
HAVING COUNT(p.PersonID) > 2;

-- C3: Give 10% increment to Computer department employees
UPDATE Person p
JOIN Dept d ON p.DepartmentID = d.DepartmentID
SET p.Salary = p.Salary * 1.10
WHERE d.DepartmentName = 'Computer';

-- Verify updated salaries for Computer department
SELECT p.PersonName, p.Salary, d.DepartmentName
FROM Person p
JOIN Dept d ON p.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer';