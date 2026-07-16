/*
Description : Inserts data into tables

Skills :
Insert syntax and its error free handling

*/


INSERT INTO Customers VALUES
(1,'Rahul','Hyderabad'),
(2,'Priya','Bangalore'),
(3,'Amit','Chennai'),
(4,'Sneha','Mumbai'),
(5,'Kiran','Delhi');

INSERT INTO Products VALUES
(101,'Laptop','Electronics',55000),
(102,'Mouse','Accessories',800),
(103,'Keyboard','Accessories',1500),
(104,'Monitor','Electronics',12000),
(105,'Headphones','Accessories',2500);

INSERT INTO Orders VALUES
(1001,1,101,1,'2025-01-05'),
(1002,2,102,2,'2025-01-08'),
(1003,1,103,1,'2025-01-12'),
(1004,3,104,1,'2025-02-10'),
(1005,4,105,3,'2025-02-15'),
(1006,5,102,4,'2025-03-01'),
(1007,2,101,1,'2025-03-10'),
(1008,3,105,2,'2025-03-18');
