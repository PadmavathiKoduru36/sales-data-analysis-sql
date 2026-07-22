/*

Project      : Sales Data Analysis using SQL

File         : Additional_queries.sql

Description  :
This file contains additional interview-oriented SQL
queries solved to strengthen SQL problem-
solving skills.

SQL Concepts Covered:
• Subqueries
• NOT IN
• Aggregate Functions
• ROW_NUMBER()
• Window Functions
• GROUP BY
• ORDER BY
• MIN()
• AVG()

*/

-- Query 1: Customers Who Never Ordered a Laptop
-- Business Question: Identify customers who have never purchased a Laptop.

select CustomerName
from Customers
where CustomerID NOT IN (
    SELECT CustomerID 
    FROM Orders
    where ProductID = 101
);

-- Query 2: Products Ordered Only Once
-- Business Question: Find products that appear exactly once in the Orders table.

select ProductName,productonce
from (select p.ProductName,p.ProductID,
count(o.ProductID) as productonce
from Orders o 
join Products p 
on o.ProductID = p.ProductID
group by p.ProductName,p.ProductID)t
where productonce = 1;

-- Query 3: Customer with Highest Average Order Value
-- Business Question: Calculate the average order value for each customer and rank them from highest to lowest.

select c.CustomerName,
round(avg(o.Quantity * p.Price),2) as averageordervalue
from Orders o
join Customers c
on o.CustomerID = c.CustomerID
join Products p 
on o.ProductID = p.ProductID
group by c.CustomerName
order by averageordervalue desc
limit 1;

-- Query 4: Second Highest Revenue Product
-- Business Question: Identify the product with the second highest revenue.

select ProductName,revenue
from (select p.ProductName,
sum(o.Quantity * p.Price) as revenue,
ROW_NUMBER() OVER(order by sum(o.Quantity * p.Price) desc) as rownum
from Orders o 
join Products p 
on o.ProductID = p.ProductID
group by p.ProductName)t
where rownum = 2;

-- Query 5: First Purchase Date of Each Customer
-- Business Question: Display the earliest purchase date for every customer.

select c.CustomerID,c.CustomerName,
min(o.OrderDate) as firstpurchase
from Orders o 
join Customers c 
on o.CustomerID = c.CustomerID
group by c.CustomerID,c.CustomerName
order by firstpurchase;
