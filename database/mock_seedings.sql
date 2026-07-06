-- =========================================================================
-- DATABASE SEEDING ENGINE: WilliamsPropertyOps Initial Dataset
-- PURPOSE: Populates 3NF schema to generate exact portfolio KPIs
-- TARGET OUTPUT: $12,600 Gross Yield | 12.5% Portfolio Vacancy Barrier
-- =========================================================================

USE WilliamsPropertyOps;
GO

-- 1. SEED PHYSICAL REAL ESTATE FOOTPRINT (8 Distinct Units)
INSERT INTO Units (UnitNumber, Bedrooms, Bathrooms, CurrentStatus) VALUES 
('101', 2, 1, 'Occupied'), 
('102', 2, 1, 'Occupied'),
('103', 2, 1, 'Occupied'), 
('104', 2, 1, 'Occupied'),
('201', 2, 1, 'Occupied'), 
('202', 2, 1, 'Occupied'),
('203', 2, 1, 'Occupied'), 
('204', 2, 1, 'Vacant'); -- Out of 8 units, 1 is vacant (12.5% vacancy rate)
GO

-- 2. SEED CLIENT ACCOUNT RECORDS (8 Registered Tenants)
INSERT INTO Tenants (FirstName, LastName, Email, PhoneNumber) VALUES 
('John', 'Doe', 'john.doe@email.com', '555-0101'),
('Jane', 'Smith', 'jane.smith@email.com', '555-0102'),
('Alex', 'Jones', 'alex.jones@email.com', '555-0103'),
('Robert', 'Miller', 'robert.m@email.com', '555-0104'),
('Michael', 'Davis', 'michael.d@email.com', '555-0105'),
('Emily', 'Wilson', 'emily.w@email.com', '555-0106'),
('David', 'Taylor', 'david.t@email.com', '555-0107'),
('Sarah', 'Thomas', 'sarah.t@email.com', '555-0108');
GO

-- 3. SEED OPERATIONAL REVENUE BRIDGES (7 Active Leases @ $1,800/mo)
-- Note: UnitID 8 (Unit 204) is omitted to enforce the vacant asset barrier
INSERT INTO Leases (UnitID, TenantID, LeaseStart, LeaseEnd, ActualRentCharged, SecurityDeposit, IsActive) VALUES 
(1, 1, '2026-01-01', '2026-12-31', 1800.00, 1800.00, 1), -- Total: $1,800
(2, 2, '2026-01-01', '2026-12-31', 1800.00, 1800.00, 1), -- Total: $3,600
(3, 3, '2026-01-01', '2026-12-31', 1800.00, 1800.00, 1), -- Total: $5,400
(4, 4, '2026-01-01', '2026-12-31', 1800.00, 1800.00, 1), -- Total: $7,200
(5, 5, '2026-01-01', '2026-12-31', 1800.00, 1800.00, 1), -- Total: $9,000
(6, 6, '2026-01-01', '2026-12-31', 1800.00, 1800.00, 1), -- Total: $10,800
(7, 7, '2026-01-01', '2026-12-31', 1800.00, 1800.00, 1); -- Total: $12,600
GO

-- 4. VERIFY REVENUE AND VACANCY MATRIX (Optional Validation Check)
SELECT 
    (SELECT SUM(ActualRentCharged) FROM Leases WHERE IsActive = 1) AS VerifiedGrossRevenue,
    (SELECT COUNT(*) FROM Units WHERE CurrentStatus = 'Vacant') AS VerifiedVacantUnits,
    (CAST((SELECT COUNT(*) FROM Units WHERE CurrentStatus = 'Vacant') AS FLOAT) / 
     CAST((SELECT COUNT(*) FROM Units) AS FLOAT)) * 100 AS VerifiedVacancyPercentage;
GO
