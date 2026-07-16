/*

Description : Business queries

*/

-- Q1 What is the total revenue generated
select sum(o.Quantity * p.Price) as Totalrevenue
from Orders o JOIN
Products p ON
o.ProductID = p.ProductID;

-- Q2 Calculate average order value with 2 decimal places
select round(avg(o.Quantity * p.Price),2) as Averageordervalue
from Orders o JOIN
Products p ON
o.ProductID = p.ProductID;

-- Q3 Highest spending customer
select c.CustomerName,
sum(o.Quantity * p.Price) as Totalspent
from Orders o JOIN
Customers c ON
o.CustomerID = c.CustomerID
join Products p ON
o.ProductID = p.ProductID
group by c.CustomerName
order by Totalspent DESC
limit 1;

-- Q4 Highest revenue category
select p.ProductCategory,
sum(o.Quantity * p.Price) as Revenue
from Orders o JOIN
Customers c ON
o.CustomerID = c.CustomerID
join Products p ON
o.ProductID = p.ProductID
group by p.ProductCategory
order by Revenue DESC;

-- Q5 Most frequently ordered product
select p.ProductName,
count(*) as frequentlyordered
from Orders o JOIN
Products p ON
o.ProductID = p.ProductID
group by p.ProductName
order by frequentlyordered desc;

-- Q6 Revenue contribution in percentage
select p.ProductName,
sum(o.Quantity * p.Price) as Revenue,
round(sum(o.Quantity * p.Price) * 100/
(select sum(o1.Quantity * p1.Price)
from Orders o1
join Products p1
on o1.ProductID = p1.ProductID),2) as RevenuePercent
from Orders o JOIN
Products p ON
o.ProductID = p.ProductID
group by p.ProductName
order by RevenuePercent desc;

-- Q7 Customer classification
select CustomerName,Totalspent,
case
    when Totalspent >= 50000 then 'GOLD'
    when Totalspent >= 10000 then 'SILVER'
    else 'BRONGE'
END AS Classified_customers
from (select c.CustomerName,
sum(o.Quantity * p.Price) as Totalspent
from Orders o JOIN
Customers c ON
o.CustomerID = c.CustomerID
join Products p ON
o.ProductID = p.ProductID
group by c.CustomerName)t;

-- Q8 Monthly revenue ranking
select month(OrderDate) as monthNo,
sum(o.Quantity * p.Price) as Revenue,
RANK() OVER(order by sum(o.Quantity * p.Price) DESC) RevenueRank
from Orders o 
JOIN
Products p 
ON o.ProductID = p.ProductID
group by month(OrderDate);

-- Q9 Highest order revenue
select o.OrderID,
(o.Quantity * p.Price) Revenue
from Orders o 
join Products p ON
o.ProductID = p.ProductID
order by Revenue DESC
limit 1;

-- Q10 Top 2 products by revenue
select ProductName,
Revenue
from (select p.ProductName,
sum(o.Quantity * p.Price) Revenue,
ROW_NUMBER() OVER(order by sum(o.Quantity * p.Price) desc) as rownum
from Orders o 
join Products p ON
o.ProductID = p.ProductID
group by p.ProductName)t 
where rownum <= 2;