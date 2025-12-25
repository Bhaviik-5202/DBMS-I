-------------------------------
-- LAB_4A: CRICKET DATABASE --
-------------------------------

-- Create and use database
CREATE DATABASE LAB_4A;
USE LAB_4A;

-- Create CRICKET table
CREATE TABLE CRICKET (
    NAME VARCHAR(50),
    CITY VARCHAR(50),
    AGE INT
);

-- Insert records into CRICKET
INSERT INTO CRICKET
VALUES
('SACHIN TENDULKAR','MUMBAI',30),
('RAHUL DRAVID','BOMBAY',35),
('M.S. DHONI','JHARKHAND',31),
('SURESH RAINA','GUJARAT',30);

-- View data
SELECT * FROM CRICKET;


------------------
-- PART – A ------
------------------

-- 1. Create table Worldcup from cricket (with all columns and data)
SELECT *
INTO WORLDCUP
FROM CRICKET;

-- 2. Create table T20 from cricket (only NAME, CITY; no data)
SELECT NAME, CITY
INTO T20
FROM CRICKET
WHERE 1 = 0;

-- 3. Create table IPL from cricket with no data
SELECT *
INTO IPL
FROM CRICKET
WHERE 1 = 0;

-- 4. Create PLAYER: age > 30 & MUMBAI OR age = 31 & not BOMBAY
SELECT *
INTO PLAYER
FROM CRICKET
WHERE (AGE > 30 AND CITY = 'MUMBAI') OR (AGE = 31 AND CITY <> 'BOMBAY');

-- 5.Select players whose age is a prime number or their city belongs to India Country, and insert them into 
-- a new table PLAYER_INFO. (Consider Cricketer age between 18 to 55) 
SELECT *
INTO PLAYER_INFO
FROM CRICKET
WHERE AGE IN (19, 23, 29, 31, 37, 41, 43, 47, 53)
   OR CITY IN ('MUMBAI', 'BOMBAY', 'JHARKHAND', 'GUJARAT');

-- 6. Create PLAYER_DATA: age multiple of 5
SELECT *
INTO PLAYER_DATA
FROM CRICKET
WHERE AGE % 5 = 0;

-- 7. Insert cricketers into IPL table where city is JHARKHAND
INSERT INTO IPL
SELECT *
FROM CRICKET
WHERE CITY = 'JHARKHAND';


------------------
-- PART – B ------
------------------

-- Create EMPLOEE table
CREATE TABLE EMPLOEE (
    NAME VARCHAR(50),
    CITY VARCHAR(50),
    AGE INT
);

-- Insert values into EMPLOEE
INSERT INTO EMPLOEE
VALUES
('JAY PATEL', 'RAJKOT', 30),
('RAHUL DAVE', 'BARODA', 35),
('JEET PATEL', 'SURAT', 31),
('VIJAY RAVAL', 'RAJKOT', 31);

-- View EMPLOEE table
SELECT * FROM EMPLOEE;

-- 1. Create Employee_detail from EMPLOEE (with all data)
SELECT *
INTO Employee_detail
FROM EMPLOEE;

-- 2. Create Employee_data with first two columns (no data)
SELECT NAME, CITY
INTO Employee_data
FROM EMPLOEE
WHERE 1 = 0;

-- 3. Create Employee_info with all columns (no data)
SELECT *
INTO Employee_info
FROM EMPLOEE
WHERE 1 = 0;


------------------
-- PART – C ------
------------------

-- 1. Insert into Employee_info where CITY = 'RAJKOT'
INSERT INTO Employee_info
SELECT *
FROM EMPLOEE
WHERE CITY = 'RAJKOT';

-- 2. Insert into Employee_info where AGE > 32
INSERT INTO Employee_info
SELECT *
FROM EMPLOEE
WHERE AGE > 32;
