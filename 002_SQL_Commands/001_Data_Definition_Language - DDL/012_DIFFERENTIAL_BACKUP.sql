
-- Create a Differential Backup of CompanyDB.
BACKUP DATABASE CompanyDB
TO DISK = 'C:\CompanyDB_Diff.bak'
WITH DIFFERENTIAL;
GO
