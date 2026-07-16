/*
Description : Basic queries to extract data of SalesDB

Topics covered :
SELECT
WHERE
GROUP BY 
ORDER BY
AGGREGATE FUNCTIONS
BASIC JOINS

*/

-- Q1 View all customers
SELECT * from Customers;

-- Q2 View all products
SELECT * FROM Products;

-- Q3 View all orders
SELECT * from Orders;

-- Q4 Total Sales Amount
SELECT SUM(p.Price * o.Quantity) as TotalSales
from Orders o
join Products p 
on o.ProductID = p.ProductID

-- Q5 Total Quantity sold for each product
SELECT p.ProductName,sum(o.Quantity) as Totalquantitysold
from Orders o 
join Products p ON o.ProductID = p.ProductID
GROUP BY p.ProductName;

-- Q6 Top-selling product
SELECT p.ProductName,sum(o.Quantity) as Totalsold
from Orders o 
join Products p ON o.ProductID = p.ProductID
GROUP BY p.ProductName
order by Totalsold desc
limit 1;

-- Q7 Customer-wise total spending
SELECT c.CustomerName,
sum(o.Quantity * p.Price) as Totalspent
from Orders o 
join Customers c ON
o.CustomerID = c.CustomerID
join Products p ON
o.ProductID = p.ProductID
group BY c.CustomerName
order by totalspent desc;

-- Q8 Average product price
SELECT avg(Price) as Averageprice
from Products;

-- Q9 Numbers of orders placed
SELECT count(*) as Totalorders
from Orders;

-- Q10 Products priced above average
SELECT ProductName,Price
from Products
where Price > (SELECT avg(Price)
from Products
);
