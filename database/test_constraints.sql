USE FleetFlowDB;
GO

-- 1. Verify all tables
SELECT * FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

-- 2. Verify primary keys and unique constraints
SELECT *
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS;

-- 3. Verify foreign keys
SELECT *
FROM sys.foreign_keys;

-- 4. Test UNIQUE constraint (expected to fail)
INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, BranchID)
VALUES
('TN01AB1234', 'Car', 'Hyundai', 'i20', 1);

-- 5. Test NOT NULL constraint (expected to fail)
INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, BranchID)
VALUES
(NULL, 'Car', 'Hyundai', 'i20', 1);

-- 6. Test CHECK constraint (expected to fail)
INSERT INTO Rental
(VehicleID, CustomerID, StartDate, ExpectedReturnDate, DailyRate)
VALUES
(1, 1, '2026-12-01', '2026-12-05', -500);

-- 7. Test FOREIGN KEY constraint (expected to fail)
INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, BranchID)
VALUES
('TN88XX1234', 'Car', 'Honda', 'City', 99);

-- 8. Verify Vehicle DEFAULT values
SELECT VehicleID, PlateNumber, Mileage, Status
FROM Vehicle
WHERE PlateNumber = 'TN99ZZ9999';

-- 9. Verify Invoice DEFAULT value
SELECT InvoiceID, RentalID, LateFee
FROM Invoice
WHERE InvoiceID = (SELECT MAX(InvoiceID) FROM Invoice);

-- 10. Verify record counts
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