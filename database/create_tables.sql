USE FleetFlowDB;
GO

-- 1. Branch table
CREATE TABLE Branche (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName NVARCHAR(100) NOT NULL,
    City NVARCHAR(50) NOT NULL
);

-- 2. Vehicle table
CREATE TABLE Vehicle (
    VehicleID INT IDENTITY(1,1) PRIMARY KEY,
    PlateNumber NVARCHAR(20) UNIQUE NOT NULL,
    Category NVARCHAR(30) NOT NULL,
    Make NVARCHAR(50) NOT NULL,
    Model NVARCHAR(50) NOT NULL,
    Mileage INT DEFAULT 0,
    BranchID INT NOT NULL,
    Status NVARCHAR(20) DEFAULT 'Available',
    FOREIGN KEY (BranchID) REFERENCES Branche(BranchID)
);

-- 3. Customer table
CREATE TABLE Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    LicenseNumber NVARCHAR(30) UNIQUE NOT NULL,
    Phone NVARCHAR(20)
);

-- 4. Rental table
CREATE TABLE Rental (
    RentalID INT IDENTITY(1,1) PRIMARY KEY,
    VehicleID INT NOT NULL,
    CustomerID INT NOT NULL,
    StartDate DATE NOT NULL,
    ExpectedReturnDate DATE NOT NULL,
    ActualReturnDate DATE,
    DailyRate DECIMAL(10,2) CHECK (DailyRate >= 0),
    FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

-- 5. MaintenanceLog table
CREATE TABLE MaintenanceLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    VehicleID INT NOT NULL,
    ServiceDate DATE NOT NULL,
    Description NVARCHAR(200),
    Cost DECIMAL(10,2),
    FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID)
);

-- 6. Invoice table
CREATE TABLE Invoice (
    InvoiceID INT IDENTITY(1,1) PRIMARY KEY,
    RentalID INT NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    LateFee DECIMAL(10,2) DEFAULT 0,
    IssuedDate DATE NOT NULL,
    FOREIGN KEY (RentalID) REFERENCES Rental(RentalID)
);