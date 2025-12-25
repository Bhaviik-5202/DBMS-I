USE CSE_3B_303;

---------------------------
-- PART A: Basic SELECTs --
---------------------------

-- 1. Retrieve all data from DEPOSIT table.
SELECT * 
FROM DEPOSIT;

-- 2. Retrieve all data from BORROW table.
SELECT * 
FROM BORROW;

-- 3. Display Account No, Customer Name & Amount from DEPOSIT.
SELECT ACTNO, CNAME, AMOUNT 
FROM DEPOSIT;

-- 4. Display Loan No, Amount from BORROW.
SELECT LOANNO, AMOUNT 
FROM BORROW;

-- 5. Display loan details of customers from 'ANDHERI' branch.
SELECT LOANNO, CNAME 
FROM BORROW 
WHERE BNAME = 'ANDHERI';

-- 6. Account no and amount for depositor with ACTNO = 106.
SELECT ACTNO, AMOUNT 
FROM DEPOSIT 
WHERE ACTNO = 106;

-- 7. Borrowers with amount > 5000.
SELECT CNAME FROM BORROW WHERE AMOUNT > 5000;

-- 8. Customers who opened account after '1-12-95'.
SELECT CNAME FROM DEPOSIT WHERE ADATE > '1995-12-01';

-- 9. Customers with account no < 105.
SELECT CNAME FROM DEPOSIT WHERE ACTNO < 105;

-- 10. Customers from 'NAGPUR' or 'DELHI'.
SELECT CNAME FROM CUSTOMERS WHERE CITY IN ('NAGPUR', 'DELHI');

-- 11. Customers with amount > 4000 and ACTNO < 105.
SELECT CNAME, BNAME FROM DEPOSIT WHERE AMOUNT > 4000 AND ACTNO < 105;

-- 12. Borrowers with amount between 3000 and 8000.
SELECT * FROM BORROW WHERE AMOUNT BETWEEN 3000 AND 8000;

-- 13. Depositors not from 'ANDHERI' branch.
SELECT * FROM DEPOSIT WHERE BNAME <> 'ANDHERI';

-- 14. Display ACTNO, CNAME, AMOUNT from branches ‘AJNI’, ‘KAROLBAGH’, ‘M.G. ROAD’ and ACTNO < 104.
SELECT ACTNO, CNAME, AMOUNT
FROM DEPOSIT
WHERE BNAME IN ('AJNI', 'KAROLBAGH', 'M.G. ROAD') AND ACTNO < 104;

-- 15. Loans not from 'VIRAR' or 'AJNI'.
SELECT LOANNO, CNAME FROM BORROW WHERE BNAME NOT IN ('VIRAR','AJNI');

-- 16. Customer names other than 'MINU'.
SELECT CNAME FROM DEPOSIT WHERE CNAME <> 'MINU';

-- 17. Customers with NULL branch name.
SELECT CNAME FROM DEPOSIT WHERE BNAME IS NULL;

-- 18. Unique branches.
SELECT DISTINCT BNAME FROM BRANCH;

-- 19. First 50% of BORROW records.
SELECT TOP 50 PERCENT * 
FROM BORROW;

-- 20. First five account numbers from DEPOSIT.
SELECT TOP 5 ACTNO 
FROM DEPOSIT;


--------------------------
-- PART B: Top Queries  --
--------------------------

-- 1. First five DEPOSIT customers.
SELECT TOP 5 * 
FROM DEPOSIT;

-- 2. First three DEPOSITORS with amount > 1000.
SELECT TOP 3 * 
FROM DEPOSIT 
WHERE AMOUNT > 1000;

-- 3. First five BORROWERS not from 'ANDHERI'.
SELECT TOP 5 LOANNO, CNAME 
FROM BORROW 
WHERE BNAME <> 'ANDHERI';

-- 4. DEPOSIT records not in ACTNO range 105–109.
SELECT * 
FROM DEPOSIT 
WHERE ACTNO NOT BETWEEN 105 AND 109;

-- 5. BORROW records: amount > 1000 and <= 7000, LOANNO between 250 and 600.
SELECT * 
FROM BORROW
WHERE AMOUNT > 1000 
AND AMOUNT <= 7000 
AND LOANNO BETWEEN 250 AND 600;


---------------------------
-- PART C: Logical Query --
---------------------------

-- 1. Customers who deposited more than 5000 (no '*').
SELECT ACTNO, CNAME, BNAME, AMOUNT, ADATE FROM DEPOSIT WHERE AMOUNT > 5000;

-- 2. Unique customer names and city.
SELECT DISTINCT CNAME, CITY FROM CUSTOMERS;

-- 3. BORROW records: amount > 3000 and LOANNO not multiple of 3.
SELECT * FROM BORROW WHERE AMOUNT > 3000 AND LOANNO % 3 <> 0;

-- 4. DEPOSIT records with conditions on amount, ACTNO, and ADATE.
SELECT *
FROM DEPOSIT
WHERE AMOUNT > 2000
  AND ACTNO BETWEEN 100 AND 110
  AND ADATE > '1995-03-01'
  AND ADATE < '1996-03-27';

-- 5. All records with odd loan numbers from BORROW.
SELECT * FROM BORROW WHERE LOANNO % 2 = 1;

-- Optional: Even loan numbers.
-- SELECT * FROM BORROW WHERE LOANNO % 2 = 0;
