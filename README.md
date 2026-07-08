# 🏪 Retail Sales Data Warehouse using SQL

## 📌 Project Overview

This project demonstrates how to build a **Retail Sales Data Warehouse** using **MySQL**. The raw sales data is transformed into a **Star Schema** consisting of Fact and Dimension tables to support business reporting and analytical queries.

The project also includes:

* Data Cleaning
* ETL Process
* Star Schema Design
* Analytical SQL Queries
* Views
* Window Functions
* Subqueries
* Triggers
* Stored Procedures

---

# 🛠 Technologies Used

* MySQL 8.0
* SQL
* Star Schema
* Data Warehouse Concepts

---

# 📂 Database Structure

## Database

```
Retail_DataWarehouse
```

## Raw Table

```
sales_raw
```

Contains all transactional sales records.

---

# ⭐ Star Schema

## Dimension Tables

### dim_customer

Stores customer information.

Columns:

* customer_key
* Customer_ID
* Customer_Name
* Segment

---

### dim_product

Stores product details.

Columns:

* product_key
* Product_ID
* Product_Name
* Category
* Sub_Category

---

### dim_location

Stores geographical information.

Columns:

* location_key
* City
* State
* Region

---

### dim_date

Stores date attributes.

Columns:

* date_key
* Order_Date
* Year
* Month

---

## Fact Table

### fact_sales

Stores sales transactions.

Measures:

* Sales
* Quantity
* Discount
* Profit

Foreign Keys:

* customer_key
* product_key
* location_key
* date_key

---

# 🔄 ETL Process

The project follows a simple ETL workflow.

### Step 1

Create Raw Sales Table

↓

### Step 2

Load Raw Data

↓

### Step 3

Data Validation

* Check NULL values
* Check duplicate Order IDs

↓

### Step 4

Create Dimension Tables

* Customer
* Product
* Location
* Date

↓

### Step 5

Populate Dimension Tables using DISTINCT records

↓

### Step 6

Create Fact Table

↓

### Step 7

Load Fact Table using JOINs

↓

### Step 8

Generate Reports

---

# 📊 Business Reports

The project includes several analytical reports.

* Total Sales
* Total Profit
* Total Orders
* Category-wise Sales
* Product-wise Sales
* Highest Profit Product
* Customer Revenue
* Segment Analysis
* Monthly Sales Trend
* City-wise Revenue
* Payment Mode Analysis
* Average Sales
* Maximum Sale
* Minimum Sale
* Customer Purchase Analysis

---

# 📈 Advanced SQL Features

## Window Functions

* RANK()
* DENSE_RANK()

Used for:

* Customer Sales Ranking
* Category Ranking

---

## Subqueries

Examples:

* Find sales greater than average sales
* Find customer with highest sale

---

## Views

### category_sales_report

Displays category-wise sales and profit.

### customer_revenue_report

Displays customer revenue and profit.

---

## Triggers

### after_sale_insert

Automatically logs every new sale into the `sales_log` table.

### check_sales

Prevents inserting negative sales values into the fact table.

---

## Stored Procedures

### Get_Total_Sales()

Returns total revenue.

### Category_Report()

Returns category-wise revenue.

---

# 📁 Project Flow

```
sales_raw
     │
     ▼
Data Cleaning
     │
     ▼
Dimension Tables
(Customer)
(Product)
(Location)
(Date)
     │
     ▼
Fact Table
(fact_sales)
     │
     ▼
Business Reports
Views
Stored Procedures
Triggers
Window Functions
```

---

# 📚 SQL Concepts Covered

* DDL
* DML
* Data Warehouse
* Star Schema
* Fact Table
* Dimension Table
* Primary Key
* Foreign Key
* Aggregate Functions
* GROUP BY
* ORDER BY
* JOIN
* DISTINCT
* Views
* Window Functions
* Subqueries
* Triggers
* Stored Procedures
* ETL Concepts

---

# 🎯 Learning Outcomes

Through this project, I learned:

* Designing a Star Schema
* Building Fact and Dimension Tables
* Loading warehouse data using SQL JOINs
* Writing analytical SQL queries
* Using Window Functions for ranking
* Creating reusable Views
* Implementing Triggers for data validation and logging
* Developing Stored Procedures for business reports
* Understanding ETL concepts in a Data Warehouse

---

# 🚀 Future Improvements

* Add Quarter and Week columns in Date Dimension
* Implement Slowly Changing Dimensions (SCD)
* Create Indexes for query optimization
* Add Sales Target and Budget tables
* Build dashboards using Power BI or Tableau
* Automate ETL using Python

---

# 👩‍💻 Author

**Sarmila S**

Aspiring Data Analyst | SQL | Python | Excel | Data Warehousing

This project was developed to practice SQL Data Warehouse concepts, Star Schema modeling, ETL, and analytical reporting.
