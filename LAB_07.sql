-------------------------------
-- Create Database and Table
-- DATABASE: CSE_3B_303
-- LAB 7: Aggregate Functions and GROUP BY (without HAVING)
-------------------------------

CREATE DATABASE LAB_7;
USE LAB_7;

CREATE TABLE EMPLOYEE (
    EID INT,
    ENAME VARCHAR(25),
    Department VARCHAR(25),
    SALARY INT,
    JoiningDate DATE,
    CITY VARCHAR(25),
    GENDER VARCHAR(10)
);

-- Insert Data
INSERT INTO EMPLOYEE 
(EID, ENAME, Department, SALARY, JoiningDate, CITY, GENDER)
VALUES
(101, 'Rahul', 'Admin', 56000, '1990-01-01', 'Rajkot', 'Male'),
(102, 'Hardik', 'IT', 18000, '1990-09-25', 'Ahmedabad', 'Male'),
(103, 'Bhavin', 'HR', 25000, '1991-05-14', 'Baroda', 'Male'),
(104, 'Bhoomi', 'Admin', 39000, '1991-02-08', 'Rajkot', 'Female'),
(105, 'Rohit', 'IT', 17000, '1990-07-23', 'Jamnagar', 'Male'),
(106, 'Priya', 'IT', 9000, '1990-10-18', 'Ahmedabad', 'Female'),
(107, 'Bhoomi', 'HR', 34000, '1991-12-25', 'Rajkot', 'Female');

-- View All Employees
SELECT * FROM EMPLOYEE;


-------------------
-- PART A - Aggregate Functions and GROUP BY (no HAVING)
-------------------

-- 1. Display the Highest and Lowest salary
SELECT 
    MAX(SALARY) AS Maximum,
    MIN(SALARY) AS Minimum
FROM EMPLOYEE;

-- 2. Display Total and Average salary
SELECT 
    SUM(SALARY) AS Total_Sal,
    AVG(SALARY) AS Average_Sal
FROM EMPLOYEE;

-- 3. Total number of employees
SELECT 
    COUNT(*) AS Total_Emp
FROM EMPLOYEE;

-- 4. Highest salary from Rajkot
SELECT
    MAX(SALARY) AS Maximum
FROM EMPLOYEE
WHERE CITY = 'Rajkot';

-- 5. Maximum salary from IT department
SELECT
    MAX(SALARY) AS Maximum
FROM EMPLOYEE
WHERE Department = 'IT';

-- 6. Count employees joined after 8-Feb-1991
SELECT COUNT(*) AS COUNT_JoiningDate
FROM Employees
WHERE JoinDate > '1991-02-08';


-- 7. Average salary of Admin department
SELECT
    AVG(SALARY) AS Average_Sal
FROM EMPLOYEE
WHERE Department = 'Admin';

-- 8. Total salary of HR department
SELECT
    SUM(SALARY) AS Total_Sal
FROM EMPLOYEE
WHERE Department = 'HR';

-- 9. Total number of unique cities
SELECT
    COUNT(DISTINCT CITY) AS Total_City
FROM EMPLOYEE;

-- 10. Count unique departments
SELECT 
    COUNT(DISTINCT Department) AS Total_Dept
FROM EMPLOYEE;

-- 11. Minimum salary of employees from Ahmedabad
SELECT 
    MIN(SALARY) AS Minimum_Sal
FROM EMPLOYEE
WHERE CITY = 'Ahmedabad';

-- 12. City-wise highest salary
SELECT CITY, 
    MAX(SALARY) AS MAX_SALARY
FROM EMPLOYEE
GROUP BY CITY;

-- 13. Department-wise lowest salary
SELECT Department,
    MIN(SALARY) AS MIN_SALARY
FROM EMPLOYEE
GROUP BY Department;

-- 14. City-wise employee count
SELECT CITY,
    COUNT(*) AS EMP_COUNT
FROM EMPLOYEE
GROUP BY CITY;

-- 15. Total salary of each department
SELECT Department,
    SUM(SALARY) AS Total_Sal
FROM EMPLOYEE
GROUP BY Department;

-- 16. Average salary of each department (without department name)
SELECT 
    AVG(SALARY) AS Average_Sal
FROM EMPLOYEE
GROUP BY Department;

-- 17. Department and city-wise employee count
SELECT Department, CITY,
    COUNT(*) AS EMP_COUNT
FROM EMPLOYEE
GROUP BY Department, CITY;

-- 18. Total salary by gender
SELECT GENDER,
    SUM(SALARY) AS Total_Sal
FROM EMPLOYEE
GROUP BY GENDER;

-- 19. City-wise max and min salary for female employees
SELECT CITY,
    MAX(SALARY) AS MAX_SALARY,
    MIN(SALARY) AS MIN_SALARY
FROM EMPLOYEE
WHERE GENDER = 'Female'
GROUP BY CITY;

-- 20. Department, city, and gender-wise average salary
SELECT Department, CITY, GENDER,
    AVG(SALARY) AS Average_Sal
FROM EMPLOYEE
GROUP BY Department, CITY, GENDER;


-------------------
-- PART B - Additional Aggregate Scenarios
-------------------

-- 1. Number of employees in Rajkot
SELECT 
    COUNT(*) AS EMP_COUNT
FROM EMPLOYEE
WHERE CITY = 'Rajkot';

-- 2. Difference between highest and lowest salaries
SELECT 
    MAX(SALARY) - MIN(SALARY) AS DIFFERENCE
FROM EMPLOYEE;

-- 3. Employees hired before 1-Jan-1991
SELECT 
    COUNT(*) AS EMP_COUNT
FROM EMPLOYEE
WHERE JoiningDate < '1991-01-01';


-------------------
-- PART C - Multi-Condition Aggregate Queries
-------------------

-- 1. Count employees in Rajkot or Baroda
SELECT 
    COUNT(*) AS EMP_COUNT
FROM EMPLOYEE
WHERE CITY IN ('Rajkot', 'Baroda');

-- 2. Count IT employees hired before 1-Jan-1991
SELECT 
    COUNT(*) AS EMP_COUNT
FROM EMPLOYEE
WHERE JoiningDate < '1991-01-01' AND Department = 'IT';

-- 3. JoiningDate-wise total salaries
SELECT JoiningDate,
    SUM(SALARY) AS Total_Sal
FROM EMPLOYEE
GROUP BY JoiningDate;

-- 4. Department and city-wise max salary where city starts with 'R'
SELECT Department, CITY,
    MAX(SALARY) AS MAX_SALARY
FROM EMPLOYEE
WHERE CITY LIKE 'R%'
GROUP BY Department, CITY;
