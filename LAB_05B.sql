-------------------------------
-- DELETE, TRUNCATE, DROP OPS
-- DATABASE: CSE_3B_303
-------------------------------

USE CSE_3B_303;

-- If previously renamed
EXEC SP_RENAME 'DEPOSIT_MASTER', 'DEPOSIT_DETAIL';

-------------------
-- PART - A: DEPOSIT_DETAIL TABLE
-------------------

-- 1. Delete all records with amount <= 4000
DELETE 
FROM DEPOSIT_DETAIL
WHERE AMOUNT <= 4000;
SELECT * FROM DEPOSIT_DETAIL;

-- 2. Delete all accounts from CHANDI branch
DELETE FROM DEPOSIT_DETAIL
WHERE BNAME = 'CHANDI';
SELECT * FROM DEPOSIT_DETAIL;

-- 3. Delete accounts with account number >102 and <105
DELETE FROM DEPOSIT_DETAIL
WHERE ANO > 102 AND ANO < 105;
SELECT * FROM DEPOSIT_DETAIL;

-- 4. Delete accounts from branch ‘AJNI’ or ‘POWAI’
DELETE FROM DEPOSIT_DETAIL
WHERE BNAME IN ('AJNI', 'POWAI');
SELECT * FROM DEPOSIT_DETAIL;

-- 5. Delete accounts with NULL account number
DELETE FROM DEPOSIT_DETAIL
WHERE ANO IS NULL;
SELECT * FROM DEPOSIT_DETAIL;

-- 6. Delete all remaining records using DELETE
DELETE FROM DEPOSIT_DETAIL;
SELECT * FROM DEPOSIT_DETAIL;

-- 7. Delete all records using TRUNCATE
TRUNCATE TABLE DEPOSIT_DETAIL;
SELECT * FROM DEPOSIT_DETAIL;

-- 8. Remove entire table using DROP
DROP TABLE DEPOSIT_DETAIL;


-------------------
-- PART - B: EMPLOYEE_MASTER TABLE
-------------------

-- Create table
CREATE TABLE Employee_MASTER (
    EmpNo INT,
    EmpName VARCHAR(25),
    JoiningDate DATETIME,
    SALARY DECIMAL(8,2),
    CITY VARCHAR(20)
);
SELECT * FROM Employee_MASTER;

-- Insert values
INSERT INTO Employee_MASTER
VALUES
(101, 'KEYUR', '2002-01-02', 12000.00,'RAJKOT'),
(102, 'HARDIK', '2004-02-15', 14000.00,'AHMEDABAD'),
(103, 'KAJAL', '2006-03-14', 15000.00,'BARODA'),
(104, 'BHOMI', '2005-06-23', 12500.00,'AHMEDABAD'),
(105, 'HARMIT', '2004-02-15', 14000.00,'RAJKOT'),
(106, 'MITESH', '2001-09-25', 5000.00,'JAMNGAR'),
(107, 'MEERA', NULL, 7000.00,'MORBI'),
(108, 'KISHAN', '2003-02-06', 10000.00,NULL);

SELECT * FROM Employee_MASTER;

-- 1. Delete employees with salary >= 14000
DELETE FROM Employee_MASTER
WHERE SALARY >= 14000;
SELECT * FROM Employee_MASTER;

-- 2. Delete employees from RAJKOT
DELETE FROM Employee_MASTER
WHERE CITY = 'RAJKOT';
SELECT * FROM Employee_MASTER;

-- 3. Delete employees who joined before 1-1-2007
DELETE FROM Employee_MASTER
WHERE JoiningDate < '2007-01-01';
SELECT * FROM Employee_MASTER;

-- 4. Delete employees with NULL joining date and NOT NULL name
DELETE FROM Employee_MASTER
WHERE JoiningDate IS NULL AND EmpName IS NOT NULL;
SELECT * FROM Employee_MASTER;

-- 5. Delete employees with salary = 50% of 20000 (i.e., 10000)
DELETE FROM Employee_MASTER
WHERE SALARY = (20000 * 0.50);
SELECT * FROM Employee_MASTER;

-- 6. Delete employees whose CITY is not NULL
DELETE FROM Employee_MASTER
WHERE CITY IS NOT NULL;
SELECT * FROM Employee_MASTER;

-- 7. Delete all records using TRUNCATE
TRUNCATE TABLE Employee_MASTER;

-- 8. Drop entire Employee_MASTER table
DROP TABLE Employee_MASTER;


---------------------
-- PART - C: SUMMARY
---------------------

-- 🔴 DELETE
-- Used to remove specific rows from a table based on condition.
-- Syntax: DELETE FROM table_name WHERE condition;
-- Logs each deleted row, can be rolled back (if in transaction).
-- Slower than TRUNCATE for large data.
-- Example: DELETE FROM Employee_MASTER WHERE CITY = 'RAJKOT';

-- 🟠 TRUNCATE
-- Deletes all rows from a table instantly.
-- Syntax: TRUNCATE TABLE table_name;
-- Cannot use WHERE clause.
-- Cannot be rolled back (in most systems).
-- Faster than DELETE.
-- Example: TRUNCATE TABLE Employee_MASTER;

-- 🟢 DROP
-- Completely removes the table structure and all its data.
-- Syntax: DROP TABLE table_name;
-- Removes entire schema object.
-- Cannot be rolled back.
-- Example: DROP TABLE Employee_MASTER;

-- ✅ Summary Table:

-- | Operation | Deletes Rows | Deletes Structure | WHERE Clause | Rollback | Speed    |
-- |-----------|--------------|-------------------|--------------|----------|----------|
-- | DELETE    | Yes          | No                | Yes          | Yes      | Slower   |
-- | TRUNCATE  | Yes (all)    | No                | No           | No       | Faster   |
-- | DROP      | Yes          | Yes               | No           | No       | Fastest  |
