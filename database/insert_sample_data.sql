USE FleetFlowDB;
GO

-- 1. Insert Branch records
INSERT INTO Branche (BranchName, City) VALUES
('Chennai Branch', 'Chennai'),
('Coimbatore Branch', 'Coimbatore'),
('Bangalore Branch', 'Bangalore'),
('Hyderabad Branch', 'Hyderabad'),
('Mumbai Branch', 'Mumbai'),
('Pune Branch', 'Pune'),

-- 2. Insert Vehicle records
INSERT INTO Vehicle (PlateNumber, Category, Make, Model, Mileage, BranchID, Status) VALUES
('TN01AB1234', 'Car', 'Hyundai', 'Creta', 15000, 1, 'Available'),
('TN02CD5678', 'Car', 'Maruti', 'Swift', 12000, 1, 'Available'),
('TN03EF9012', 'Van', 'Toyota', 'Innova', 20000, 2, 'Available'),
('TN04GH3456', 'Truck', 'Tata', 'Ace', 25000, 2, 'Available'),
('KA01IJ7890', 'Car', 'Honda', 'City', 18000, 3, 'Available'),
('KA02KL1234', 'Van', 'Mahindra', 'Marazzo', 22000, 3, 'Available'),
('TS01MN5678', 'Truck', 'Ashok Leyland', 'Dost', 30000, 4, 'Available'),
('MH01OP9012', 'Car', 'Kia', 'Seltos', 14000, 5, 'Available'),
('MH02QR3456', 'Van', 'Maruti', 'Eeco', 17000, 5, 'Available'),
('MH03ST7890', 'Truck', 'Tata', '407', 35000, 6, 'Available');

-- 3. Insert Customer records
INSERT INTO Customer (FirstName, LastName, LicenseNumber, Phone) VALUES
('Arun', 'Kumar', 'DL20001', '9876543210'),
('Priya', 'Sharma', 'DL20002', '9876543211'),
('Karthik', 'Raj', 'DL20003', '9876543212'),
('Divya', 'Mohan', 'DL20004', '9876543213'),
('Rahul', 'Verma', 'DL20005', '9876543214'),
('Sneha', 'Ravi', 'DL20006', '9876543215'),
('Vijay', 'Anand', 'DL20007', '9876543216'),
('Meena', 'Devi', 'DL20008', '9876543217'),
('Ajay', 'Kumar', 'DL20009', '9876543218'),
('Nisha', 'Priya', 'DL20010', '9876543219');

-- 4. Insert Rental records
INSERT INTO Rental (VehicleID, CustomerID, StartDate, ExpectedReturnDate, ActualReturnDate, DailyRate) VALUES
(1, 1, '2026-11-01', '2026-11-05', '2026-11-05', 1500),
(2, 2, '2026-11-02', '2026-11-06', '2026-11-06', 1200),
(3, 3, '2026-11-03', '2026-11-07', NULL, 2000),
(4, 4, '2026-11-04', '2026-11-08', '2026-11-09', 1800),
(5, 5, '2026-11-05', '2026-11-09', '2026-11-09', 1600),
(6, 6, '2026-11-06', '2026-11-10', NULL, 2200),
(7, 7, '2026-11-07', '2026-11-11', '2026-11-12', 2500),
(8, 8, '2026-11-08', '2026-11-12', '2026-11-12', 1700),
(9, 9, '2026-11-09', '2026-11-13', NULL, 1300),
(10, 10, '2026-11-10', '2026-11-14', '2026-11-14', 1900);

-- 5. Insert MaintenanceLog records
INSERT INTO MaintenanceLog (VehicleID, ServiceDate, Description, Cost) VALUES
(1, '2026-10-01', 'Oil change', 2500),
(2, '2026-10-02', 'Brake inspection', 1800),
(3, '2026-10-03', 'Engine service', 5000),
(4, '2026-10-04', 'Tyre replacement', 7000),
(5, '2026-10-05', 'Battery replacement', 3500),
(6, '2026-10-06', 'General service', 4000),
(7, '2026-10-07', 'Engine inspection', 3000),
(8, '2026-10-08', 'Oil change', 2200),
(9, '2026-10-09', 'Brake repair', 2800),
(10, '2026-10-10', 'Tyre inspection', 1500);

-- 6. Insert Invoice records
INSERT INTO Invoice (RentalID, TotalAmount, LateFee, IssuedDate) VALUES
(1, 6000, 0, '2026-11-05'),
(2, 4800, 0, '2026-11-06'),
(3, 8000, 0, '2026-11-07'),
(4, 9000, 1800, '2026-11-09'),
(5, 6400, 0, '2026-11-09'),
(6, 8800, 0, '2026-11-10'),
(7, 12500, 2500, '2026-11-12'),
(8, 6800, 0, '2026-11-12'),
(9, 5200, 0, '2026-11-13'),
(10, 7600, 0, '2026-11-14');