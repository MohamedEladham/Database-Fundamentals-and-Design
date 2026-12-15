
-- Calculate total count, sum, average, minimum and maximum salary
SELECT
    TotalCountSalary = COUNT(MonthlySalary),
    TotalSalary = SUM(MonthlySalary),
    AverageSalary = AVG(MonthlySalary),
    MinSalary = MIN(MonthlySalary),
    MaxSalary = MAX(MonthlySalary)
FROM Employees;


-- Calculate aggregate salary values for DepartmentID 5
SELECT
    TotalCountSalary = COUNT(MonthlySalary),
    TotalSalary = SUM(MonthlySalary),
    AverageSalary = AVG(MonthlySalary),
    MinSalary = MIN(MonthlySalary),
    MaxSalary = MAX(MonthlySalary)
FROM Employees
WHERE DepartmentID = 5;


-- Display all employees
SELECT *
FROM Employees;


-- Count all employee IDs
SELECT TotalCount = COUNT(ID)
FROM Employees;


-- Count employees who have an ExitDate
-- COUNT(column) counts only NOT NULL values
SELECT ResignedEmployees = COUNT(ExitDate)
FROM Employees;
