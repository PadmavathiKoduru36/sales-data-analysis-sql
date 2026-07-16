/*

Description  : Advanced queries

*/


-- Q1 Which product generates highest revenue
select p.ProductName,sum(p.Price * o.Quantity) as Revenue
from Orders o 
Right join Products p ON
o.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY Revenue DESC;

-- Q2 Which Product category generates more sales
SELECT p.ProductCategory,
sum(o.Quantity * p.Price) as categorysales
from Orders o
join Products p ON
o.ProductID = p.ProductID
group by p.ProductCategory
order by categorysales desc;

-- Q3 Customers who spent more than 20000
SELECT c.CustomerName,
sum(o.Quantity * p.Price) as Totalspent
from Orders o 
join Customers c ON
o.CustomerID = c.CustomerID
join Products p ON
o.ProductID = p.ProductID
group by c.CustomerName
having sum(o.Quantity * p.Price) > 20000;

-- Q4 Products costing more than 10000
SELECT ProductName,Price
from Products
where Price > 10000;

-- Q5 Number of orders placed by each customer
SELECT c.CustomerName,
count(o.OrderID) AS Orderplaced
from Orders o 
join Customers c ON
o.CustomerID = c.CustomerID
GROUP BY c.CustomerName;

-- Q6 Monthly sales by products
SELECT month(o.OrderDate) as month,
sum(o.Quantity * p.Price) as Revenue
from Orders o JOIN
Products p ON
o.ProductID = p.ProductID
GROUP BY month(o.OrderDate);

-- Q7 Classify products as Premium or Budget
SELECT ProductName,Price,
CASE 
    when Price >= 10000 then 'Premium'
    else 'Budget'
END as Classified_by_price
from Products
Order by Price desc;

-- Q8 Highest priced product
select ProductName,Price
from Products
order by Price DESC
limit 1;

-- Q9 Lowest priced product
select ProductName,Price
from Products
order by Price
limit 1;

-- Q10 Customer and their purchased product
SELECT c.CustomerName,p.ProductName,o.Quantity
from Orders o 
join Customers c ON
o.CustomerID = c.CustomerID
join Products p ON
o.ProductID = p.ProductID
ORDER BY o.Quantity;
