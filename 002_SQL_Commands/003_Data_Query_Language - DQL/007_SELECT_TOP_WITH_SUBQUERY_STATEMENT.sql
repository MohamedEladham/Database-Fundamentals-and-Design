
-- Select the first 10 rows from Employees table
SELECT TOP 10 *
FROM Employees;


-- Select the first 10 rows with specific columns
SELECT TOP 10 FirstName, DepartmentID
FROM Employees;


-- Select the first 10 percent of employees
SELECT TOP 10 PERCENT FirstName, MonthlySalary
FROM Employees;


-- Select employees who have the 3 highest distinct salaries
SELECT FirstName, MonthlySalary
FROM Employees
WHERE MonthlySalary IN
(
    SELECT DISTINCT TOP 3 MonthlySalary
    FROM Employees
    ORDER BY MonthlySalary DESC
)
ORDER BY MonthlySalary DESC;


-- Select employees who have the 3 lowest distinct salaries
SELECT FirstName, MonthlySalary
FROM Employees
WHERE MonthlySalary IN
(
    SELECT DISTINCT TOP 3 MonthlySalary
    FROM Employees
    ORDER BY MonthlySalary ASC
)
ORDER BY MonthlySalary ASC;
