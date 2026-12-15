
-- Switch to master database.
USE master;
GO

-- Check if the database exists.
IF DB_ID('CompanyDB') IS NOT NULL
BEGIN
    -- Drop the database.
    DROP DATABASE CompanyDB;

    PRINT 'Database dropped successfully.';
END
ELSE
BEGIN
    PRINT 'Database does not exist.';
END
GO
