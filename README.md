# 📊 E-Commerce Sales & Customer Behavior Analysis (SQL)


## 📋 Project Overview

This project involves a comprehensive exploratory data analysis (EDA) using SQL to extract actionable insights from an e-commerce database. The analysis covers three core areas: Customer Demographics, Product Performance, and Sales Trends.

The goal was to transform raw transactional data into meaningful business metrics such as Customer Lifetime Value (CLV), Average Order Value (AOV), and category-specific revenue contributions.

---

## 🗄️ Database Schema

The project utilizes a relational database consisting of three primary tables:

customers: Contains demographic details (Gender, Country, Marital Status, etc.).

products: Product details (Category, Subcategory, Cost, etc.).

sales: Transactional data (Order Date, Shipping Date, Quantity, Sales Amount).

--- 

## 🚀 Key Analysis & Insights

1. Customer Insights
Demographics: Analyzed customer distribution by gender and marital status to identify target segments.

Retention: Identified "Repeat Customers" who have placed more than one order.

Segmentation: Built a custom logic to segment customers into High, Medium, and Low spenders based on their total purchasing power.

2. Sales Performance
Revenue Metrics: Calculated Total Revenue, Average Order Value (AOV), and Customer Lifetime Value (CLV).

Temporal Trends: Analyzed sales growth on a Monthly and Yearly basis to identify seasonality.

Logistics: Calculated the average delivery lead time using DATEDIFF between order and shipping dates.

3. Product Analytics
Category Analysis: Identified which categories and subcategories drive the highest revenue contribution percentage.

Inventory Intelligence: Highlighted "Slow-moving products" (low quantity sold) vs. "High-value products" (high revenue, low volume).

Ranking: Utilized Window Functions (DENSE_RANK) to find the top 3 performing products within every category.

--- 

## 🛠️ Technical Skills Demonstrated

Complex Joins: Utilizing LEFT JOIN and INNER JOIN to aggregate data across multiple tables.

Window Functions: Using OVER(PARTITION BY...), RANK(), and SUM() OVER() for running totals and competitive ranking.

Common Table Expressions (CTEs): Writing clean, readable code for multi-step calculations like revenue contribution.

Aggregation & Filtering: Advanced use of GROUP BY, HAVING, and CASE WHEN statements.

Data Cleaning: Handling nulls using COALESCE and formatting outputs with CONCAT and ROUND.

--- 

## 📂 Query Structure
The analysis script is organized into logical sections:

Basic Exploration: Row counts, distinct values, and table previews.

Univariate Analysis: Total sales, total quantity, and date ranges.

Customer Profiling: Gender splits, marital status percentages, and geographic distribution.

Product Deep-Dive: Revenue per product, category performance, and cost averages.

Advanced Analytics: CLV, AOV, Running Totals, and Customer Segmentation.