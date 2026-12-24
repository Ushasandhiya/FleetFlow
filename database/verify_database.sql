USE FleetFlowDB;
GO

-- Check record count in all six tables
SELECT 'Branche' AS TableName, COUNT(*) AS TotalRecords FROM Branche
UNION ALL
SELECT 'Vehicle', COUNT(*) FROM Vehicle
UNION ALL
SELECT 'Customer', COUNT(*) FROM Customer
UNION ALL
SELECT 'Rental', COUNT(*) FROM Rental
UNION ALL
SELECT 'MaintenanceLog', COUNT(*) FROM MaintenanceLog
UNION ALL
SELECT 'Invoice', COUNT(*) FROM Invoice;

-- Check vehicle details
SELECT * FROM Vehicle;

-- Check customer details
SELECT * FROM Customer;

-- Check rental details
SELECT * FROM Rental;

-- Check maintenance details
SELECT * FROM MaintenanceLog;

-- Check invoice details
SELECT * FROM Invoice;

-- Check branch details
SELECT * FROM Branche;