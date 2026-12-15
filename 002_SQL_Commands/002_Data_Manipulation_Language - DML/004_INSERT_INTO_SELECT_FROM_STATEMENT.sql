
-- Create Students table.
CREATE TABLE Students
(
    StudentID INT,
    StudentName VARCHAR(50),
    Grade INT
);
GO

-- Insert students.
INSERT INTO Students
VALUES
(1, 'Ahmed', 90),
(2, 'Mona', 85),
(3, 'Omar', 70),
(4, 'Sara', 95);
GO

-- Create ExcellentStudents table.
CREATE TABLE ExcellentStudents
(
    StudentID INT,
    StudentName VARCHAR(50),
    Grade INT
);
GO

-- Copy students with grades 90 or higher.
INSERT INTO ExcellentStudents
SELECT *
FROM Students
WHERE Grade >= 90;
GO

-- Display excellent students.
SELECT * FROM ExcellentStudents;
GO
