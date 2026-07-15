-- Q1 Show customers who spent more than 20000
with customerspent as (
    select c.CustomerName,
    sum(o.Quantity * p.Price) as Totalspent
    from Orders o 
    join Products p ON
    o.ProductID = p.ProductID
    join Customers c ON
    o.CustomerID = c.CustomerID
    group by c.CustomerName
)
select *
from customerspent
where Totalspent > 20000
order by Totalspent desc;

-- Q2 Assign serial numbers based on highest spending
select c.CustomerName,
sum(o.Quantity * p.Price) as Totalspent,
row_number() over(order by sum(o.Quantity * p.Price) desc) as row_num
from Orders o 
join Products p ON
o.ProductID = p.ProductID
join Customers c ON
o.CustomerID = c.CustomerID
group by c.CustomerName;

-- Q3 Rank price of each item
select ProductName,Price,
rank() over(order by Price desc) as rank_price
from Products;

-- Q4 Running Total
-- Calculate cumulative revenue by orderdate
select o.OrderDate,
(o.Quantity * p.Price) as Revenue,
sum(o.Quantity * p.Price) over(order by o.OrderDate) as Runningtotal
from Orders o
join Products p ON
o.ProductID = p.ProductID;