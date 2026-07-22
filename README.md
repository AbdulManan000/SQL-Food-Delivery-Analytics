# SQL Food Delivery Analytics Project

## Overview

This project simulates the backend database of a food delivery platform using **PostgreSQL**. It demonstrates database design, relational modeling, realistic data generation, SQL querying, and business analytics.

The project is designed as a portfolio project to showcase practical SQL skills used in real-world applications such as food delivery, e-commerce, and business intelligence systems.

The database models the complete ordering process, including customers, riders, restaurants, menu items, orders, ordered items, and payments.

---

# Features

* Relational database design
* Proper use of Primary Keys and Foreign Keys
* Data integrity using constraints
* Realistic seed dataset
* Basic to intermediate SQL queries
* Business insight queries
* Common Table Expressions (CTEs)
* Window Functions
* Aggregate Functions
* Business-oriented reporting

---

# Database Schema

The following diagram shows the relationship between all tables.

> **Schema Diagram**

<img width="677" height="798" alt="screenshot-2026-07-23_02-06-04" src="https://github.com/user-attachments/assets/5688950f-50da-469d-9388-22cc198c8922" />


---

# Database Tables

| Table       | Description                   |
| ----------- | ----------------------------- |
| customers   | Stores customer information   |
| riders      | Stores rider details          |
| restaurants | Stores restaurant information |
| items       | Restaurant menu items         |
| orders      | Customer orders               |
| order_items | Items included in each order  |
| payments    | Payment records               |

---

# Project Structure

```text
Food_Delivery_SQL_Project/

├── sql_scripts
├      ├── schema.sql
├      ├── DATA.sql
├      ├── BASIC_QUERIES.sql
├      ├── Insights_with_adv_sql.sql 
└── README.md
```

---

# Technologies Used

* PostgreSQL
* SQL
* Common Table Expressions (CTEs)
* Window Functions
* Aggregate Functions
* CASE Expressions
* String Functions
* Joins
* Constraints

---

# How to Run

### 1. Create a database

```sql
CREATE DATABASE food_delivery;
```

### 2. Connect to the database

Use pgAdmin or psql and connect to the newly created database.

### 3. Execute the schema

Run:

```text
schema.sql
```

### 4. Populate the database

Run:

```text
DATA.sql
```

### 5. Execute the query files

Run:

```text
BASIC_QUERIES.sql

Insights_with_adv_sql.sql
```

---

# Basic SQL Queries

The project contains a collection of SQL queries covering topics such as:

* Customer spending
* Restaurant performance
* Rider statistics
* Revenue analysis
* Category analysis
* City-wise reports
* Payment reports
* Restaurant ranking
* Customer ranking

These queries demonstrate practical SQL concepts including joins, grouping, filtering, aggregation, subqueries, and CTEs.

---

# Business Insights

The project also includes business-oriented analytical queries that answer practical questions, such as:

* Identifying high-priority customers
* Finding loyal customers
* Detecting peak ordering hours
* Analyzing payment failures
* Finding the best-rated restaurants
* Identifying the most demanded food categories
* Evaluating rider hiring strategies

Each business insight includes:

* Business Problem
* SQL Query
* Business Purpose
* Insight based on the generated seed dataset

---

# SQL Concepts Demonstrated

* Database Design
* Primary Keys
* Foreign Keys
* CHECK Constraints
* UNIQUE Constraints
* CTEs
* Window Functions
* Aggregate Functions
* GROUP BY
* HAVING
* CASE
* Ranking Functions
* Correlated Subqueries
* String Aggregation

---

# Future Improvements

Possible future enhancements include:

* Triggers
* Indexes
* Views
* Materialized Views
* Stored Procedures
* Functions
* Transaction Management
* Query Optimization
* Dashboard Integration (Power BI / Tableau)

---

# Notes

* The seed dataset is automatically generated and is intended for demonstration purposes.
* Business insights are based on the generated dataset and should not be interpreted as real-world operational metrics.
* This project focuses on demonstrating SQL concepts, relational database design, and analytical thinking.

---

# Author

**Abdul Manan**

PostgreSQL • SQL • Database Design • Data Analytics
