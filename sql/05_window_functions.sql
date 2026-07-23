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


-- Query 1: Customers Spending More Than ₹20,000
-- Business Question: Identify customers whose total purchases exceed ₹20,000.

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

-- Query 2: Assign Spending Rank Using ROW_NUMBER()
-- Business Question: Assign a unique serial number to customers based on their total spending in descending order.

select c.CustomerName,
sum(o.Quantity * p.Price) as Totalspent,
row_number() over(order by sum(o.Quantity * p.Price) desc) as row_num
from Orders o 
join Products p ON
o.ProductID = p.ProductID
join Customers c ON
o.CustomerID = c.CustomerID
group by c.CustomerName;

-- Query 3: Rank Products by Price
-- Business Question: Rank all products from the highest price to the lowest.

select ProductName,Price,
rank() over(order by Price desc) as rank_price
from Products;

-- Query 4: Running Total of Revenue
-- Business Question: Calculate the cumulative sales revenue over time.

select o.OrderDate,
(o.Quantity * p.Price) as Revenue,
sum(o.Quantity * p.Price) over(order by o.OrderDate) as Runningtotal
from Orders o
join Products p ON
o.ProductID = p.ProductID;

-- Query 5: Compare Revenue with Previous Order
-- Business Question: Compare each order's revenue with the revenue from the previous order.

select o.OrderDate,
(o.Quantity * p.Price) as Revenue,
lag(o.Quantity * p.Price) over(order by o.OrderDate) as previousrevenue
from Orders o JOIN
Products p ON
o.ProductID = p.ProductID;

-- Query 6: Compare Revenue with Next Order
-- Business Question: Compare each order's revenue with the revenue from the next order.

select o.OrderDate,
(o.Quantity * p.Price) as Revenue,
lead(o.Quantity * p.Price) over(order by o.OrderDate) as nextrevenue
from Orders o JOIN
Products p ON
o.ProductID = p.ProductID;

-- Query 7: Customer Segmentation Using NTILE()
-- Business Question: Divide customers into two spending groups based on their total purchase amount.

select c.CustomerName,
sum(o.Quantity * p.Price) as Totalspent,
ntile(2) over(order by sum(o.Quantity * p.Price) desc) as spending_groups
from Orders o JOIN
Customers c ON
o.CustomerID = c.CustomerID
join Products p ON
o.ProductID = p.ProductID
group by c.CustomerName;

-- Query 8: Highest Revenue Order
-- Business Question: Identify the order that generated the highest revenue.

select o.OrderID,
sum(o.Quantity * p.Price) as Revenue
from Orders o JOIN
Products p ON
o.ProductID = p.ProductID
group by o.OrderID
order by Revenue DESC
limit 1;

-- Query 9: Top Three Customers
-- Business Question: Retrieve the top three customers based on total spending.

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