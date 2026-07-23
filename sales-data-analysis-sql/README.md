# 📊 Sales Data Analysis using SQL

## 📌 Project Overview

This project demonstrates end-to-end SQL data analysis using a sales database. It focuses on designing a relational database, writing SQL queries to solve real-world business problems, and analyzing customer, product, and sales performance.

The project covers SQL concepts from beginner to advanced level, including joins, aggregate functions, subqueries, Common Table Expressions (CTEs), and Window Functions.

---

## 🎯 Objectives

- Design a relational database for sales data.
- Perform data analysis using SQL.
- Generate business insights from sales transactions.
- Practice interview-oriented SQL problems.
- Demonstrate SQL skills through a professional GitHub project.

---

# 🛠 Technologies Used

- **Database:** MySQL
- **SQL IDE:** MySQL Workbench
- **Code Editor:** Visual Studio Code
- **Version Control:** Git
- **Repository Hosting:** GitHub

---

# 📂 Project Structure

```text
sales-analysis-sql/
│
├── README.md
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   ├── 03_analysis_queries.sql
│   ├── 04_advanced_queries.sql
│   ├── 05_window_functions.sql
│   ├── 06_business_queries.sql
│   └── additional_queries.sql
│
├── dataset/
│   ├── customers.csv
│   ├── products.csv
│   └── orders.csv
│
└── screenshots/
    ├── customers_table.png
    ├── products_table.png
    ├── orders_table.png
    ├── total_revenue.png
    ├── customer_spending.png
    ├── monthly_revenue.png
    ├── window_functions.png
    └── customer_classification.png
```

---

# 🗄 Database Schema

The project consists of three tables:

### Customers

| Column | Description |
|---------|-------------|
| CustomerID | Unique customer ID |
| CustomerName | Customer Name |
| City | Customer City |

---

### Products

| Column | Description |
|---------|-------------|
| ProductID | Unique product ID |
| ProductName | Product Name |
| Category | Product Category |
| Price | Product Price |

---

### Orders

| Column | Description |
|---------|-------------|
| OrderID | Unique Order ID |
| CustomerID | Customer placing the order |
| ProductID | Purchased product |
| Quantity | Quantity Ordered |
| OrderDate | Order Date |

---

# 📚 SQL Concepts Covered

### Basic SQL

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING

### Joins

- INNER JOIN
- RIGHT JOIN

### Aggregate Functions

- SUM()
- AVG()
- COUNT()
- MIN()
- MAX()

### Conditional Logic

- CASE Statement

### Subqueries

- Scalar Subqueries
- Nested Queries
- NOT IN

### Common Table Expressions (CTEs)

- WITH Clause

### Window Functions

- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- NTILE()
- LAG()
- LEAD()
- Running Total

---

# 📈 Business Problems Solved

This project answers business questions such as:

- Calculate total sales revenue.
- Identify top spending customers.
- Find the best-selling products.
- Analyze monthly sales performance.
- Calculate revenue by product category.
- Identify premium customers.
- Classify customers using CASE statements.
- Compare sales using Window Functions.
- Calculate running revenue totals.
- Find customers who never purchased specific products.
- Identify products ordered only once.
- Determine the second highest revenue-generating product.

---
## 📸 Sample Outputs

### 1. Customers Table
![Customers Table](screenshots/01_customers_table.png)

### 2. Products Table
![Products Table](screenshots/02_products_table.png)

### 3. Orders Table
![Orders Table](screenshots/03_orders_table.png)

### 4. Total Revenue
![Total Revenue](screenshots/04_total_revenue.png)

### 5. Customer Spending
![Customer Spending](screenshots/05_customer_spending.png)

### 6. Monthly Revenue
![Monthly Revenue](screenshots/06_monthly_revenue.png)

### 7. ROW_NUMBER() Example
![ROW_NUMBER Example](screenshots/07_row_number().png)

### 8. Customer Classification (CASE)
![Customer Classification](screenshots/08_customer_classification.png)


# 🚀 How to Run This Project


### Step 1

Clone the repository

```bash
git clone <repository-link>
```

### Step 2

Open MySQL Workbench.

### Step 3

Execute the SQL files in the following order:

```text
01_create_tables.sql

↓

02_insert_data.sql

↓

03_analysis_queries.sql

↓

04_advanced_queries.sql

↓

05_window_functions.sql

↓

06_business_queries.sql

↓

additional_queries.sql
```

---

# 💡 Key Learnings

During this project, I learned how to:

- Design relational databases.
- Write optimized SQL queries.
- Perform business-oriented data analysis.
- Use Window Functions for advanced analytics.
- Solve interview-oriented SQL problems.
- Organize a professional GitHub project.
- Manage source code using Git and GitHub.

---

# 📁 Dataset

The project uses custom sample datasets stored in the **dataset** folder.

- Customers
- Products
- Orders

---

# 🎯 Skills Demonstrated

- SQL
- MySQL
- Data Analysis
- Database Design
- Business Analytics
- Problem Solving
- Git
- GitHub
- Documentation

---

# 📌 Future Improvements

- Create an interactive dashboard using Excel.
- Build Power BI visualizations.
- Connect MySQL with Python.
- Perform advanced data analysis using Pandas.

---

# 👩‍💻 Author

**Padmavathi Koduru**

Bachelor of Technology (Electronics and Communication Engineering)

Aspiring Data Analyst | SQL | Python | Excel | Git | GitHub

---

⭐ If you found this project useful, feel free to star the repository.