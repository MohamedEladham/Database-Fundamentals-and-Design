
-----------------------------------------------------
-- LIKE Operator
-----------------------------------------------------

-- Search for names that start with 'a'
SELECT FirstName
FROM Employees
WHERE FirstName LIKE 'a%';


-- Search for names that end with 'a'
SELECT FirstName
FROM Employees
WHERE FirstName LIKE '%a';


-- Search for names that contain 'ella'
SELECT FirstName
FROM Employees
WHERE FirstName LIKE '%ella%';


-- The second letter is 'a'
SELECT FirstName
FROM Employees
WHERE FirstName LIKE '_a%';


-- The third letter from the end is 'a'
SELECT FirstName
FROM Employees
WHERE FirstName LIKE '%a__';


-- Start with 'a' and the name has exactly 3 letters
SELECT FirstName
FROM Employees
WHERE FirstName LIKE 'a__';


-- Start with 'a' and the name has at least 2 letters
SELECT FirstName
FROM Employees
WHERE FirstName LIKE 'a_%';


-- Start with 'a' and the name has at least 5 letters
SELECT FirstName
FROM Employees
WHERE FirstName LIKE 'a____%';


-- Count employees in each department
-- Their first name starts with 'a' and BonusPerc is greater than 0
SELECT
    DepartmentID,
    COUNT(*) AS EmpCount
FROM Employees
WHERE FirstName LIKE 'a%'
  AND BonusPerc > 0
GROUP BY DepartmentID
HAVING COUNT(*) > 2;


-----------------------------------------------------
-- Wildcards
-----------------------------------------------------

-- Update employee data for testing LIKE patterns
UPDATE Employees
SET FirstName = 'Mohammed',
    LastName = 'Abu-Hadhoud'
WHERE ID = 285;


UPDATE Employees
SET FirstName = 'Mohammad',
    LastName = 'Maher'
WHERE ID = 286;


-- Search for Mohammed or Mohammad
SELECT ID, FirstName, LastName
FROM Employees
WHERE FirstName LIKE 'Mohamm[ae]d';


-- Search for names that are NOT Mohammed or Mohammad
SELECT ID, FirstName, LastName
FROM Employees
WHERE FirstName NOT LIKE 'Mohamm[ae]d';


-- Search for names starting with 'a', 'b' or 'c'
SELECT ID, FirstName, LastName
FROM Employees
WHERE FirstName LIKE 'a%'
   OR FirstName LIKE 'b%'
   OR FirstName LIKE 'c%';


-- Same search using character list
SELECT ID, FirstName, LastName
FROM Employees
WHERE FirstName LIKE '[abc]%';


-- Search for names starting with any letter from 'a' to 'l'
SELECT ID, FirstName, LastName
FROM Employees
WHERE FirstName LIKE '[a-l]%';
