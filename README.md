# SQLProject
A Mini E-Commerce Database Management System developed using MySQL to manage customers, products, categories, orders, and order items. This project demonstrates SQL concepts such as Joins, Aggregate Functions, Subqueries, Views, Stored Procedures, and business data analysis.
# Online Store (Mini E-Commerce) Database Project

## Project Overview
The **Online Store (Mini E-Commerce)** is a database management project developed using MySQL. The main objective of this project is to manage and analyze the operations of an online shopping platform.

It maintains information about customers, product categories, products, customer orders, and order details. SQL queries are used to retrieve, update, manage, and analyze data to generate meaningful business insights.

## Objectives

- To design and implement an e-commerce relational database.
- To manage customer and product information.
- To track customer orders and order details.
- To analyze product sales and customer purchasing behavior.
- To generate business reports using SQL queries.
- To practice advanced SQL concepts.

## Technologies Used

- **Database:** MySQL
- **Tool:** MySQL Workbench
- **Language:** SQL

## Database Structure

The project consists of five tables:

| Table Name | Description |
|---|---|
| Customers | Stores customer details such as name, email, phone, and city. |
| Categories | Stores product category information. |
| Products | Maintains product names, prices, stock quantities, and categories. |
| Orders | Stores customer order details, dates, amounts, and order status. |
| Order_Items | Maintains products purchased, quantities, prices, and subtotals. |

## SQL Concepts Implemented

### 1. Basic SQL Queries
- INSERT statements
- SELECT statements
- WHERE conditions
- Filtering products based on price
- Retrieving customers based on city
- Filtering products based on added date

### 2. Joins
- INNER JOIN
- Combining customer and order information
- Displaying product names with order quantities
- Retrieving product details with category names
- Identifying products purchased by customers

### 3. Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MAX()

### 4. Subqueries
- Finding customers who never placed orders
- Finding products that were never ordered
- Identifying products priced above average
- Finding customers with higher-than-average spending
- Retrieving orders above average order value

### 5. Data Manipulation
- UPDATE statements
- DELETE statements
- Updating product prices and categories
- Updating customer information
- Managing cancelled orders

### 6. Views
Created views for:
- Customer Orders
- Product Categories
- Order Item Details
- Customer Total Spending
- Best-Selling Products

### 7. Stored Procedures
Implemented stored procedures for:
- Inserting new customers
- Updating product prices
- Displaying customer orders
- Calculating total sales
- Listing products by category

## Business Analysis and Reports

The project includes SQL-based business analysis to identify:

1. Top 5 Best-Selling Products
2. Most Frequent Customers
3. Monthly Sales Report
4. Category Generating the Highest Revenue
5. Customer Spending Analysis

## Key Learnings

Through this project, I gained practical experience in:

- Relational database design.
- Creating tables with Primary Keys and Foreign Keys.
- Establishing relationships between tables.
- Writing SQL queries for data retrieval and manipulation.
- Applying Joins, Subqueries, and Aggregate Functions.
- Creating Views and Stored Procedures.
- Performing sales and customer behavior analysis.

## Project Outcome

Successfully developed a relational database for a mini e-commerce platform and implemented SQL queries to manage business data and generate useful reports related to product sales, customer spending, and revenue.

## Future Enhancements

- Develop a front-end interface for the online store.
- Integrate the database with Python.
- Implement customer login and authentication.
- Add payment processing functionality.
- Generate interactive sales dashboards using Power BI.

## Author

**Kathuri Vennela**

GitHub:kathurivennela(https://github.com/kathurivennela)
