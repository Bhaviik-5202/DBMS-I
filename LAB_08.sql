-------------------------------
-- Create Database and Table
-- DATABASE: CSE_3B_303
-- LAB 8: Group By with HAVING and ORDER BY
-------------------------------

CREATE DATABASE LAB_8;
USE LAB_8;

CREATE TABLE SALES_DATA (
    Region VARCHAR(50),
    Product VARCHAR(50),
    Sales_Data INT,
    Year INT
);

-- View Table
SELECT * FROM SALES_DATA;


-------------------------------
-- PART A: Basic Group By Queries
-------------------------------

-- 1. Total Sales Amount by Region
SELECT Region, SUM(Sales_Data) AS Total_Sales
FROM SALES_DATA
GROUP BY Region;

-- 2. Average Sales Amount by Product
SELECT Product, AVG(Sales_Data) AS Average_Sales
FROM SALES_DATA
GROUP BY Product;

-- 3. Maximum Sales Amount by Year
SELECT Year, MAX(Sales_Data) AS Max_Sales
FROM SALES_DATA
GROUP BY Year;

-- 4. Minimum Sales Amount by Region and Year
SELECT Region, Year, MIN(Sales_Data) AS Min_Sales
FROM SALES_DATA
GROUP BY Region, Year;

-- 5. Count of Products Sold by Region
SELECT Region, COUNT(DISTINCT Product) AS Product_Count
FROM SALES_DATA
GROUP BY Region;

-- 6. Sales Amount by Year and Product
SELECT Year, Product, SUM(Sales_Data) AS Total_Sales
FROM SALES_DATA
GROUP BY Year, Product;

-- 7. Regions with Total Sales Greater Than 5000
SELECT Region, SUM(Sales_Data) AS Total_Sales
FROM SALES_DATA
GROUP BY Region
HAVING SUM(Sales_Data) > 5000;

-- 8. Products with Average Sales Less Than 10000
SELECT Product, AVG(Sales_Data) AS Avg_Sales
FROM SALES_DATA
GROUP BY Product
HAVING AVG(Sales_Data) < 10000;

-- 9. Years with Maximum Sales Exceeding 500
SELECT Year, MAX(Sales_Data) AS Max_Sales
FROM SALES_DATA
GROUP BY Year
HAVING MAX(Sales_Data) > 500;

-- 10. Regions with at Least 3 Distinct Products Sold
SELECT Region, COUNT(DISTINCT Product) AS Product_Count
FROM SALES_DATA
GROUP BY Region
HAVING COUNT(DISTINCT Product) >= 3;

-- 11. Years with Minimum Sales Less Than 1000
SELECT Year, MIN(Sales_Data) AS Min_Sales
FROM SALES_DATA
GROUP BY Year
HAVING MIN(Sales_Data) < 1000;

-- 12. Total Sales by Region for Year 2023, Sorted by Total Amount
SELECT Region, SUM(Sales_Data) AS Total_Sales
FROM SALES_DATA
WHERE Year = 2023
GROUP BY Region
ORDER BY Total_Sales;

-- 13. Region Where 'Mobile' Had the Lowest Total Sales (All Years)
SELECT TOP 1
       Region,
       SUM(Sales_Data) AS Total_Mobile_Sales
FROM   SALES_DATA
WHERE  Product = 'Mobile'
GROUP BY Region
ORDER BY Total_Mobile_Sales ASC;


-- 14. Product with the Highest Sales in 2023
SELECT TOP 1
       Product,
       SUM(Sales_Data) AS Total_Sales
FROM   SALES_DATA
WHERE  Year = 2023
GROUP BY Product
ORDER BY Total_Sales DESC;


-- 15. Regions Where 'TV' Sales in 2023 Were Greater Than 1000
SELECT Region, SUM(Sales_Data) AS TV_Sales
FROM SALES_DATA
WHERE Product = 'TV' AND Year = 2023
GROUP BY Region
HAVING SUM(Sales_Data) > 1000;


-------------------------------
-- PART B: More Complex Group By Queries
-------------------------------

-- 1. Count of Orders by Year and Region, Sorted by Year and Region
SELECT Year, Region, COUNT(*) AS Order_Count
FROM SALES_DATA
GROUP BY Year, Region
ORDER BY Year, Region;

-- 2. Regions with Maximum Sales > 1000 in Any Year, Sorted by Region
SELECT Region, MAX(Sales_Data) AS Max_Sales
FROM SALES_DATA
GROUP BY Region
HAVING MAX(Sales_Data) > 1000
ORDER BY Region;

-- 3. Years with Total Sales < 10000, Sorted by Year Descending
SELECT Year, SUM(Sales_Data) AS Total_Sales
FROM SALES_DATA
GROUP BY Year
HAVING SUM(Sales_Data) < 10000
ORDER BY Year DESC;

-- 4. Top 3 Regions by Total Sales in 2024
SELECT TOP 3
       Region,
       SUM(Sales_Data) AS Total_Sales
FROM   SALES_DATA
WHERE  Year = 2024
GROUP BY Region
ORDER BY Total_Sales DESC;


-- 5. Year with the Lowest Total Sales Across All Regions
SELECT Year, SUM(Sales_Data) AS Total_Sales
FROM SALES_DATA
GROUP BY Year
ORDER BY Total_Sales ASC
LIMIT 1;


-------------------------------
-- PART C: Advanced Group By Queries
-------------------------------

-- 1. Products with Avg Sales Between 1000 and 2000, Ordered by Product
SELECT Product, AVG(Sales_Data) AS Avg_Sales
FROM SALES_DATA
GROUP BY Product
HAVING AVG(Sales_Data) BETWEEN 1000 AND 2000
ORDER BY Product;

-- 2. Years with More Than 1 Orders from Each Region
SELECT Year
FROM SALES_DATA
GROUP BY Year
HAVING COUNT(DISTINCT Region) = (SELECT COUNT(DISTINCT Region) FROM SALES_DATA)
   AND (SELECT MIN(cnt) 
        FROM (
            SELECT COUNT(*) AS cnt 
            FROM SALES_DATA AS sd2 
            WHERE sd2.Year = SALES_DATA.Year 
            GROUP BY sd2.Region
        ) AS counts) > 1;

-- 3. Regions with Avg Sales > 1500 in 2023, Sorted Descending
SELECT Region, AVG(Sales_Data) AS Avg_Sales
FROM SALES_DATA
WHERE Year = 2023
GROUP BY Region
HAVING AVG(Sales_Data) > 1500
ORDER BY Avg_Sales DESC;

-- 4. Region-wise Duplicate Products
SELECT Region, Product, COUNT(*) AS Duplicate_Count
FROM SALES_DATA
GROUP BY Region, Product
HAVING COUNT(*) > 1;

-- 5. Year-wise Duplicate Products
SELECT Year, Product, COUNT(*) AS Duplicate_Count
FROM SALES_DATA
GROUP BY Year, Product
HAVING COUNT(*) > 1;
