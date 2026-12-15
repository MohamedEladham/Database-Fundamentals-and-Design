
-- Display employee gender as readable text using CASE.
SELECT
    ID,
    FirstName,
    Gender =
    CASE
        WHEN Gender = 'F' THEN 'Female'
        WHEN Gender = 'M' THEN 'Male'
        ELSE 'Unknown'
    END
FROM Employees;


-- Display employee work status based on ExitDate.
SELECT
    ID,
    FirstName,
    WorkStatus =
    CASE
        WHEN ExitDate IS NULL THEN 'Active'
        WHEN ExitDate IS NOT NULL THEN 'Resigned'
        ELSE 'Unknown'
    END
FROM Employees;
