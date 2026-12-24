USE FleetFlowDB;
GO
CREATE TABLE Branche (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName NVARCHAR(100) NOT NULL,
    City NVARCHAR(50) NOT NULL
);
CREATE TABLE Vehicle (
    VehicleID INT IDENTITY(1,1) PRIMARY KEY,
    PlateNumber NVARCHAR(20) UNIQUE NOT NULL,
    Category NVARCHAR(30) NOT NULL,
    Make NVARCHAR(50),
    Model NVARCHAR(50),
    Mileage INT DEFAULT 0,
    BranchID INT NOT NULL,
    Status NVARCHAR(20) DEFAULT 'Available',

    FOREIGN KEY (BranchID) REFERENCES Branche(BranchID)
);
CREATE TABLE Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    LicenseNumber NVARCHAR(30) UNIQUE NOT NULL,
    Phone NVARCHAR(20)
);
CREATE TABLE Rental (
    RentalID INT IDENTITY(1,1) PRIMARY KEY,
    VehicleID INT NOT NULL,
    CustomerID INT NOT NULL,
    StartDate DATE NOT NULL,
    ExpectedReturnDate DATE NOT NULL,
    ActualReturnDate DATE,
    DailyRate DECIMAL(10,2) NOT NULL CHECK (DailyRate >= 0),

    FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);
CREATE TABLE MaintenanceLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    VehicleID INT NOT NULL,
    ServiceDate DATE NOT NULL,
    Description NVARCHAR(200),
    Cost DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID)
);
CREATE TABLE Invoice (
    InvoiceID INT IDENTITY(1,1) PRIMARY KEY,
    RentalID INT NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    LateFee DECIMAL(10,2) DEFAULT 0,
    IssuedDate DATE NOT NULL,

    FOREIGN KEY (RentalID) REFERENCES Rental(RentalID)
);
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
ORDER BY TABLE_NAME;
SELECT
    OBJECT_NAME(parent_object_id) AS TableName,
    name AS ForeignKeyName,
    OBJECT_NAME(referenced_object_id) AS ReferencedTable
FROM sys.foreign_keys;
SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
ORDER BY TABLE_NAME;
EXEC sp_columns 'Branche';
EXEC sp_columns 'Vehicle';
EXEC sp_columns 'Customer';
EXEC sp_columns 'Rental';
EXEC sp_columns 'MaintenanceLog';
EXEC sp_columns 'Invoice';
INSERT INTO Branche (BranchName, City)
VALUES
('Chennai Branch', 'Chennai'),
('Coimbatore Branch', 'Coimbatore'),
('Bangalore Branch', 'Bangalore'),
('Hyderabad Branch', 'Hyderabad'),
('Mumbai Branch', 'Mumbai'),
('Pune Branch', 'Pune');
INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, Mileage, BranchID, Status)
VALUES
('TN01AB1234', 'Car', 'Hyundai', 'i20', 12000, 1, 'Available'),
('TN02CD5678', 'Car', 'Maruti', 'Swift', 18000, 1, 'Available'),
('TN03EF9012', 'Van', 'Tata', 'Winger', 25000, 2, 'Available'),
('TN04GH3456', 'Truck', 'Ashok Leyland', 'Dost', 30000, 2, 'Maintenance'),
('KA01IJ7890', 'Car', 'Honda', 'City', 15000, 3, 'Available'),
('KA02KL1234', 'Van', 'Mahindra', 'Supro', 22000, 3, 'Rented'),
('TS01MN5678', 'Truck', 'Tata', 'Ace', 35000, 4, 'Available'),
('MH01OP9012', 'Car', 'Toyota', 'Glanza', 10000, 5, 'Available'),
('MH02QR3456', 'Van', 'Force', 'Traveller', 28000, 5, 'Available'),
('MH03ST7890', 'Truck', 'Eicher', 'Pro', 40000, 6, 'Available');
INSERT INTO Customer
(FirstName, LastName, LicenseNumber, Phone)
VALUES
('Arun', 'Kumar', 'DL20001', '9840123456'),
('Priya', 'Sharma', 'DL20002', '8876543210'),
('Karthik', 'Raj', 'DL20003', '9123456780'),
('Divya', 'Mohan', 'DL20004', '7994561230'),
('Rahul', 'Verma', 'DL20005', '6387654321'),
('Sneha', 'Ravi', 'DL20006', '9567890123'),
('Vijay', 'Anand', 'DL20007', '8245679012'),
('Meena', 'Devi', 'DL20008', '7012345678'),
('Ajay', 'Kumar', 'DL20009', '9345678120'),
('Nisha', 'Priya', 'DL20010', '8765432190');
SELECT * FROM Customer;
SELECT CustomerID, FirstName, LastName FROM Customer;
SELECT VehicleID, PlateNumber FROM Vehicle;
SELECT CustomerID, FirstName, LastName
FROM Customer;
INSERT INTO Rental
(VehicleID, CustomerID, StartDate, ExpectedReturnDate, ActualReturnDate, DailyRate)
VALUES
(1, 1, '2026-12-01', '2026-12-05', '2026-12-05', 1500.00),
(2, 2, '2026-12-02', '2026-12-06', '2026-12-06', 1800.00),
(3, 3, '2026-12-03', '2026-12-08', NULL, 2500.00),
(4, 4, '2026-12-04', '2026-12-07', '2026-12-09', 3000.00),
(5, 5, '2026-12-05', '2026-12-10', NULL, 2000.00),
(6, 6, '2026-12-06', '2026-12-09', '2026-12-09', 2200.00),
(7, 7, '2026-12-07', '2026-12-12', NULL, 2800.00),
(8, 8, '2026-12-08', '2026-12-11', '2026-12-11', 1600.00),
(9, 9, '2026-12-09', '2026-12-14', NULL, 2400.00),
(10, 10, '2026-12-10', '2026-12-15', '2026-12-16', 3200.00);
INSERT INTO MaintenanceLog
(VehicleID, ServiceDate, Description, Cost)
VALUES
(1, '2026-11-15', 'Engine oil change', 2500.00),
(2, '2026-11-20', 'Brake pad replacement', 4500.00),
(3, '2026-11-25', 'Tyre replacement', 8000.00),
(4, '2026-12-01', 'Engine servicing', 6500.00),
(5, '2026-12-03', 'Battery replacement', 5500.00),
(6, '2026-12-05', 'Air conditioning repair', 3200.00),
(7, '2026-12-08', 'General vehicle inspection', 1800.00),
(8, '2026-12-10', 'Wheel alignment', 1500.00),
(9, '2026-12-12', 'Clutch repair', 7200.00),
(10, '2026-12-15', 'Full vehicle servicing', 6000.00);
INSERT INTO Invoice
(RentalID, TotalAmount, LateFee, IssuedDate)
VALUES
(1, 6000.00, 0, '2026-12-05'),
(2, 7200.00, 0, '2026-12-06'),
(3, 12500.00, 0, '2026-12-08'),
(4, 9000.00, 3000.00, '2026-12-09'),
(5, 10000.00, 0, '2026-12-10'),
(6, 6600.00, 0, '2026-12-09'),
(7, 14000.00, 0, '2026-12-12'),
(8, 4800.00, 0, '2026-12-11'),
(9, 12000.00, 0, '2026-12-14'),
(10, 19200.00, 3200.00, '2026-12-16');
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

INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, Mileage, BranchID, Status)
VALUES
('TN01AB1234', 'Car', 'Honda', 'City', 10000, 1, 'Available');
INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, Mileage, BranchID, Status)
VALUES
(NULL, 'Car', 'Honda', 'City', 10000, 1, 'Available');
INSERT INTO Rental
(VehicleID, CustomerID, StartDate, ExpectedReturnDate, DailyRate)
VALUES
(1, 1, '2026-12-20', '2026-12-25', -500);
INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, Mileage, BranchID, Status)
VALUES
('TN99ZZ9999', 'Car', 'Honda', 'City', 10000, 99, 'Available');

INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, BranchID)
VALUES
('TN99ZZ9999', 'Car', 'Honda', 'City', 1);
SELECT * FROM Vehicle
WHERE PlateNumber = 'TN99ZZ9999';

INSERT INTO Invoice
(RentalID, TotalAmount, IssuedDate)
VALUES
(1, 5000.00, '2026-12-23');
SELECT * FROM Invoice
WHERE InvoiceID = (SELECT MAX(InvoiceID) FROM Invoice);
SELECT COUNT(*) AS TotalRentals
FROM Rental;

DECLARE @i INT = 1;
WHILE @i <= 190
BEGIN
    INSERT INTO Rental
    (VehicleID, CustomerID, StartDate, ExpectedReturnDate,
     ActualReturnDate, DailyRate)
    VALUES
    (
        ((@i - 1) % 10) + 1,
        ((@i * 3 - 1) % 10) + 1,
        DATEADD(DAY, -@i, CAST(GETDATE() AS DATE)),
        DATEADD(DAY, -@i + 5, CAST(GETDATE() AS DATE)),
        DATEADD(DAY, -@i + 5, CAST(GETDATE() AS DATE)),
        1000 + ((@i % 10) * 250)
    );

    SET @i = @i + 1;
END;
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