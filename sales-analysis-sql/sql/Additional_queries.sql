/*

Description : All types are included in these queries

*/

-- Q1 Show customers names who doesn't ordered laptop
select CustomerName
from Customers
where CustomerID NOT IN (
    SELECT CustomerID 
    FROM Orders
    where ProductID = 101
);

-- Q2 Product names which are ordered once
select ProductName,productonce
from (select p.ProductName,p.ProductID,
count(o.ProductID) as productonce
from Orders o 
join Products p 
on o.ProductID = p.ProductID
group by p.ProductName,p.ProductID)t
where productonce = 1;

-- Q3 Customer with highest average order value
select c.CustomerName,
round(avg(o.Quantity * p.Price),2) as averageordervalue
from Orders o
join Customers c
on o.CustomerID = c.CustomerID
join Products p 
on o.ProductID = p.ProductID
group by c.CustomerName
order by averageordervalue desc;

-- Q4 Second highest revenue product
select ProductName,revenue
from (select p.ProductName,
sum(o.Quantity * p.Price) as revenue,
ROW_NUMBER() OVER(order by sum(o.Quantity * p.Price) desc) as rownum
from Orders o 
join Products p 
on o.ProductID = p.ProductID
group by p.ProductName)t
where rownum = 2;

-- Q5 Each customer's first purchase date
select c.CustomerID,
min(o.OrderDate) as firstpurchase
from Orders o 
join Customers c 
on o.CustomerID = c.CustomerID
group by c.CustomerID
order by firstpurchase;
