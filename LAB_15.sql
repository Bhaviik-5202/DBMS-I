--Perform SQL queries to implement constraints
--Part A:
CREATE TABLE STU_MASTER (
    Rno INT PRIMARY KEY,
    Name VARCHAR(50),
    Branch VARCHAR(5),
    SPI DECIMAL(4,2),
    Bklog INT
);

INSERT INTO STU_MASTER (Rno, Name, Branch, SPI, Bklog)  
                VALUES (101, 'Raju', 'CE', 8.80, 0),
                       (102, 'Amit', 'CE', 2.20, 3),
                       (103, 'Sanjay', 'ME', 1.50, 6),
                       (104, 'Neha', 'EC', 7.65, 0),
                       (105, 'Meera', 'EE', 5.52, 2),
                       (106, 'Mahesh', DEFAULT, 4.50, 3);

select * from STU_MASTER

--1. Do not allow SPI more than 10

    DROP TABLE STU_MASTER

    CREATE TABLE STU_MASTER (
    Rno INT PRIMARY KEY,
    Name VARCHAR(50),
    Branch VARCHAR(5),
    SPI DECIMAL(4,2) check (SPI <= 10),
    Bklog INT
    );

--2. Do not allow Bklog less than 0.
    
    DROP TABLE STU_MASTER

    CREATE TABLE STU_MASTER (
    Rno INT PRIMARY KEY,
    Name VARCHAR(50),
    Branch VARCHAR(5),
    SPI DECIMAL(4,2) check (SPI >= 10),
    Bklog INT CHECK (Bklog >= 0)
    );

--3. Enter the default value as �General� in branch to all new records IF no other value is specified.

    DROP TABLE STU_MASTER

    CREATE TABLE STU_MASTER (
    Rno INT PRIMARY KEY,
    Name VARCHAR(50),
    Branch VARCHAR(20) DEFAULT 'General',
    SPI DECIMAL(4,2) check (SPI <= 10),
    Bklog INT CHECK (Bklog >= 0)
    );

    INSERT INTO STU_MASTER (Rno, Name, Branch, SPI, Bklog)  
                VALUES (101, 'Raju', 'CE', 8.80, 0),
                       (102, 'Amit', 'CE', 2.20, 3),
                       (103, 'Sanjay', 'ME', 1.50, 6),
                       (104, 'Neha', 'EC', 7.65, 0),
                       (105, 'Meera', 'EE', 5.52, 2),
                       (106, 'Mahesh', DEFAULT, 4.50, 3);
    
    SELECT * FROM STU_MASTER;

--4. Try to update SPI of Raju from 8.80 to 12.

    UPDATE STU_MASTER
    SET SPI = 12
    WHERE Rno = 101;

--5. Try to update Bklog of Neha from 0 to -1
    
    UPDATE STU_MASTER
    SET Bklog = -1
    WHERE Rno = 104;

--Part B: Create table as per following schema with proper validation and try to insert data which violate your
--validation.
--1. Emp_details(Eid, Ename, Did, Cid, Salary, Experience)
--Dept_details(Did, Dname)
--City_details(Cid, Cname)

-- Department Table
CREATE TABLE Dept_details (
    Did INT PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL
);

-- City Table
CREATE TABLE City_details (
    Cid INT PRIMARY KEY,
    Cname VARCHAR(50) NOT NULL
);

-- Employee Table with Foreign Keys and Validation
CREATE TABLE Emp_details (
    Eid INT PRIMARY KEY,
    Ename VARCHAR(50) NOT NULL,
    Did INT,
    Cid INT,
    Salary DECIMAL(10,2) CHECK (Salary >= 10000),
    Experience INT CHECK (Experience >= 0),
    FOREIGN KEY (Did) REFERENCES Dept_details(Did),
    FOREIGN KEY (Cid) REFERENCES City_details(Cid)
);
INSERT INTO Dept_details VALUES (1, 'HR'), (2, 'Engineering');

INSERT INTO City_details VALUES (101, 'Mumbai'), (102, 'Delhi');

INSERT INTO Emp_details VALUES (1001, 'Amit', 1, 101, 9000, 2);
-- Salary < 10000

INSERT INTO Emp_details VALUES (1002, 'Neha', 2, 102, 15000, -3);
-- Experience < 0

INSERT INTO Emp_details VALUES (1003, 'Ravi', 5, 101, 20000, 4);
-- Did = 5 not in Dept_details

INSERT INTO Emp_details VALUES (1004, 'Meera', 1, 999, 18000, 5);
-- Cid = 999 not in City_details

--Part C: Create table as per following schema with proper validation and try to insert data which violate your
--validation.
--1. Emp_info(Eid, Ename, Did, Cid, Salary, Experience)
--Dept_info(Did, Dname)
--City_info(Cid, Cname, Did))
--District(Did, Dname, Sid)
--State(Sid, Sname, Cid)
--Country(Cid, Cname)

--Table is Already Create in Lab-13 With Validation

--2. Insert 5 records in each table.

--Table Insert is Already Inserted in Lab-13 	

-- Salary too low
INSERT INTO Emp_info VALUES (506, 'InvalidEmp', 401, 301, 9000, 2);
-- Experience negative
INSERT INTO Emp_info VALUES (507, 'InvalidExp', 402, 302, 15000, -1);

--3. Display employeename, departmentname, Salary, Experience, City, District, State and country of all
--employees.

    SELECT 
        E.Ename AS EmployeeName,
        D.Dname AS DepartmentName,
        E.Salary,
        E.Experience,
        C.Cname AS City,
        Dist.Dname AS District,
        S.Sname AS State,
        Ctry.Cname AS Country
    FROM Emp_info E
    INNER JOIN Dept_info D ON E.Did = D.Did
    INNER JOIN City_info C ON E.Cid = C.Cid
    INNER JOIN District Dist ON C.Did = Dist.Did
    INNER JOIN State S ON Dist.Sid = S.Sid
    INNER JOIN Country Ctry ON S.Cid = Ctry.Cid;
