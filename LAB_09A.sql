-- =====================================
-- Lab 9A – SQL In-Built Functions (Math, String, Date)
-- =====================================

CREATE DATABASE IF NOT EXISTS LAB_9A;
USE LAB_9A;

-- =========================
-- Part A – Math Functions
-- =========================

-- 1. Display the result of 5 multiply by 30
SELECT 5 * 30 AS Result;

-- 2. Absolute value
SELECT ABS(-25) AS ABS1, ABS(25) AS ABS2, ABS(-50) AS ABS3, ABS(50) AS ABS4;

-- 3. Ceiling (Smallest integer >= given number)
SELECT CEIL(25.2) AS CEIL1, CEIL(25.7) AS CEIL2, CEIL(-25.2) AS CEIL3;

-- 4. Floor (Largest integer <= given number)
SELECT FLOOR(25.2) AS FLOOR1, FLOOR(25.7) AS FLOOR2, FLOOR(-25.2) AS FLOOR3;

-- 5. Modulus (Remainder)
SELECT MOD(5, 2) AS REM1, MOD(5, 3) AS REM2;

-- 6. Power
SELECT POW(3, 2) AS POW1, POW(4, 3) AS POW2;

-- 7. Square root
SELECT SQRT(25) AS SQRT1, SQRT(30) AS SQRT2, SQRT(50) AS SQRT3;

-- 8. Square of a number
SELECT POW(5, 2) AS SQUARE1, POW(15, 2) AS SQUARE2, POW(25, 2) AS SQUARE3;

-- 9. Value of PI
SELECT PI() AS PI_VALUE;

-- 10. Round value
SELECT ROUND(157.732, 2) AS ROUND_2,
       ROUND(157.732, 0) AS ROUND_0,
       ROUND(157.732, -2) AS ROUND_MINUS2;

-- 11. Exponential value
SELECT EXP(2) AS EXP2, EXP(3) AS EXP3;

-- 12. Logarithm base e
SELECT LOG(10) AS LOG10, LOG(2) AS LOG2;

-- 13. Logarithm base 10
SELECT LOG10(5) AS LOG10_5, LOG10(100) AS LOG10_100;

-- 14. Sine, Cosine, Tangent of 3.1415
SELECT SIN(3.1415) AS SINE,
       COS(3.1415) AS COSINE,
       TAN(3.1415) AS TANGENT;

-- 15. Sign function
SELECT SIGN(-25) AS SIGN_NEG, SIGN(0) AS SIGN_ZERO, SIGN(25) AS SIGN_POS;

-- 16. Random number
SELECT RAND() AS RANDOM_NUM;

-- =========================
-- Part B – EMP_MASTER Table
-- =========================

DROP TABLE IF EXISTS EMP_MASTER;
CREATE TABLE EMP_MASTER (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary DECIMAL(10,2),
    Commission DECIMAL(10,2),
    JoinDate DATE
);

-- Insert sample data
INSERT INTO EMP_MASTER VALUES
(1, 'Rajesh', 12000, 2000, '2004-06-15'),
(2, 'Priya', 15000, 5000, '2008-03-20'),
(3, 'Amit', 20000, 2500, '2002-11-05'),
(4, 'Neha', 10000, 3000, '2006-08-12'),
(5, 'Karan', 18000, 10000, '2003-01-25');

-- 1. Salary + Commission
SELECT EmpName, Salary, Commission, (Salary + Commission) AS TotalEarnings
FROM EMP_MASTER;

-- 2. Ceiling examples
SELECT CEIL(55.2) AS CEIL1, CEIL(35.7) AS CEIL2, CEIL(-55.2) AS CEIL3;

-- 3. Floor examples
SELECT FLOOR(55.2) AS FLOOR1, FLOOR(35.7) AS FLOOR2, FLOOR(-55.2) AS FLOOR3;

-- 4. Remainder examples
SELECT MOD(55, 2) AS REM1, MOD(55, 3) AS REM2;

-- 5. Power examples
SELECT POW(23, 2) AS POW1, POW(14, 3) AS POW2;

-- =========================
-- Part C – Queries
-- =========================

-- 1. Employees with total earnings > 15000
SELECT * 
FROM EMP_MASTER
WHERE (Salary + Commission) > 15000;

-- 2. Commission more than 25% of salary
SELECT *
FROM EMP_MASTER
WHERE Commission > (0.25 * Salary);

-- 3. Joined before 2005 & total earnings > 15000
SELECT *
FROM EMP_MASTER
WHERE JoinDate < '2005-01-01'
  AND (Salary + Commission) > 15000;

-- 4. Total earnings at least double salary
SELECT *
FROM EMP_MASTER
WHERE (Salary + Commission) >= (2 * Salary);
