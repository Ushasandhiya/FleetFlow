# FleetFlow – Sprint 1 Documentation

## 1. Sprint Overview
Sprint 1 focuses on database design and implementation for the FleetFlow vehicle rental management system.

## 2. Sprint Goal
To create a structured SQL Server database that stores and manages branch, vehicle, customer, rental, maintenance, and invoice information.

## 3. Database Details
- Database Name: FleetFlowDB
- Database: Microsoft SQL Server
- Tool: SQL Server Management Studio (SSMS)

## 4. Tables Created

| Table Name | Purpose |
|---|---|
| Branche | Stores branch details |
| Vehicle | Stores vehicle information |
| Customer | Stores customer information |
| Rental | Stores rental transactions |
| MaintenanceLog | Stores vehicle maintenance records |
| Invoice | Stores invoice and late fee details |

## 5. Relationships
- One branch can have many vehicles.
- One vehicle can have many rental records.
- One customer can have many rentals.
- One vehicle can have many maintenance records.
- One rental can have many invoices.

## 6. Constraints Implemented
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- NOT NULL
- CHECK
- DEFAULT

## 7. Sample Data
Sample records were inserted into all six tables.
The Rental table contains 200 records to satisfy the high-volume data requirement.

## 8. Testing Performed
- Tested duplicate vehicle plate numbers.
- Tested NULL values in required columns.
- Tested negative rental rates.
- Tested invalid foreign key values.
- Verified default values.
- Verified table relationships and record counts.

## 9. Sprint Outcome
The FleetFlow database was successfully created in SQL Server. All six tables, their relationships, constraints, and sample records were implemented and tested.

## 10. Tools Used
- Visual Studio Code
- Microsoft SQL Server
- SQL Server Management Studio
- dbdiagram.io
- Jira