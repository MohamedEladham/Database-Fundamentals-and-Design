
-----------------------------------------------------
-- INNER JOIN
-----------------------------------------------------

-- Get customers and their order amounts
SELECT
    Customers.CustomerID,
    Customers.Name,
    Orders.Amount AS OrderAmount
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;


-- JOIN is the same as INNER JOIN
SELECT
    Customers.CustomerID,
    Customers.Name,
    Orders.Amount AS OrderAmount
FROM Customers
JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;


-- Join Employees with Departments and Countries
USE HR_Database;

SELECT
    Employees.FirstName + ' ' + Employees.LastName AS FullName,
    Countries.Name AS CountryName,
    Employees.MonthlySalary,
    Departments.Name AS DepName
FROM Employees
INNER JOIN Departments
    ON Employees.DepartmentID = Departments.ID
INNER JOIN Countries
    ON Employees.CountryID = Countries.ID
WHERE Departments.Name = 'Finance'
    AND MonthlySalary > 1000;


-----------------------------------------------------
-- LEFT OUTER JOIN
-----------------------------------------------------

USE Shop_Database;

-- Get all customers, including customers without orders
SELECT
    Customers.CustomerID,
    Customers.Name,
    Orders.Amount
FROM Customers
LEFT OUTER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;


-- LEFT JOIN is the same as LEFT OUTER JOIN
SELECT
    Customers.CustomerID,
    Customers.Name,
    Orders.Amount
FROM Customers
LEFT JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;


-----------------------------------------------------
-- RIGHT JOIN & FULL JOIN
-----------------------------------------------------

-- Get all orders, including orders without matching customers
SELECT
    Customers.CustomerID,
    Customers.Name,
    Orders.Amount
FROM Customers
RIGHT OUTER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;


-- Get all customers and all orders
SELECT
    Customers.CustomerID,
    Customers.Name,
    Orders.Amount
FROM Customers
FULL OUTER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;


-----------------------------------------------------
-- Exercises
-----------------------------------------------------

-- 1 -- Get customer names and their order amounts
SELECT
    Customers.Name,
    Orders.Amount
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;


-- 2 -- Get each customer's total order amount and number of orders
SELECT
    c.CustomerID,
    c.Name,
    SUM(o.Amount) AS TotalAmount,
    COUNT(o.Amount) AS OrdersCount
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.Name;


-- 3 -- Get customers whose total order amount is greater than 300
SELECT
    c.CustomerID,
    c.Name,
    SUM(o.Amount) AS TotalOrdersAmount,
    COUNT(o.Amount) AS OrdersCount
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.Name
HAVING SUM(o.Amount) > 300;


-- 4 -- Get customers who have no orders
SELECT
    c.CustomerID,
    c.Name,
    o.Amount
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;


-- 5 -- Get customers who have at least one order
SELECT
    c.CustomerID,
    c.Name,
    COUNT(o.OrderID) AS TotalOrdersCount
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.Name
HAVING COUNT(o.OrderID) >= 1;


-- 6 -- Get customer name and highest order amount for each customer
SELECT
    c.CustomerID,
    c.Name,
    MAX(o.Amount) AS [Max Amount]
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.Name;


-- 7 -- Get the customer who has the highest total order amount
SELECT TOP 1
    c.CustomerID,
    c.Name,
    SUM(o.Amount) AS TotalOrdersSum
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.Name
ORDER BY TotalOrdersSum DESC;
