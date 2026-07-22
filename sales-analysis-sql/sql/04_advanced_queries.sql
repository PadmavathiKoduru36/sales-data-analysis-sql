/*

Project      : Sales Data Analysis using SQL

File         : 04_advanced_queries.sql

Description  :
This file contains advanced SQL queries used to perform
business analysis on sales data.

SQL Concepts Covered:
• INNER JOIN
• RIGHT JOIN
• GROUP BY
• HAVING
• ORDER BY
• CASE
• Aggregate Functions (SUM, COUNT)
• LIMIT

*/


-- Query 1: Product Generating the Highest Revenue
-- Business Question: Identify the product that generates the highest revenue.

select p.ProductName,sum(p.Price * o.Quantity) as Revenue
from Orders o 
Right join Products p 
ON o.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY Revenue DESC
limit 1;

-- Query 2: Sales by Product Category
-- Business Question: Determine which product category contributes the most revenue.

SELECT p.ProductCategory,
sum(o.Quantity * p.Price) as categorysales
from Orders o
join Products p 
ON o.ProductID = p.ProductID
group by p.ProductCategory
order by categorysales desc;

-- Query 3: High-Value Customers
-- Business Question: Find customers whose total purchases exceed ₹20,000.

SELECT c.CustomerName,
sum(o.Quantity * p.Price) as Totalspent
from Orders o 
join Customers c 
ON o.CustomerID = c.CustomerID
join Products p 
ON o.ProductID = p.ProductID
group by c.CustomerName
having sum(o.Quantity * p.Price) > 20000;

-- Query 4: Premium Products
-- Business Question: Display products with a price greater than ₹10,000.

SELECT ProductName,Price
from Products
where Price > 10000;

-- Query 5: Orders Placed by Each Customer
-- Business Question: Count the total number of orders placed by every customer.

SELECT c.CustomerName,
count(o.OrderID) AS Orderplaced
from Orders o 
join Customers c 
ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerName;

-- Query 6: Monthly Sales Revenue
-- Business Question: Calculate total sales revenue for each month.

SELECT month(o.OrderDate) as month,
sum(o.Quantity * p.Price) as Revenue
from Orders o 
JOIN Products p 
ON o.ProductID = p.ProductID
GROUP BY month(o.OrderDate);

-- Query 7: Product Classification
-- Business Question: Classify products as Premium or Budget based on price.

SELECT ProductName,Price,
CASE 
    when Price >= 10000 then 'Premium'
    else 'Budget'
END as Classified_by_price
from Products
Order by Price desc;

-- Query 8: Highest Priced Product
-- Business Question: Retrieve the most expensive product.

select ProductName,Price
from Products
order by Price DESC
limit 1;

-- Query 9: Lowest Priced Product
-- Business Question: Retrieve the least expensive product.

select ProductName,Price
from Products
order by Price
limit 1;

-- Query 10: Customer Purchase Details
-- Business Question: Display each customer along with the products they purchased and the quantity ordered.

SELECT c.CustomerName,p.ProductName,o.Quantity
from Orders o 
join Customers c 
ON o.CustomerID = c.CustomerID
join Products p
ON o.ProductID = p.ProductID
ORDER BY o.Quantity;
