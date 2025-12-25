-- =================================
-- CREATE & USE DATABASE
-- =================================
CREATE DATABASE LAB_13;
USE LAB_13;

-- =================================
-- TABLE CREATION
-- =================================
-- Author Table
CREATE TABLE Author (
    AuthorID INT PRIMARY KEY,
    AuthorName VARCHAR(100) NOT NULL,
    Country VARCHAR(50) NULL
);

-- Publisher Table
CREATE TABLE Publisher (
    PublisherID INT PRIMARY KEY,
    PublisherName VARCHAR(100) NOT NULL UNIQUE,
    City VARCHAR(50) NOT NULL
);

-- Book Table
CREATE TABLE Book (
    BookID INT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    AuthorID INT NOT NULL,
    PublisherID INT NOT NULL,
    Price DECIMAL(8,2) NOT NULL,
    PublicationYear INT NOT NULL,
    FOREIGN KEY (AuthorID) REFERENCES Author(AuthorID),
    FOREIGN KEY (PublisherID) REFERENCES Publisher(PublisherID)
);

-- =================================
-- INSERT DATA
-- =================================
-- Author
INSERT INTO Author VALUES
(1, 'Chetan Bhagat', 'India'),
(2, 'Arundhati Roy', 'India'),
(3, 'Amish Tripathi', 'India'),
(4, 'Ruskin Bond', 'India'),
(5, 'Jhumpa Lahiri', 'India'),
(6, 'Paulo Coelho', 'Brazil'),
(7, 'Sudha Murty', 'India');

-- Publisher
INSERT INTO Publisher VALUES
(1, 'Rupa Publications', 'New Delhi'),
(2, 'Penguin India', 'Gurugram'),
(3, 'HarperCollins India', 'Noida'),
(4, 'Aleph Book Company', 'New Delhi');

-- Book
INSERT INTO Book VALUES
(1, 'Five Point Someone', 1, 1, 250.00, 2004),
(2, 'The God of Small Things', 2, 2, 350.00, 1997),
(3, 'Immortals of Meluha', 3, 3, 300.00, 2010),
(4, 'The Blue Umbrella', 4, 1, 180.00, 1980),
(5, 'The Lowland', 5, 2, 400.00, 2013),
(6, 'Revolution 2020', 1, 1, 275.00, 2011),
(7, 'Sita: Warrior of Mithila', 3, 3, 320.00, 2017),
(8, 'The Room on the Roof', 4, 4, 200.00, 1956);

-- =================================
-- PART - A: BASIC QUERIES
-- =================================
-- 1. List all books with their authors
SELECT b.Title, a.AuthorName
FROM Book b
JOIN Author a ON b.AuthorID = a.AuthorID;

-- 2. List all books with their publishers
SELECT b.Title, p.PublisherName
FROM Book b
JOIN Publisher p ON b.PublisherID = p.PublisherID;

-- 3. List all books with their authors and publishers
SELECT b.Title, a.AuthorName, p.PublisherName
FROM Book b
JOIN Author a ON b.AuthorID = a.AuthorID
JOIN Publisher p ON b.PublisherID = p.PublisherID;

-- 4. List all books published after 2010 with their authors, publisher and price
SELECT b.Title, a.AuthorName, p.PublisherName, b.Price, b.PublicationYear
FROM Book b
JOIN Author a ON b.AuthorID = a.AuthorID
JOIN Publisher p ON b.PublisherID = p.PublisherID
WHERE b.PublicationYear > 2010;

-- 5. List all authors and the number of books they have written
SELECT a.AuthorName, COUNT(b.BookID) AS NumberOfBooks
FROM Author a
LEFT JOIN Book b ON a.AuthorID = b.AuthorID
GROUP BY a.AuthorID, a.AuthorName;

-- 6. List all publishers and the total price of books they have published
SELECT p.PublisherName, SUM(b.Price) AS TotalPrice
FROM Publisher p
LEFT JOIN Book b ON p.PublisherID = b.PublisherID
GROUP BY p.PublisherID, p.PublisherName;

-- 7. List authors who have not written any books
SELECT a.AuthorName
FROM Author a
LEFT JOIN Book b ON a.AuthorID = b.AuthorID
WHERE b.BookID IS NULL;

-- 8. Display total number of Books and Average Price of every Author
SELECT a.AuthorName, 
       COUNT(b.BookID) AS TotalBooks,
       AVG(b.Price) AS AveragePrice
FROM Author a
LEFT JOIN Book b ON a.AuthorID = b.AuthorID
GROUP BY a.AuthorID, a.AuthorName;

-- 9. List each publisher along with the total number of books they have published, sorted from highest to lowest
SELECT p.PublisherName, COUNT(b.BookID) AS TotalBooks
FROM Publisher p
LEFT JOIN Book b ON p.PublisherID = b.PublisherID
GROUP BY p.PublisherID, p.PublisherName
ORDER BY TotalBooks DESC;

-- 10. Display number of books published each year
SELECT PublicationYear, COUNT(BookID) AS NumberOfBooks
FROM Book
GROUP BY PublicationYear
ORDER BY PublicationYear;

-- =================================
-- PART - B: ADVANCED QUERIES
-- =================================
-- 1. List the publishers whose total book prices exceed 1000, ordered by the total price
SELECT p.PublisherName, SUM(b.Price) AS TotalPrice
FROM Publisher p
JOIN Book b ON p.PublisherID = b.PublisherID
GROUP BY p.PublisherID, p.PublisherName
HAVING SUM(b.Price) > 1000
ORDER BY TotalPrice DESC;

-- 2. List most expensive book for each author, sort it with the highest price
SELECT a.AuthorName, b.Title, b.Price
FROM Author a
JOIN Book b ON a.AuthorID = b.AuthorID
WHERE (a.AuthorID, b.Price) IN (
    SELECT AuthorID, MAX(Price)
    FROM Book
    GROUP BY AuthorID
)
ORDER BY b.Price DESC;

-- =================================
-- PART - C: COMPLEX SCHEMA WITH VALIDATIONS
-- =================================
-- Create tables with proper validation
CREATE TABLE Country (
    Cid INT PRIMARY KEY,
    Cname VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE State (
    Sid INT PRIMARY KEY,
    Sname VARCHAR(50) NOT NULL,
    Cid INT NOT NULL,
    FOREIGN KEY (Cid) REFERENCES Country(Cid)
);

CREATE TABLE District (
    Did INT PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL,
    Sid INT NOT NULL,
    FOREIGN KEY (Sid) REFERENCES State(Sid)
);

CREATE TABLE City_Info (
    CityId INT PRIMARY KEY,
    CityName VARCHAR(50) NOT NULL,
    Did INT NOT NULL,
    FOREIGN KEY (Did) REFERENCES District(Did)
);

CREATE TABLE Dept_Info (
    Did INT PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL
);

CREATE TABLE Emp_Info (
    Eid INT PRIMARY KEY,
    Ename VARCHAR(100) NOT NULL,
    Did INT NOT NULL,
    CityId INT NOT NULL,
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    Experience INT CHECK (Experience >= 0),
    FOREIGN KEY (Did) REFERENCES Dept_Info(Did),
    FOREIGN KEY (CityId) REFERENCES City_Info(CityId)
);

-- Insert 5 records in each table
INSERT INTO Country VALUES
(1, 'India'),
(2, 'USA'),
(3, 'UK'),
(4, 'Canada'),
(5, 'Australia');

INSERT INTO State VALUES
(1, 'Gujarat', 1),
(2, 'Maharashtra', 1),
(3, 'California', 2),
(4, 'Texas', 2),
(5, 'London', 3);

INSERT INTO District VALUES
(1, 'Ahmedabad', 1),
(2, 'Rajkot', 1),
(3, 'Mumbai', 2),
(4, 'Pune', 2),
(5, 'Los Angeles', 3);

INSERT INTO City_Info VALUES
(1, 'Ahmedabad City', 1),
(2, 'Rajkot City', 2),
(3, 'Mumbai City', 3),
(4, 'Pune City', 4),
(5, 'Los Angeles City', 5);

INSERT INTO Dept_Info VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing'),
(5, 'Operations');

INSERT INTO Emp_Info VALUES
(101, 'John Doe', 1, 1, 50000.00, 5),
(102, 'Jane Smith', 2, 2, 45000.00, 3),
(103, 'Robert Brown', 3, 3, 60000.00, 7),
(104, 'Emily Davis', 4, 4, 48000.00, 4),
(105, 'Michael Wilson', 5, 5, 55000.00, 6);

-- Display employee details with location information
SELECT e.Ename, d.Dname, e.Salary, e.Experience, 
       c.CityName, dist.Dname AS District, s.Sname AS State, co.Cname AS Country
FROM Emp_Info e
JOIN Dept_Info d ON e.Did = d.Did
JOIN City_Info c ON e.CityId = c.CityId
JOIN District dist ON c.Did = dist.Did
JOIN State s ON dist.Sid = s.Sid
JOIN Country co ON s.Cid = co.Cid;

-- Try to insert data which violates validation (will fail)
-- Example 1: Negative salary
INSERT INTO Emp_Info VALUES (106, 'Test Employee', 1, 1, -1000.00, 2);

-- Example 2: Negative experience
INSERT INTO Emp_Info VALUES (107, 'Test Employee 2', 1, 1, 1000.00, -2);

-- Example 3: Non-existent foreign key
INSERT INTO Emp_Info VALUES (108, 'Test Employee 3', 99, 1, 1000.00, 2);