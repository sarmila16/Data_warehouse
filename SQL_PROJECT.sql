CREATE DATABASE Retail_DataWarehouse;

USE Retail_DataWarehouse;

CREATE TABLE sales_raw
(
Order_ID VARCHAR(20),
Order_Date DATE,
Customer_ID VARCHAR(20),
Customer_Name VARCHAR(50),
Segment VARCHAR(30),
City VARCHAR(50),
State VARCHAR(50),
Region VARCHAR(30),
Product_ID VARCHAR(20),
Product_Name VARCHAR(100),
Category VARCHAR(50),
Sub_Category VARCHAR(50),
Sales DECIMAL(10,2),
Quantity INT,
Discount INT,
Profit DECIMAL(10,2),
Payment_Mode VARCHAR(20)
);

SELECT * FROM sales_raw;

SELECT COUNT(*) 
FROM sales_raw;

-- Check Null Values
SELECT *
FROM sales_raw
WHERE Customer_ID IS NULL
OR Sales IS NULL;

-- Find Duplicate Records
SELECT 
Order_ID,
COUNT(*)
FROM sales_raw
GROUP BY Order_ID
HAVING COUNT(*) > 1;

-- Dimension Tables
CREATE TABLE dim_customer
(
customer_key INT PRIMARY KEY auto_increment,
Customer_ID VARCHAR(20),
Customer_Name VARCHAR(50),
Segment VARCHAR(30)
);

INSERT INTO dim_customer
(
Customer_ID,
Customer_Name,
Segment
)

SELECT DISTINCT

Customer_ID,
Customer_Name,
Segment

FROM sales_raw;

-- Product Dimension
CREATE TABLE dim_product
(
product_key INT PRIMARY KEY auto_increment,
Product_ID VARCHAR(20),
Product_Name VARCHAR(100),
Category VARCHAR(50),
Sub_Category VARCHAR(50)
);

INSERT INTO dim_product
(
Product_ID,
Product_Name,
Category,
Sub_category
)

SELECT DISTINCT

Product_ID,
Product_Name,
Category,
Sub_category

FROM sales_raw;

-- Location Dimension
CREATE TABLE dim_location
(
location_key INT PRIMARY KEY auto_increment,
City VARCHAR(50),
State VARCHAR(50),
Region VARCHAR(30)
);

INSERT INTO dim_location
(
City,
State,
Region
)
SELECT DISTINCT

City,
State,
Region

FROM sales_raw;

-- Date Dimension
CREATE TABLE dim_date
(
date_key INT PRIMARY KEY auto_increment,
Order_Date DATE,
Year INT,
Month INT
);

INSERT INTO dim_date
(
Order_Date,
Year,
Month
)

SELECT DISTINCT

Order_Date,

YEAR(Order_Date),

MONTH(Order_Date)

FROM sales_raw;

-- FACT TABLE
CREATE TABLE fact_sales
(
sales_key INT PRIMARY KEY auto_increment,

customer_key INT,

product_key INT,

location_key INT,

date_key INT,

Sales DECIMAL(10,2),

Quantity INT,

Discount INT,

Profit DECIMAL(10,2),


FOREIGN KEY(customer_key)
REFERENCES dim_customer(customer_key),

FOREIGN KEY(product_key)
REFERENCES dim_product(product_key),

FOREIGN KEY(location_key)
REFERENCES dim_location(location_key),

FOREIGN KEY(date_key)
REFERENCES dim_date(date_key)

);

-- Load Fact Table
INSERT INTO fact_sales
(
customer_key,
product_key,
location_key,
date_key,
Sales,
Quantity,
Discount,
Profit
)

SELECT

c.customer_key,

p.product_key,

l.location_key,

d.date_key,

r.Sales,

r.Quantity,

r.Discount,

r.Profit


FROM sales_raw r


JOIN dim_customer c

ON r.Customer_ID=c.Customer_ID


JOIN dim_product p

ON r.Product_ID=p.Product_ID


JOIN dim_location l

ON r.City=l.City


JOIN dim_date d

ON r.Order_Date=d.Order_Date;

-- Total Sales
SELECT SUM(Sales)
FROM fact_sales;

-- Total Profit
SELECT SUM(Profit)
FROM fact_sales;

-- Total Orders
SELECT COUNT(*)
FROM fact_sales;

-- Category Wise Sales
SELECT
p.Category,
SUM(f.Sales)
FROM fact_sales f
JOIN dim_product p
ON f.product_key=p.product_key
GROUP BY p.Category;

-- Top Selling Product
SELECT
p.Product_Name,
SUM(f.Quantity)
FROM fact_sales f
JOIN dim_product p
ON f.product_key=p.product_key
GROUP BY p.Product_Name
ORDER BY SUM(f.Quantity) DESC;

-- Highest Profit Product
SELECT 
p.Product_Name,
SUM(f.Profit)
FROM fact_sales f
JOIN dim_product p
ON f.product_key=p.product_key
GROUP BY p.Product_Name
ORDER BY SUM(f.Profit) DESC;

-- City Revenue
SELECT
l.City,
SUM(f.Sales)
FROM fact_sales f
JOIN dim_location l
ON f.location_key=l.location_key
GROUP BY l.City;

-- Payment Mode Analysis
SELECT
Payment_Mode,
COUNT(*)
FROM sales_raw
GROUP BY Payment_Mode;

-- Average Sales
SELECT AVG(Sales)
FROM fact_sales;

-- Maximum Sale
SELECT MAX(Sales)
FROM fact_sales;

-- Minimum Sale
SELECT MIN(Sales)
FROM fact_sales;

-- Monthly Trend
SELECT
d.Month,
SUM(f.Sales)
FROM fact_sales f
JOIN dim_date d
ON f.date_key=d.date_key
GROUP BY d.Month;

-- Customer Total Purchase
SELECT
c.Customer_Name,
SUM(f.Sales)
FROM fact_sales f
JOIN dim_customer c
ON f.customer_key=c.customer_key
GROUP BY c.Customer_Name;

-- Segment Analysis
SELECT
c.Segment,
SUM(f.Sales)
FROM fact_sales f
JOIN dim_customer c
ON f.customer_key=c.customer_key
GROUP BY c.Segment;

-- Sub Category Sales
SELECT
p.Sub_Category,
SUM(f.Sales)
FROM fact_sales f
JOIN dim_product p
ON f.product_key=p.product_key
GROUP BY p.Sub_Category;

-- View_Category Sales Report
CREATE VIEW category_sales_report AS
SELECT
p.Category,
SUM(f.Sales) AS Total_Sales,
SUM(f.Profit) AS Total_Profit
FROM fact_sales f
JOIN dim_product p
ON f.product_key = p.product_key
GROUP BY p.Category;

SELECT *
FROM category_sales_report;

-- Customer Revenue Report
CREATE VIEW customer_revenue_report AS
SELECT
c.Customer_Name,
c.Segment,
SUM(f.Sales) AS Revenue,
SUM(f.Profit) AS Profit
FROM fact_sales f
JOIN dim_customer c
ON f.customer_key = c.customer_key
GROUP BY
c.Customer_Name,
c.Segment;

SELECT *
FROM customer_revenue_report;

-- Customer Sales Rank (Top Customers)
SELECT
c.Customer_Name,
SUM(f.Sales) AS Total_Sales,
RANK() OVER(
ORDER BY SUM(f.Sales) DESC
) AS Sales_Rank
FROM fact_sales f
JOIN dim_customer c
ON f.customer_key = c.customer_key
GROUP BY c.Customer_Name;

-- Category wise Ranking
SELECT
p.Category,
SUM(f.Sales) AS Revenue,
DENSE_RANK() OVER(
ORDER BY SUM(f.Sales) DESC
) AS Category_Rank
FROM fact_sales f
JOIN dim_product p
ON f.product_key=p.product_key
GROUP BY p.Category;

-- Find the orders where the sales amount is higher than the average sales
SELECT *
FROM fact_sales
WHERE Sales >
(
SELECT AVG(Sales)
FROM fact_sales
);

-- Highest Sale Customer
SELECT *
FROM dim_customer
WHERE customer_key IN
(
SELECT customer_key
FROM fact_sales
WHERE Sales =
(
SELECT MAX(Sales)
FROM fact_sales
)
);

-- First Log Table Create
CREATE TABLE sales_log
(
log_id INT AUTO_INCREMENT PRIMARY KEY,
message VARCHAR(100),
created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- New Sale Insert Log
DELIMITER //
CREATE TRIGGER after_sale_insert
AFTER INSERT ON fact_sales
FOR EACH ROW
BEGIN
INSERT INTO sales_log(message)
VALUES('New Sale Added');
END //
DELIMITER ;

INSERT INTO fact_sales
(customer_key,product_key,location_key,date_key,Sales,Quantity,Discount,Profit)
VALUES
(1,1,1,1,5000,2,5,1000);

SELECT * FROM sales_log;

-- Prevent Negative Sales
DELIMITER //
CREATE TRIGGER check_sales
BEFORE INSERT ON fact_sales
FOR EACH ROW
BEGIN
IF NEW.Sales < 0 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Sales cannot be negative';
END IF;
END //
DELIMITER ;

-- STORED PROCEDURE
DELIMITER //
CREATE PROCEDURE Get_Total_Sales()
BEGIN
SELECT
SUM(Sales) AS Total_Revenue
FROM fact_sales;
END //
DELIMITER ;

CALL Get_Total_Sales();

-- Category Sales Report
DELIMITER //

CREATE PROCEDURE Category_Report()
BEGIN
SELECT
p.Category,
SUM(f.Sales) AS Revenue
FROM fact_sales f
JOIN dim_product p
ON f.product_key=p.product_key
GROUP BY p.Category;
END //

DELIMITER ;

CALL Category_Report();
