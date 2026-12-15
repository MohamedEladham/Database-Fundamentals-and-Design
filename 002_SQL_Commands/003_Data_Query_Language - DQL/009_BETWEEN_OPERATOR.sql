
-- Select employees whose salary is between 500 and 1000 using AND
SELECT *
FROM Employees
WHERE (MonthlySalary >= 500) AND (MonthlySalary <= 1000);


-- Select employees whose salary is between 500 and 1000 using BETWEEN
SELECT *
FROM Employees
WHERE MonthlySalary BETWEEN 500 AND 1000;
