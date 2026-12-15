

-- Select female employees from Department 1 and sort them by salary.
-- The default sorting order is ASC.
SELECT * FROM Employees
WHERE (DepartmentID = 1 AND Gendor = 'F')
ORDER BY MonthlySalary;


-- Select employee ID, first name, and monthly salary.
SELECT ID, FirstName, MonthlySalary FROM Employees
WHERE DepartmentID = 1;


-- Sort employees by first name.
SELECT ID, FirstName, MonthlySalary FROM Employees
WHERE DepartmentID = 1
ORDER BY FirstName;


-- Sort employees by first name in ascending order.
SELECT ID, FirstName, MonthlySalary FROM Employees
WHERE DepartmentID = 1
ORDER BY FirstName ASC;


-- Sort employees by first name in descending order.
SELECT ID, FirstName, MonthlySalary FROM Employees
WHERE DepartmentID = 1
ORDER BY FirstName DESC;


-- Sort employees by monthly salary in ascending order.
SELECT ID, FirstName, MonthlySalary FROM Employees
WHERE DepartmentID = 1
ORDER BY MonthlySalary;


-- Sort employees by monthly salary in descending order.
SELECT ID, FirstName, MonthlySalary FROM Employees
WHERE DepartmentID = 1
ORDER BY MonthlySalary DESC;


-- Sort employees by first name, then by monthly salary.
SELECT ID, FirstName, MonthlySalary FROM Employees
WHERE DepartmentID = 1
ORDER BY FirstName, MonthlySalary;
