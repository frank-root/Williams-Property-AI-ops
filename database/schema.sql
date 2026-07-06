-- =========================================================================
-- SYSTEM ARCHITECTURE: WilliamsPropertyOps Database Schema
-- ENGINE: Microsoft SQL Server (T-SQL)
-- MODEL TYPE: Third Normal Form (3NF) Relational Architecture
-- =========================================================================

-- 1. DATABASE INITIALIZATION
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'WilliamsPropertyOps')
BEGIN
    CREATE DATABASE WilliamsPropertyOps;
END;
GO

USE WilliamsPropertyOps;
GO

-- 2. DROP TABLES IN REVERSE ORDER OF DEPENDENCY (For clean re-runs)
IF OBJECT_ID('dbo.MaintenanceTickets', 'U') IS NOT NULL DROP TABLE dbo.MaintenanceTickets;
IF OBJECT_ID('dbo.Leases', 'U') IS NOT NULL DROP TABLE dbo.Leases;
IF OBJECT_ID('dbo.Tenants', 'U') IS NOT NULL DROP TABLE dbo.Tenants;
IF OBJECT_ID('dbo.Units', 'U') IS NOT NULL DROP TABLE dbo.Units;
GO

-- 3. CREATE UNITS TABLE (The Physical Corporate Assets)
CREATE TABLE Units (
    UnitID INT IDENTITY(1,1) PRIMARY KEY,
    UnitNumber VARCHAR(10) NOT NULL UNIQUE,
    Bedrooms INT DEFAULT 1 CHECK (Bedrooms > 0),
    Bathrooms INT DEFAULT 1 CHECK (Bathrooms > 0),
    MonthlyMarketRent DECIMAL(10,2) DEFAULT 1800.00,
    CurrentStatus VARCHAR(20) DEFAULT 'Vacant' 
        CONSTRAINT CK_Units_Status CHECK (CurrentStatus IN ('Vacant', 'Occupied', 'Maintenance'))
);

-- 4. CREATE TENANTS TABLE (The Core Customer Database)
CREATE TABLE Tenants (
    TenantID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    PhoneNumber VARCHAR(15) NOT NULL
);

-- 5. CREATE LEASES TABLE (The Relational Bridge Entity)
CREATE TABLE Leases (
    LeaseID INT IDENTITY(1,1) PRIMARY KEY,
    UnitID INT NOT NULL,
    TenantID INT NOT NULL,
    LeaseStart DATE NOT NULL,
    LeaseEnd DATE NOT NULL,
    ActualRentCharged DECIMAL(10,2) DEFAULT 1800.00,
    SecurityDeposit DECIMAL(10,2) NOT NULL CHECK (SecurityDeposit >= 0),
    IsActive BIT DEFAULT 1,
    
    -- Relational Integrity Constraints
    CONSTRAINT FK_Leases_Units FOREIGN KEY (UnitID) REFERENCES Units(UnitID),
    CONSTRAINT FK_Leases_Tenants FOREIGN KEY (TenantID) REFERENCES Tenants(TenantID),
    CONSTRAINT CK_Lease_Dates CHECK (LeaseEnd > LeaseStart)
);

-- 6. CREATE MAINTENANCE TICKETS TABLE (The Event-Driven Data Pipeline Sink)
CREATE TABLE MaintenanceTickets (
    TicketID INT IDENTITY(1,1) PRIMARY KEY,
    UnitNumber VARCHAR(10) NOT NULL,
    IssueDescription VARCHAR(MAX) NOT NULL,
    Severity VARCHAR(20) NOT NULL 
        CONSTRAINT CK_Tickets_Severity CHECK (Severity IN ('Emergency', 'Urgent', 'Routine')),
    SuggestedAction VARCHAR(MAX) NOT NULL,
    DateCreated DATETIME DEFAULT GETDATE(),
    
    -- Relational Cross-Reference
    CONSTRAINT FK_Tickets_Units FOREIGN KEY (UnitNumber) REFERENCES Units(UnitNumber)
);
GO
