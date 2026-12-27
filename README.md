# Olist E-Commerce Data Analysis Project

## Project Overview

This project analyzes the Olist Brazilian E-Commerce dataset to understand business performance, customer behavior, sales trends, product performance, and delivery operations.

The goal is to transform raw e-commerce data into meaningful business insights using **Python, SQL, PostgreSQL, and Power BI**. The analysis focuses on identifying business challenges and providing data-driven recommendations to improve operational efficiency and customer satisfaction.

## Business Objectives

- Analyze overall revenue and order performance.
- Identify top-performing products and product categories.
- Understand customer purchasing and repeat-purchase behavior.
- Evaluate delivery performance and late deliveries.
- Analyze customer reviews and satisfaction.
- Identify underperforming products, categories, and sellers.
- Develop actionable business recommendations using data.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas & NumPy | Data manipulation and analysis |
| Matplotlib & Seaborn | Exploratory data analysis and visualization |
| PostgreSQL | Data storage and advanced SQL analysis |
| Power BI | Interactive dashboards and business reporting |
| SQL | Business analysis, aggregations, joins, CTEs, and window functions |

## Dataset

The project uses the Olist Brazilian E-Commerce Public Dataset.

The dataset contains information about:
- Customers
- Orders
- Order items
- Payments
- Products
- Sellers
- Product categories
- Geolocation
- Customer reviews

The original dataset contains multiple related CSV files that were cleaned and prepared for analysis.

## Project Workflow

### 1. Data Cleaning & Preprocessing — Python

- Loaded and inspected the datasets using Pandas.
- Examined missing values and duplicate records.
- Handled data-quality issues.
- Converted date columns into appropriate formats.
- Created additional analytical features.
- Prepared the cleaned dataset for SQL analysis.

### 2. Exploratory Data Analysis — Python

Performed exploratory analysis to understand:

- Sales and revenue trends.
- Product and category performance.
- Customer review distribution.
- Delivery performance.
- Customer purchasing patterns.
- Regional sales distribution.

### 3. SQL Business Analysis — PostgreSQL

Used PostgreSQL to answer business questions through SQL queries involving:

- GROUP BY and HAVING.
- JOIN operations.
- Common Table Expressions (CTEs).
- Subqueries.
- Aggregate functions.
- Window functions.
- RANK, DENSE_RANK, and LAG.
- Customer segmentation.
- Monthly revenue analysis.
- Delivery performance analysis.
- Seller and product performance.

### 4. Power BI Dashboard

Designed a multi-page business dashboard to communicate the findings.

**Page 1 — Executive Overview**
- Total Revenue
- Total Orders
- Total Customers
- Average Order Value
- Average Review Score
- Monthly revenue trends
- Category and regional performance

**Page 2 — Business Challenges & Root Causes**
- Late delivery performance
- Customer satisfaction patterns
- Underperforming products
- Seller performance
- Customer retention patterns
- Revenue trends and declines

**Page 3 — Business Recommendations**
- Recommendations to improve delivery operations.
- Strategies to improve customer satisfaction.
- Customer retention opportunities.
- Product and category improvement strategies.
- Seller performance monitoring.

**Page 4 — Expected Business Impact**
- Key performance indicators to monitor.
- Proposed improvement targets.
- Revenue growth monitoring.
- Delivery and customer satisfaction targets.

*Note: The dataset does not include product costs or operating expenses. Therefore, this project analyzes revenue and business performance rather than claiming actual profit or financial losses.*

## Key Business Questions

1. How is revenue changing over time?
2. Which product categories generate the highest revenue?
3. Which products contribute most to sales?
4. Which states generate the highest revenue?
5. What percentage of delivered orders arrive late?
6. How does delivery performance relate to customer reviews?
7. What percentage of customers make repeat purchases?
8. Which sellers have high sales but comparatively low customer ratings?
9. Which products have high demand but relatively low revenue?
10. What business actions can improve customer experience and operational performance?

## Project Structure

```text
Olist-Ecommerce-Data-Analysis/
│
├── data/
│   └── olist_cleaned_data.csv
│
├── notebooks/
│   └── exploratory_data_analysis.ipynb
│
├── sql/
│   └── business_analysis_queries.sql
│
├── dashboard/
│   └── olist_business_dashboard.pbix
│
├── images/
│   └── dashboard_screenshots/
│
└── README.md
```

*Adjust the folder names and filenames to match the files actually uploaded to your repository.*

## Skills Demonstrated

- Data Cleaning and Preprocessing
- Exploratory Data Analysis (EDA)
- Python for Data Analytics
- PostgreSQL and Advanced SQL
- Business Intelligence
- Power BI Dashboard Development
- KPI Analysis
- Customer Segmentation
- Business Problem Solving
- Data-Driven Recommendations

## Conclusion

This project demonstrates an end-to-end data analytics workflow, starting from raw e-commerce data and progressing through data cleaning, exploratory analysis, SQL-based business investigation, and interactive Power BI reporting.

The objective is not just to visualize data, but to understand business performance, identify operational challenges, and communicate actionable recommendations.

## Author

**Kulkarni Ajanth**

Aspiring Data Analyst | Python | SQL | PostgreSQL | Power BI

GitHub: [ajanth1611](https://github.com/ajanth1611)

