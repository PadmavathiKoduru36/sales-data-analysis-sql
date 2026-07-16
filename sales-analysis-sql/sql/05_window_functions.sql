/*
Description : CTEs, Window functions based queries

Topics Covered : 
CTEs
WINDOW FUNCTIONS
    INTEGER-BASED 
        -ROW_NUMBER()
        -RANK()
        -DENSE_RANK()
        -NTILE()
LAG()
LEAD()

*/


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

-- Q5 Compare each revenue with its previous revenue
select o.OrderDate,
(o.Quantity * p.Price) as Revenue,
lag(o.Quantity * p.Price) over(order by o.OrderDate) as previousrevenue
from Orders o JOIN
Products p ON
o.ProductID = p.ProductID;

-- Q6 Compare each revenue with its next revenue
select o.OrderDate,
(o.Quantity * p.Price) as Revenue,
lead(o.Quantity * p.Price) over(order by o.OrderDate) as nextrevenue
from Orders o JOIN
Products p ON
o.ProductID = p.ProductID;

-- Q7 Split customers into two spending groups
select c.CustomerName,
sum(o.Quantity * p.Price) as Totalspent,
ntile(2) over(order by sum(o.Quantity * p.Price) desc) as spending_groups
from Orders o JOIN
Customers c ON
o.CustomerID = c.CustomerID
join Products p ON
o.ProductID = p.ProductID
group by c.CustomerName;

-- Q8 Highest revenue order
select o.OrderID,
sum(o.Quantity * p.Price) as Revenue
from Orders o JOIN
Products p ON
o.ProductID = p.ProductID
group by o.OrderID
order by Revenue DESC
limit 1;

-- Q9 Top three customers
select c.CustomerName,
sum(o.Quantity * p.Price) as Totalspent
from Orders o JOIN
Customers c ON
o.CustomerID = c.CustomerID
join Products p ON
o.ProductID = p.ProductID
group by c.CustomerName
order by Totalspent DESC
limit 3;