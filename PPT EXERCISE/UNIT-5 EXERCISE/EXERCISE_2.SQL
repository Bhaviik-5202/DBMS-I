CREATE DATABASE EXERCISE_2;
USE EXERCISE_2;

CREATE TABLE PERSON (
    PersonID INT,
    PersonName VARCHAR(50),
    DepartmentID INT,
    Salary INT,
    JoiningDate DATE,
    City VARCHAR(50)
);
INSERT INTO PERSON 
(PersonID, PersonName, DepartmentID, Salary, JoiningDate, City) 
VALUES
(101, 'Rahul Tripathi', 2, 56000, '2000-01-01', 'Rajkot'),
(102, 'Hardik Pandya', 3, 18000, '2001-09-25', 'Ahmedabad'),
(103, 'Bhavin Kanani', 4, 25000, '2005-05-14', 'Baroda'),
(104, 'Bhoomi Vaishnav', 1, 39000, '2005-02-08', 'Rajkot'),
(105, 'Rohit Topiya', 2, 17000, '2001-07-23', 'Jamnagar'),
(106, 'Priya Menpara', NULL, 9000, '2020-10-18', 'Ahmedabad'),
(107, 'Neha Sharma', 2, 34000, '2002-12-25', 'Rajkot'),
(108, 'Nayan Goswami', 2, 25000, '2001-07-01', 'Rajkot'),
(109, 'Mehul Bhundiya', 4, 13500, '2005-01-09', 'Baroda'),
(110, 'Mohit Maru', 5, 14000, '2000-05-25', 'Jamnagar');
SELECT * FROM PERSON;

CREATE TABLE DEPT (
    DepartmentID INT,
    DepartmentName VARCHAR(50),
    DepartmentCode VARCHAR(10),
    Location VARCHAR(50)
);
INSERT INTO DEPT 
(DepartmentID, DepartmentName, DepartmentCode, Location)
VALUES
(1, 'Admin', 'Adm', 'A-Block'),
(2, 'Computer', 'CE', 'C-Block'),
(3, 'Civil', 'CI', 'G-Block'),
(4, 'Electrical', 'EE', 'E-Block'),
(5, 'Mechanical', 'ME', 'B-Block');
SELECT * FROM DEPT;


-- 1. Display person name and their dept name.
SELECT PERSON.PersonName, DEPT.DepartmentName
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID;

-- 2. Display person's department location.
SELECT PERSON.PersonName, DEPT.Location
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID;

-- 3. Display Person's name, Dept name, salary and city.
SELECT PERSON.PersonName, DEPT.DepartmentName, PERSON.Salary, PERSON.City
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID;

-- 4. Display person name, salary and dept code.
SELECT PERSON.PersonName, PERSON.Salary, DEPT.DepartmentCode
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID;

-- 5. Display personID, name, joining date and deptname.
SELECT PERSON.PersonID, PERSON.PersonName, PERSON.JoiningDate, DEPT.DepartmentName
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID;

-- 6. Display person name and dept who belongs to Rajkot
SELECT PERSON.PersonName, DEPT.DepartmentName
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE PERSON.CITY = 'RAJKOT';

-- 7. Display person name who is sitting in 'C-Block'
SELECT PERSON.PersonName, DEPT.Location
FROM PERSON
INNER JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE DEPT.Location = 'C-Block';

-- 8. Display person name, dept whose salary is more then 20000
SELECT PERSON.PersonName, DEPT.DepartmentName, PERSON.Salary
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE PERSON.Salary > 20000;

-- 9. Display person name, dept code who does not belongs to Baroda
SELECT PERSON.PersonName, DEPT.DepartmentCode
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE PERSON.City != 'BARODA';

-- 10. Display person name who works in computer department.
SELECT PERSON.PersonName, DEPT.DepartmentName
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE DEPT.DepartmentName = 'COMPUTER';

-- 11. person's name of the person who joined the Civil department after 1-Aug-2001
SELECT PERSON.PersonName
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE DEPT.DepartmentName = 'CIVIL' AND PERSON.JoiningDate > '2001-08-01';

-- 12. Display person's name whose name starts from 'B' in Electrical department.
SELECT PERSON.PersonName
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE PERSON.PersonName LIKE 'B%' AND DEPT.DepartmentName = 'Electrical';

-- 13. Display person's name and dept who lives in Ahmedabad and salary less than 20000
SELECT PERSON.PersonName, DEPT.DepartmentName
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE PERSON.City = 'AHMEDABAD' AND PERSON.Salary < 20000;
-- 14. Display person's name whose personID is less than 105 and deptcode is 'CI'
SELECT PERSON.PersonName
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE PERSON.PersonID < 105 AND DEPT.DepartmentCode = 'CI';

-- 15. Display person's name who belongs to Computer or Civil Dept
SELECT PERSON.PersonName
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE DEPT.DepartmentName IN ('COMPUTER', 'CIVIL');

-- 16. Display average salary of computer department.
SELECT
    AVG(PERSON.Salary) AS AVG_SAL
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE DEPT.DepartmentName = 'COMPUTER';

-- 17. Display Total Salary of Department located in 'A-Block'
SELECT SUM(PERSON.Salary) AS TotalSalary
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE DEPT.Location = 'A-Block';


-- 18. Display department wise highest salary.
SELECT DEPT.DepartmentName,
    MAX(PERSON.Salary) AS HIGH_SAL
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
GROUP BY DEPT.DepartmentName;

-- 19. Display total salaries in each department.
SELECT DEPT.DepartmentName,
    SUM(PERSON.Salary) AS TotalSalary
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
GROUP BY DEPT.DepartmentName;

-- 22. Count of Employees per department who joined after the year 2000
SELECT DEPT.DepartmentName, 
    COUNT(*) AS EmployeeCount
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE PERSON.JoiningDate > '2000-12-31'
GROUP BY DEPT.DepartmentName;

-- 23. Average Salary of Employees in 'Computer' dept grouped by City
SELECT PERSON.City, 
       AVG(PERSON.Salary) AS AVG_SALARY
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE DEPT.DepartmentName = 'COMPUTER'
GROUP BY PERSON.City;

-- 24. Sum of Salaries for Employees who Joined before 2001, in each Department.
SELECT DEPT.DepartmentName, 
       SUM(PERSON.Salary) AS SUM_SALARY
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE PERSON.JoiningDate < '2000-12-31'
GROUP BY DEPT.DepartmentName;

-- 25. Count of Employees per Department with Salaries Above 25000.
SELECT DEPT.DepartmentName, 
       COUNT(*) AS COUNT_EMP
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE PERSON.Salary > 25000
GROUP BY DEPT.DepartmentName;

-- 26. Total Salary for each Department, with Departments having more than 2 Employees
SELECT DEPT.DepartmentName, 
       SUM(PERSON.Salary) AS TotalSalary,
       COUNT(*) AS EmployeeCount
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
GROUP BY DEPT.DepartmentName
HAVING COUNT(*) > 2;

-- 27. Find all departments whose total salary is exceeding 100000
SELECT DEPT.DepartmentName, 
       SUM(PERSON.Salary) AS TotalSalary
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
GROUP BY DEPT.DepartmentName
HAVING SUM(PERSON.Salary) > 10000;

-- 28. List all departments who have no person.
SELECT DEPT.DepartmentName, 
       COUNT(PERSON.PersonID) AS COUNT_EMP
FROM DEPT
LEFT JOIN PERSON
ON DEPT.DepartmentID = PERSON.DepartmentID
GROUP BY DEPT.DepartmentName
HAVING COUNT(PERSON.PersonID) = 0;

-- 28. List all departments who have no person
SELECT DEPT.DepartmentName
FROM DEPT
LEFT JOIN PERSON
ON DEPT.DepartmentID = PERSON.DepartmentID
WHERE PERSON.PersonID IS NULL;


-- 29. Count of Employees in Each City per Department.
SELECT DEPT.DepartmentName, PERSON.City,
    COUNT(*) AS COUNT_EMP
FROM DEPT
LEFT JOIN PERSON
ON DEPT.DepartmentID = PERSON.DepartmentID
GROUP BY DEPT.DepartmentName, PERSON.City;

-- 30. Produce Output Like: <PersonName> lives in <City> and works in <DepartmentName> Department (in Single Column).
SELECT
    CONCAT(PERSON.PersonName, ' lives in ', PERSON.City, ' and works in ', DEPT.DepartmentName, ' Department') AS Description
FROM PERSON
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID;

