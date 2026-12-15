

-- Combine FirstName and LastName using column alias
SELECT ID, FullName = FirstName + ' ' + LastName
FROM Employees;


-- Combine FirstName and LastName using AS keyword
SELECT ID, FirstName + ' ' + LastName AS FullName
FROM Employees;


SELECT ID, FirstName + ' ' + LastName AS FullName,
       Age = DATEDIFF(YEAR, DateOfBirth, GETDATE())
FROM Employees;


SELECT ID, FirstName + ' ' + LastName AS FullName, MonthlySalary,
       BonusAmount = MonthlySalary * BonusPerc
FROM Employees;


SELECT ID, FirstName + ' ' + LastName AS FullName, MonthlySalary,
       YearlySalary = MonthlySalary * 12
FROM Employees;


SELECT ID, FirstName + ' ' + LastName AS FullName, MonthlySalary,
       BonusAmount = MonthlySalary * BonusPerc,
       YearlySalary = MonthlySalary * 12
FROM Employees;
