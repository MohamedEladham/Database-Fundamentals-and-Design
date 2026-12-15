
-----------------------------------------------------
-- UNION Operator
-----------------------------------------------------

-- Combine Active Employees and Resigned Employees
-- UNION removes duplicate rows
SELECT *
FROM ActiveEmployees

UNION

SELECT *
FROM ResignedEmployees;


-- UNION removes duplicate rows by default
SELECT *
FROM Departments

UNION

SELECT *
FROM Departments;


-----------------------------------------------------
-- UNION ALL Operator
-----------------------------------------------------

-- UNION ALL keeps duplicate rows
SELECT *
FROM Departments

UNION ALL

SELECT *
FROM Departments;
