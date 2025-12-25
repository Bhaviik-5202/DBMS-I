-- =====================================
-- Lab 9C – SQL In-Built Functions (DATE) - MSSQL Version
-- =====================================

CREATE DATABASE IF NOT EXISTS LAB_9C;
USE LAB_9C;

-- =========================
-- Part A – Date Functions
-- =========================

-- 1. Current date & time
SELECT GETDATE() AS Today_Date;

-- 2. New date after 365 days from today
SELECT DATEADD(DAY, 365, CAST(GETDATE() AS DATE)) AS Date_After_365_Days;

-- 3. Format: May 5 1994 12:00AM
SELECT FORMAT(GETDATE(), 'MMM d yyyy hh:mmtt') AS Formatted_Date;

-- 4. Format: 03 Jan 1995
SELECT FORMAT(GETDATE(), 'dd MMM yyyy') AS Formatted_Date;

-- 5. Format: Jan 04, 96
SELECT FORMAT(GETDATE(), 'MMM dd, yy') AS Formatted_Date;

-- 6. Total number of months between two dates
SELECT DATEDIFF(MONTH, '2008-12-31', '2009-03-31') AS Months_Between;

-- 7. Total number of hours between two timestamps
SELECT DATEDIFF(HOUR, '2012-01-25 07:00:00', '2012-01-26 10:30:00') AS Hours_Between;

-- 8. Extract Day, Month, Year from date
SELECT DAY('2016-05-12') AS Day_Only,
       MONTH('2016-05-12') AS Month_Only,
       YEAR('2016-05-12') AS Year_Only;

-- 9. Add 5 years to current date
SELECT DATEADD(YEAR, 5, CAST(GETDATE() AS DATE)) AS Date_After_5_Years;

-- 10. Subtract 2 months from current date
SELECT DATEADD(MONTH, -2, CAST(GETDATE() AS DATE)) AS Date_Before_2_Months;

-- 11. Extract month name & number from current date
SELECT DATENAME(MONTH, GETDATE()) AS Month_Name,
       MONTH(GETDATE()) AS Month_Number;

-- 12. Last date of current month
SELECT EOMONTH(GETDATE()) AS Last_Date_Of_Month;

-- 13. Calculate your age in years & months
SELECT DATEDIFF(YEAR, '2007-06-02', GETDATE()) AS Age_Years,
       DATEDIFF(MONTH, '2007-06-02', GETDATE()) % 12 AS Age_Months;

-- =========================
-- Part B – EMP_MASTER Table
-- =========================

-- Drop & Create Table
IF OBJECT_ID('EMP_MASTER', 'U') IS NOT NULL
    DROP TABLE EMP_MASTER;
GO

CREATE TABLE EMP_MASTER (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary DECIMAL(10,2),
    Commission DECIMAL(10,2),
    JoiningDate DATE
);

INSERT INTO EMP_MASTER VALUES
(1, 'Rajesh', 12000, 2000, '2004-06-15'),
(2, 'Priya', 15000, 5000, '2008-03-20'),
(3, 'Amit', 20000, 2500, '2002-11-05'),
(4, 'Neha', 10000, 3000, '2006-08-12'),
(5, 'Karan', 18000, 10000, '2003-01-25');

-- 1. New date after 365 days from JoiningDate
SELECT EmpName, DATEADD(DAY, 365, JoiningDate) AS Date_After_365_Days
FROM EMP_MASTER;

-- 2. Total months between JoiningDate & 31-Mar-2009
SELECT EmpName, DATEDIFF(MONTH, JoiningDate, '2009-03-31') AS Months_Between
FROM EMP_MASTER;

-- 3. Total years between JoiningDate & 14-Sep-2010
SELECT EmpName, DATEDIFF(YEAR, JoiningDate, '2010-09-14') AS Years_Between
FROM EMP_MASTER;

-- =========================
-- Part C – EMP_MASTER Table
-- =========================

-- 1. Extract Day, Month, Year from JoiningDate
SELECT EmpName,
       DAY(JoiningDate) AS Day_Only,
       MONTH(JoiningDate) AS Month_Only,
       YEAR(JoiningDate) AS Year_Only
FROM EMP_MASTER;

-- 2. Add 5 years to JoiningDate
SELECT EmpName, DATEADD(YEAR, 5, JoiningDate) AS New_Date
FROM EMP_MASTER;

-- 3. Subtract 2 months from JoiningDate
SELECT EmpName, DATEADD(MONTH, -2, JoiningDate) AS New_Date
FROM EMP_MASTER;

-- 4. Extract month name & number from JoiningDate
SELECT EmpName, DATENAME(MONTH, JoiningDate) AS Month_Name,
       MONTH(JoiningDate) AS Month_Number
FROM EMP_MASTER;

-- 5. Employees joined between 1st and 15th of any month
SELECT * 
FROM EMP_MASTER
WHERE DAY(JoiningDate) BETWEEN 1 AND 15;

-- 6. Employees whose JoiningDate is last day of month
SELECT * 
FROM EMP_MASTER
WHERE JoiningDate = EOMONTH(JoiningDate);

-- 7. Employees whose JoiningDate is in a leap year
SELECT * 
FROM EMP_MASTER
WHERE (YEAR(JoiningDate) % 400 = 0) 
   OR (YEAR(JoiningDate) % 4 = 0 AND YEAR(JoiningDate) % 100 != 0);
