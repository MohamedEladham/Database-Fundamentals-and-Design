
-----------------------------------------------------
-- EXISTS Operator
-----------------------------------------------------

-- Check if a customer has an order with Amount less than 600
SELECT X = 'yes'
WHERE EXISTS
(
    SELECT *
    FROM Orders
    WHERE CustomerID = 3
      AND Amount < 600
);


-- Get customers who have at least one order with Amount less than 600
SELECT *
FROM Customers T1
WHERE EXISTS
(
    SELECT *
    FROM Orders
    WHERE Orders.CustomerID = T1.CustomerID
      AND Orders.Amount < 600
);


-- Use TOP 1 inside EXISTS
SELECT *
FROM Customers T1
WHERE EXISTS
(
    SELECT TOP 1 *
    FROM Orders
    WHERE CustomerID = T1.CustomerID
      AND Amount < 600
);


-- Use SELECT 1 inside EXISTS
SELECT *
FROM Customers T1
WHERE EXISTS
(
    SELECT 1
    FROM Orders
    WHERE CustomerID = T1.CustomerID
      AND Amount < 600
);


-----------------------------------------------------
-- EXISTS Exercises
-----------------------------------------------------

USE HR_Database;
GO


-- 1 -- Employees in a specific department
-- List all employees who belong to the IT department
SELECT
    e.ID,
    e.FirstName,
    d.Name AS DepName
FROM Employees e
INNER JOIN Departments d
    ON e.DepartmentID = d.ID
WHERE EXISTS
(
    SELECT 1
    FROM Departments
    WHERE Departments.ID = e.DepartmentID
      AND Departments.Name = 'IT'
);


-- 2 -- Employees with high bonus
-- List employees who have a BonusPerc greater than 20%
SELECT
    e.FirstName,
    e.BonusPerc
FROM Employees e
WHERE EXISTS
(
    SELECT 1
    FROM Employees
    WHERE Employees.ID = e.ID
      AND Employees.BonusPerc > 0.20
);


-- 3 -- Employees working in certain countries
-- List employees who work in countries whose name starts with 'U'
SELECT
    e.ID,
    e.FirstName,
    e.LastName,
    c.Name AS CountryName
FROM Employees e
INNER JOIN Countries c
    ON e.CountryID = c.ID
WHERE EXISTS
(
    SELECT 1
    FROM Countries
    WHERE e.CountryID = Countries.ID
      AND Countries.Name LIKE 'U%'
)
ORDER BY e.FirstName;


-- Display all employees
SELECT *
FROM Employees;


-- Get employees working in countries whose name starts with 'U'
-- Using EXISTS without an outer JOIN
SELECT
    e.ID,
    e.FirstName,
    e.LastName
FROM Employees e
WHERE EXISTS
(
    SELECT 1
    FROM Countries c
    WHERE c.ID = e.CountryID
      AND c.Name LIKE 'U%'
)
ORDER BY e.FirstName;
