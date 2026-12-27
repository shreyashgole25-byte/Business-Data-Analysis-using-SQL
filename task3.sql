create database Dance;
show databases;
use Dance;

CREATE TABLE Customers (customer_id int,
    customer_name CHAR(50),
    city CHAR(30)
);

show tables;

CREATE TABLE Sales (
    sale_id int PRIMARY KEY,
    customer_id int,
    product_name VARCHAR(50),
    amount int,
    sale_date DATE
   
);

show tables;


INSERT INTO Customers VALUES (1, 'Amit', 'Mumbai');
INSERT INTO Customers VALUES (2, 'Priya', 'Pune');
INSERT INTO Customers VALUES (3, 'Rahul', 'Mumbai');
INSERT INTO Customers VALUES (4, 'Sneha', 'Delhi');
INSERT INTO Customers VALUES (5, 'Rohan', 'Pune');

COMMIT;

INSERT INTO Sales VALUES
(101, 1, 'Laptop', 50000, DATE '2026-12-20');

INSERT INTO Sales VALUES
(102, 2, 'Mobile', 25000, DATE '2026-12-21');

INSERT INTO Sales VALUES
(103, 3, 'Headphones', 3000, DATE '2026-12-22');

INSERT INTO Sales VALUES
(104, 4, 'Laptop', 45000, DATE '2026-12-23');

INSERT INTO Sales VALUES
(105, 5, 'Mobile', 20000, DATE '2026-12-24');

COMMIT;

SELECT * FROM Customers;

SELECT * FROM Sales;


SELECT *
FROM Sales
ORDER BY amount DESC;

SELECT product_name,
       SUM(amount) AS total_sales
FROM Sales
GROUP BY product_name;

SELECT c.customer_name,
       c.city,
       s.product_name,
       s.amount
FROM Customers c
JOIN Sales s
ON c.customer_id = s.customer_id;

SELECT SUM(amount) AS total_revenue
FROM Sales;

SELECT product_name,
       SUM(amount) AS total_sales
FROM Sales
GROUP BY product_name
ORDER BY total_sales DESC;




