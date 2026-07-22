/*
==========================================================
Project      : Sales Data Analysis using SQL

File         : 03_analysis_queries.sql

Description  :
This file contains basic SQL queries used to explore
and analyze sales data from the SalesDB database.

SQL Concepts Covered:
• SELECT
• WHERE
• Aggregate Functions (SUM, AVG, COUNT)
• INNER JOIN
• GROUP BY
• ORDER BY
• Subqueries

==========================================================
*/

-- Query 1: View All Customers
-- Business Question: Display all customer records stored in the Customers table.

SELECT * 
from Customers;

-- Query 2: View All Products
-- Business Question: Retrieve all available products and their details.

SELECT *
 FROM Products;

-- Query 3: View All Orders
-- Business Question: Display every order placed by customers.

SELECT * 
from Orders;

-- Query 4: Calculate Total Sales Amount
-- Business Question: Calculate the total revenue generated from all sales.

SELECT SUM(p.Price * o.Quantity) as TotalSales
from Orders o
join Products p 
on o.ProductID = p.ProductID

-- Query 5: Total Quantity sold for each product
-- Business Question: Calculate the total quantity sold for each product.

SELECT p.ProductName,sum(o.Quantity) as Totalquantitysold
from Orders o 
join Products p 
ON o.ProductID = p.ProductID
GROUP BY p.ProductName;

-- Query 6: Top-selling product
-- Business Question: Retrieve top-selling product among all products.

SELECT p.ProductName,sum(o.Quantity) as Totalsold
from Orders o 
join Products p 
ON o.ProductID = p.ProductID
GROUP BY p.ProductName
order by Totalsold desc
limit 1;

-- Query 7: Customer-wise total spending
-- Business Question: Calculate customer-wisw total spending by each customer.

SELECT c.CustomerName,
sum(o.Quantity * p.Price) as Totalspent
from Orders o 
join Customers c 
ON o.CustomerID = c.CustomerID
join Products p 
ON o.ProductID = p.ProductID
group BY c.CustomerName
order by totalspent desc;

-- Query 8: Average product price
-- Business Question: Calculate each product average price.

SELECT avg(Price) as Averageprice
from Products;

-- Query 9: Numbers of orders placed
-- Business Question: Retrieve total number of orders placed.

SELECT count(*) as Totalorders
from Orders;

-- Query 10: Products priced above average
-- Business Question: Retrieve those products which are above average price.

SELECT ProductName,Price
from Products
where Price > (SELECT avg(Price)
from Products
);
