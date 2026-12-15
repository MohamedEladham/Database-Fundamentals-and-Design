
-----------------------------------------------------
-- Having Statement
-----------------------------------------------------

-- HAVING is used to filter grouped results.
-- WHERE cannot directly filter the result of aggregate functions.


-- Filter departments that have more than 100 employees
SELECT
    DepartmentID,
    TotalCount = COUNT(MonthlySalary),
    TotalSum = SUM(MonthlySalary),
    Average = AVG(MonthlySalary),
    MinSalary = MIN(MonthlySalary),
    MaxSalary = MAX(MonthlySalary)
FROM Employees
GROUP BY DepartmentID
HAVING COUNT(MonthlySalary) > 100
ORDER BY DepartmentID;


-- Same result using WHERE with a subquery
SELECT *
FROM
(
    SELECT
        DepartmentID,
        TotalCount = COUNT(MonthlySalary),
        TotalSum = SUM(MonthlySalary),
        Average = AVG(MonthlySalary),
        MinSalary = MIN(MonthlySalary),
        MaxSalary = MAX(MonthlySalary)
    FROM Employees
    GROUP BY DepartmentID
) T1 -- Give a name to the result table
WHERE T1.TotalCount > 100
ORDER BY T1.DepartmentID;
