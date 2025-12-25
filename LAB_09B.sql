-- =====================================
-- Lab 9B – SQL In-Built Functions (STRING)
-- =====================================

CREATE DATABASE IF NOT EXISTS LAB_9B;
USE LAB_9B;

-- =========================
-- Part A – String Functions
-- =========================

-- 1. LENGTH function
SELECT LENGTH(NULL) AS LEN_NULL,
       LENGTH('   hello     ') AS LEN_HELLO,
       LENGTH('') AS LEN_BLANK;

-- 2. Lower & Upper case
SELECT LOWER('Bhavik Parmar') AS LOWER_NAME,
       UPPER('Bhavik Parmar') AS UPPER_NAME;

-- 3. First 3 characters of name
SELECT LEFT('Bhavik Parmar', 3) AS FIRST3;

-- 4. Characters from position 3 to 10
SELECT SUBSTRING('Bhavik Parmar', 3, 8) AS CHARS_3_TO_10;

-- 5. Replace
SELECT REPLACE('abc123efg', '123', 'XYZ') AS REPLACED1,
       REPLACE('abcabcabc', 'abc', 'ab5') AS REPLACED2;

-- 6. ASCII values
SELECT ASCII('a') AS ASCII_a,
       ASCII('A') AS ASCII_A,
       ASCII('z') AS ASCII_z,
       ASCII('Z') AS ASCII_Z,
       ASCII('0') AS ASCII_0,
       ASCII('9') AS ASCII_9;

-- 7. CHAR() function
SELECT CHAR(97) AS CHAR_97,
       CHAR(65) AS CHAR_65,
       CHAR(122) AS CHAR_122,
       CHAR(90) AS CHAR_90,
       CHAR(48) AS CHAR_48,
       CHAR(57) AS CHAR_57;

-- 8. LTRIM
SELECT LTRIM('   hello world  ') AS NO_LEFT_SPACES;

-- 9. RTRIM
SELECT RTRIM('   hello world  ') AS NO_RIGHT_SPACES;

-- 10. First 4 & Last 5 characters
SELECT LEFT('SQL Server', 4) AS FIRST4,
       RIGHT('SQL Server', 5) AS LAST5;

-- 11. Convert string to number
SELECT CAST('1234.56' AS DECIMAL(10,2)) AS CAST_NUM,
       CONVERT('1234.56', DECIMAL(10,2)) AS CONVERT_NUM;

-- 12. Convert float to int
SELECT CAST(10.58 AS SIGNED) AS CAST_INT,
       CONVERT(10.58, SIGNED) AS CONVERT_INT;

-- 13. Add 10 spaces before name
SELECT CONCAT(SPACE(10), 'Bhavik Parmar') AS NAME_WITH_SPACES;

-- 14. Combine strings
SELECT 'Bhavik' + ' Parmar' AS COMB_PLUS,
       CONCAT('Bhavik', ' Parmar') AS COMB_CONCAT;

-- 15. Reverse
SELECT REVERSE('Darshan') AS REVERSED;

-- 16. Repeat name 3 times
SELECT REPEAT('Bhavik ', 3) AS REPEATED;

-- =========================
-- Part B – EMP_MASTER Table
-- =========================

DROP TABLE IF EXISTS EMP_MASTER;
CREATE TABLE EMP_MASTER (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    City VARCHAR(50)
);

INSERT INTO EMP_MASTER VALUES
(1, 'Rajesh', 'Rajkot'),
(2, 'Priya', 'Porbandar'),
(3, 'Amit', 'Amreli'),
(4, 'Neha', 'Nadiad'),
(5, 'Karan', 'Rajkot');

-- 1. Length of EmpName & City
SELECT EmpName, LENGTH(EmpName) AS LEN_NAME,
       City, LENGTH(City) AS LEN_CITY
FROM EMP_MASTER;

-- 2. Lower & Upper case
SELECT LOWER(EmpName) AS LOWER_NAME,
       UPPER(EmpName) AS UPPER_NAME,
       LOWER(City) AS LOWER_CITY,
       UPPER(City) AS UPPER_CITY
FROM EMP_MASTER;

-- 3. First 3 characters of EmpName
SELECT EmpName, LEFT(EmpName, 3) AS FIRST3
FROM EMP_MASTER;

-- 4. Characters 3 to 10 of City
SELECT City, SUBSTRING(City, 3, 8) AS CHARS_3_TO_10
FROM EMP_MASTER;

-- 5. First 4 & Last 5 characters of EmpName
SELECT EmpName, LEFT(EmpName, 4) AS FIRST4, RIGHT(EmpName, 5) AS LAST5
FROM EMP_MASTER;

-- =========================
-- Part C – EMP_MASTER
-- =========================

-- 1. Add 10 spaces before EmpName
SELECT CONCAT(SPACE(10), EmpName) AS NAME_WITH_SPACES
FROM EMP_MASTER;

-- 2. Combine EmpName and City
SELECT CONCAT(EmpName, ' ', City) AS COMB_CONCAT
FROM EMP_MASTER;

-- 3. Combine all columns
SELECT CONCAT(EmpID, ' ', EmpName, ' ', City) AS COMB_ALL
FROM EMP_MASTER;

-- 4. "<EmpName> Lives in <City>"
SELECT CONCAT(EmpName, ' Lives in ', City) AS SENTENCE
FROM EMP_MASTER;

-- 5. "EMP no of <EmpName> is <EmpID>"
SELECT CONCAT('EMP no of ', EmpName, ' is ', EmpID) AS SENTENCE
FROM EMP_MASTER;

-- 6. Names where 3rd char is a vowel
SELECT *
FROM EMP_MASTER
WHERE SUBSTRING(EmpName, 3, 1) IN ('a','e','i','o','u','A','E','I','O','U');

-- 7. Name ends with 'r' & City starts with 'R'
SELECT *
FROM EMP_MASTER
WHERE EmpName LIKE '%r'
  AND City LIKE 'R%';
