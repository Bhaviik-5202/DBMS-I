-------------------------------
-- Create Database and Table
-- DATABASE: CSE_3B_303
-------------------------------

CREATE DATABASE LAB_6;
USE LAB_6;

CREATE TABLE STUDENT (
    STUID INT,
    FIRSTNAME VARCHAR(25),
    LASTNAME VARCHAR(25),
    WEBSITE VARCHAR(50),
    CITY VARCHAR(25),
    ADDRESS VARCHAR(100)
);

-- Insert Data
INSERT INTO STUDENT 
(STUID, FIRSTNAME, LASTNAME, WEBSITE, CITY, ADDRESS)
VALUES 
(1011, 'Keyur', 'Patel', 'techonthenet.com', 'Rajkot', 'A-303, `Vasant Kunj`, Rajkot'),
(1022, 'Hardik', 'Shah', 'digminecraft.com', 'Ahmedabad', '"Ram Krupa", Raiya Road'),
(1033, 'Kajal', 'Trivedi', 'bigactivities.com', 'Baroda', 'Raj bhavan plot, near garden'),
(1044, 'Bhoomi', 'Gajera', 'checkyourmath.com', 'Ahmedabad', '"Jig`s home", Narol'),
(1055, 'Harmit', 'Mitel', '@me.darshan.com', 'Rajkot', 'B-55, Raj Residency'),
(1066, 'Ashok', 'Jani', NULL, 'Baroda', 'A502, Club House Building');

-- View All Students
SELECT * FROM STUDENT;

-------------------
-- PART A - Basic LIKE and REGEXP Queries
-------------------

-- 1. Name starts with 'k'
SELECT FIRSTNAME FROM STUDENT WHERE FIRSTNAME LIKE 'K%';

-- 2. Name with exactly 5 characters
SELECT FIRSTNAME FROM STUDENT WHERE FIRSTNAME LIKE '_____';

-- 3. First & last name of students whose city ends with 'a' and has six characters
SELECT FIRSTNAME, LASTNAME FROM STUDENT WHERE CITY LIKE '_____a';

-- 4. Last name ends with 'tel'
SELECT * FROM STUDENT WHERE LASTNAME LIKE '%tel';

-- 5. First name starts with ‘ha’ and ends with ‘t’
SELECT * FROM STUDENT WHERE FIRSTNAME LIKE 'Ha%t';

-- 6. First name starts with ‘k’ and third character is ‘y’
SELECT * FROM STUDENT WHERE FIRSTNAME LIKE 'K_y%';

-- 7. No website and name has 5 characters
SELECT * FROM STUDENT WHERE WEBSITE IS NULL AND FIRSTNAME LIKE '_____';

-- 8. Last name contains ‘jer’
SELECT * FROM STUDENT WHERE LASTNAME LIKE '%jer%';

-- 9. City starts with ‘r’ or ‘b’
SELECT * FROM STUDENT WHERE CITY LIKE 'R%' OR CITY LIKE 'B%';

-- 10. Students having websites
SELECT * FROM STUDENT WHERE WEBSITE IS NOT NULL;

-- 11. Name starts from A to H
SELECT * FROM STUDENT WHERE FIRSTNAME LIKE '[A-H]';

-- 12. Second character is vowel
SELECT * FROM STUDENT WHERE FIRSTNAME LIKE '[AEIOUaeiou]';

-- 13. No website and name has minimum five characters
SELECT * FROM STUDENT WHERE WEBSITE IS NULL AND LENGTH(FIRSTNAME) >= 5;

-- 14. Last name starts with ‘Pat’
SELECT * FROM STUDENT WHERE LASTNAME LIKE 'Pat%';

-- 15. City not starting with ‘b’
SELECT * FROM STUDENT WHERE CITY NOT LIKE 'B%';

-- 16. Student ID ends with a digit
SELECT * FROM STUDENT WHERE STUID LIKE '[0-9]';

-- 17. Address does not contain digit
SELECT * FROM STUDENT WHERE ADDRESS NOT LIKE '[0-9]';

-- 18. First name starts with 'B', last ends with 'a', website has 'math' or 'science', city doesn't start with 'B'
SELECT * FROM STUDENT
WHERE FIRSTNAME LIKE 'B%' 
  AND LASTNAME LIKE '%a' 
  AND (WEBSITE LIKE '%math%' OR WEBSITE LIKE '%science%') 
  AND CITY NOT LIKE 'B%';

-- 19. Last name = 'Shah', city ends with 'd', website null or contains 'com'
SELECT * FROM STUDENT
WHERE LASTNAME = 'Shah' 
  AND CITY LIKE '%d' 
  AND (WEBSITE IS NULL OR WEBSITE LIKE '%com%');

-- 20. First & second character vowels, city starts with R, website has '.com'
SELECT * FROM STUDENT
WHERE FIRSTNAME LIKE '[^AEIOUaeiou][AEIOUaeiou]' 
  AND CITY LIKE 'R%' 
  AND WEBSITE LIKE '%.com%';


-------------------
-- PART B - Extended Patterns and Combinations
-------------------

-- 1. Second character is vowel and starts with H
SELECT * FROM STUDENT WHERE FIRSTNAME LIKE 'H[aeiouAEIOU]%';

-- 2. Last name not ending with 'a'
SELECT * FROM STUDENT WHERE LASTNAME NOT LIKE '%a';

-- 3. First name starts with consonant
SELECT *
FROM YourTable
WHERE FirstName NOT LIKE '[AEIOUaeiou]%';


-- 4. First name starts with 'K', last name ends with 'tel', website has 'tech' or city starts with 'R'
SELECT * FROM STUDENT
WHERE FIRSTNAME LIKE 'K%' 
  AND LASTNAME LIKE '%tel' 
  AND (WEBSITE LIKE '%tech%' OR CITY LIKE 'R%');

-- 5. Address has hyphen, city starts with R or B, website ends with '.com', first name not starting with 'A'
SELECT * FROM STUDENT
WHERE ADDRESS LIKE '%-%' 
  AND (CITY LIKE 'R%' OR CITY LIKE 'B%') 
  AND WEBSITE LIKE '%.com' 
  AND FIRSTNAME NOT LIKE 'A%';


-------------------
-- PART C - Special Characters and Complex Filters
-------------------

-- 1. Address contains single quote or double quote
SELECT * FROM STUDENT WHERE ADDRESS LIKE '%`%' OR ADDRESS LIKE '%"%';

-- 2. City does not contain 'S', address has quote, last name starts with 'P', website has 'on'
SELECT * FROM STUDENT
WHERE CITY NOT LIKE '%s%' AND CITY NOT LIKE '%S%'
  AND (ADDRESS LIKE '%`%' OR ADDRESS LIKE '%"%')
  AND LASTNAME LIKE 'P%'
  AND WEBSITE LIKE '%on%';
