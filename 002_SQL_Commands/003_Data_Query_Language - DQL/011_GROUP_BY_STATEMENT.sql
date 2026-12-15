
-----------------------------------------------------
-- Group By Statement
-----------------------------------------------------

-- This query produces an error because DepartmentID
-- is not included in an aggregate function or GROUP BY.
-- SELECT DepartmentID, COUNT(MonthlySalary)
-- FROM Employees;


-- Calculate salary statistics for each gender
SELECT
    Gendor,
    TotalCountSalary = COUNT(MonthlySalary),
    TotalSumSalary = SUM(MonthlySalary),
    AverageSalary = AVG(MonthlySalary),
    MinSalary = MIN(MonthlySalary),
    MaxSalary = MAX(MonthlySalary)
FROM Employees
GROUP BY Gendor
ORDER BY Gendor;


-----------------------------------------------------
-- Important Questions on Group By Statement
-----------------------------------------------------

-- 1 -- Number of employees in each department
SELECT
    DepartmentID,
    CountTotalEmployees = COUNT(ID)
FROM Employees
GROUP BY DepartmentID
ORDER BY DepartmentID;


-- 2 -- Sum of salaries in each department
SELECT
    DepartmentID,
    TotalSalaries = SUM(MonthlySalary)
FROM Employees
GROUP BY DepartmentID
ORDER BY DepartmentID;


-- 3 -- Lowest salary in each department
SELECT
    DepartmentID,
    MinMonthlySalary = MIN(MonthlySalary)
FROM Employees
GROUP BY DepartmentID
ORDER BY DepartmentID;


-- 4 -- Highest salary in each department
SELECT
    DepartmentID,
    HighestSalary = MAX(MonthlySalary)
FROM Employees
GROUP BY DepartmentID
ORDER BY DepartmentID;


-- 5 -- Most recent hire date in each department
SELECT
    DepartmentID,
    MostRecentHireDate = MAX(HireDate)
FROM Employees
GROUP BY DepartmentID
ORDER BY DepartmentID;


-- 6 -- Oldest hire date in each department
SELECT
    DepartmentID,
    OldestHireDate = MIN(HireDate)
FROM Employees
GROUP BY DepartmentID
ORDER BY DepartmentID;


-- 7 -- Number of employees hired in each year
SELECT
    Year = YEAR(HireDate),
    EmpHiredCount = COUNT(ID)
FROM Employees
GROUP BY YEAR(HireDate)
ORDER BY YEAR(HireDate);


-- 8 -- Display employees hired in a specific year (1994)
SELECT
    Year = YEAR(HireDate),
    ID,
    FirstName,
    HireDate
FROM Employees
WHERE YEAR(HireDate) = 1994;


-- 9 -- Number of employees and average salary in each department
SELECT
    DepartmentID,
    NumberOfEmployees = COUNT(ID),
    AverageSalary = AVG(MonthlySalary)
FROM Employees
GROUP BY DepartmentID
ORDER BY DepartmentID;


-- 10 -- Lowest and highest salary in each department
SELECT
    DepartmentID,
    DepartmentName =
        (SELECT Departments.Name
         FROM Departments
         WHERE Departments.ID = Employees.DepartmentID),
    MinSalary = MIN(MonthlySalary),
    MaxSalary = MAX(MonthlySalary)
FROM Employees
GROUP BY DepartmentID
ORDER BY DepartmentID;


-- 11 -- Number of employees from each country
SELECT
    CountryID,
    CountryName =
        (SELECT Countries.Name
         FROM Countries
         WHERE Countries.ID = Employees.CountryID),
    EmployeesCount = COUNT(ID)
FROM Employees
GROUP BY CountryID
ORDER BY CountryID;


-- 12 -- Sum of bonus percentage for each department
SELECT
    DepartmentID,
    TotalBonusCount = SUM(BonusPerc)
FROM Employees
GROUP BY DepartmentID
ORDER BY DepartmentID;
