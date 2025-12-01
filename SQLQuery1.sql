CREATE Database BloomField_GardenCentre;

Use BloomField_GardenCentre;

--Customer--
Create Table Customers(
	CustomerID Varchar(10) Primary Key NOT NULL,
	CustomerName Varchar(30),
	Address Varchar (200),
	ContactNumber Varchar (15),
	Email Varchar(50),
);

Select * From Customers;


DROP TABLE Customers;





--Inventory--
Create Table Inventory(
	ProductID Varchar (10) PRIMARY KEY NOT NULL,
    ProductName Varchar(30),
	Stock Int,
    UnitPrice Decimal(10,2),
	ProductType Varchar(30),
    Description Varchar(400)
);

Select * from Inventory;


Drop table Inventory;






--Events--
Create Table Events(
	EventID Varchar (10)  Primary key  NOT NULL,
	EventTitle Varchar (30),    
	EventType Varchar (30),    
	Date Date,    
	Time Time,
	Location Varchar (200),
	ExpectedAttendance Int,
	Description Varchar  (400)  
);

Select * From Events;


Drop Table Events;





--Suppliers--
Create Table Suppliers(
	SupplierID Varchar (10) Primary Key NOT NULL,
	SupplierName Varchar (30),
	Address Varchar (200),
	ContactNumber Int,
	Email  Varchar  (50),
);

Select * From Suppliers;


Drop table Suppliers;





-- Roles --
Create table Roles(
	RoleID Varchar (10) Primary Key NOT NULL,
	TrainingRecord Varchar (200),
	Qualification Varchar (400),
	RoleTitle Varchar (100)
);


Select * from Roles;


Drop table Roles;





--employees--
CREATE TABLE Employees (
    EmployeeID Varchar(10) PRIMARY KEY NOT NULL,
	EmployeeName Varchar(30),
    RoleID Varchar (10),
	WorkHour Int,
	ContactNumber Int,
    Email Varchar (50),
    Address Varchar (200),
	NRC Varchar (30),
	FOREIGN KEY (RoleID) REFERENCES Roles(RoleID)
);

Select * From Employees;


Drop table Employees;





--Sales--
Create Table Sales (
	SaleID Varchar(10) Primary Key NOT NULL,
    CustomerID Varchar(10) NOT NULL,
    EmployeeID Varchar(10) NOT NULL,
	SaleDate Date NOT NULL,
	TotalPrice Decimal(10,2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

Select * From Sales;


Drop table Sales;





--Purchase--
Create Table Purchases(
	PurchaseID Varchar(10) PRIMARY KEY NOT NULL,
	SupplierID Varchar(10) NOT NULL,
    EmployeeID Varchar(10) NOT NULL,
    PurchaseDate DATE,
    TotalPrice Decimal(10,2),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

Select * from Purchases;


Drop table Purchases;





--Sale Transactions--
CREATE TABLE SalesTransactions (
    SaleID Varchar(10) NOT NULL,
    ProductID Varchar(10) NOT NULL,
	SaleQuantity INT,
    SaleUnitPrice Decimal(10,2),
	PRIMARY KEY (SaleID, ProductID),
    FOREIGN KEY (SaleID) REFERENCES Sales(SaleID),
    FOREIGN KEY (ProductID) REFERENCES Inventory(ProductID)
);

Select * from SalesTransactions;


Drop table SalesTransactions;




--Employee Assign --
CREATE TABLE EmployeeAssigns (
    EmployeeID Varchar(10) NOT NULL,
    EventID Varchar(10) NOT NULL,
    AssignedDate Date,
	AssignedRole Varchar(15),
	PRIMARY KEY (EventID, EmployeeID),
    FOREIGN KEY (EventID) REFERENCES Events(EventID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

Select * from EmployeeAssigns;

Drop table EmployeeAssigns;





--Registers--
CREATE TABLE Registers (
    CustomerID Varchar(10) NOT NULL,
	EventID Varchar(10) NOT NULL,
    RegisterDate DATE,
	NumOfAttendees Int,
	PRIMARY KEY (CustomerID, EventID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
	FOREIGN KEY (EventID) REFERENCES Events(EventID)
);

Select * from Registers;


drop table Registers;





--Purchase Details --
CREATE TABLE PurchaseDetails (
    PurchaseID VARCHAR(10) NOT NULL,
    ProductID VARCHAR(10) NOT NULL,
    PurchaseQuantity INT,
    PurchaseUnitPrice DECIMAL(10,2),
	PRIMARY KEY (ProductID, PurchaseID),
    FOREIGN KEY (ProductID) REFERENCES Inventory(ProductID),
    FOREIGN KEY (PurchaseID) REFERENCES Purchases(PurchaseID)
);

Select * from PurchaseDetails;


Drop table PurchaseDetails;


-- Customers
INSERT INTO Customers (CustomerID, CustomerName, Address, ContactNumber, Email) VALUES
('C001', 'John Smith', '123 Main St, Anytown', '09123456789', 'john.smith@email.com'),
('C002', 'Jane Doe', '456 Oak Ave, Anytown', '09123456790', 'jane.doe@email.com'),
('C003', 'Peter Jones', '789 Pine Blvd, Anytown', '09123456791', 'peter.jones@email.com'),
('C004', 'Mary Brown', '101 Maple Dr, Anytown', '09123456792', 'mary.brown@email.com'),
('C005', 'David Green', '112 Elm Ct, Anytown', '09123456793', 'david.green@email.com');


SELECT * FROM Customers;

Delete From Customers;


PRINT 'Inserting data into Customers...';
INSERT INTO Customers (CustomerID, CustomerName, Address, ContactNumber, Email) VALUES
('C001', 'Alice Wonderland', '101 Garden Lane, Anytown', '09123456789', 'alice.w@email.com'),
('C002', 'Bob TheGardener', '202 Flower St, Anytown', '09123456790', 'bob.g@email.com'),
('C003', 'Charlie Greenfinger', '303 Tree Rd, Anytown', '09123456791', 'charlie.gf@email.com'),
('C004', 'Diana Blossom', '404 Sunny Blvd, Anytown', '09123456792', 'diana.b@email.com'),
('C005', 'Ethan Root', '505 Vine Ct, Anytown', '09123456793', 'ethan.r@email.com'),
('C006', 'Fiona Leaf', '606 Pond Ave, Anytown', '09123456794', 'fiona.l@email.com'),
('C007', 'George Spade', '707 Soil Way, Anytown', '09123456795', 'george.s@email.com'),
('C008', 'Hannah Bloom', '808 Petal Path, Anytown', '09123456796', 'hannah.b@email.com'),
('C009', 'Ivan Branch', '909 Nest Nook, Anytown', '09123456797', 'ivan.b@email.com'),
('C010', 'Jasmine Petal', '1010 Dew Drop Dr, Anytown', '09123456798', 'jasmine.p@email.com');
GO


SELECT * FROM Customers;
GO


PRINT 'Inserting data into Inventory...';
INSERT INTO Inventory (ProductID, ProductName, Stock, UnitPrice, ProductType, Description) VALUES
('P001', 'Rose Bush Red', 45, 15.50, 'Plant', 'Classic red rose bush, low maintenance'),
('P002', 'Ergo Garden Trowel', 115, 20.00, 'Gardening Tool', 'Ergonomic trowel for comfortable digging'),
('P003', 'Organic Potting Mix 10L', 180, 10.00, 'Accessory', 'Nutrient-rich mix for healthy plant growth'),
('P004', 'Sunflower Seeds Giant', 140, 3.50, 'Plant', 'Seeds for growing large sunflowers'),
('P005', 'Steel Garden Fork', 75, 35.00, 'Gardening Tool', 'Durable fork for turning soil'),
('P006', 'Slug Pellets Organic', 90, 7.50, 'Accessory', 'Eco-friendly slug control'),
('P007', 'Lavender Plant', 60, 12.00, 'Plant', 'Fragrant lavender plant'),
('P008', 'Pruning Shears', 100, 28.00, 'Gardening Tool', 'Sharp shears for clean cuts'),
('P009', 'Watering Timer', 55, 18.00, 'Accessory', 'Automatic timer for watering systems'),
('P010', 'Strawberry Plant', 70, 8.00, 'Plant', 'Sweet and easy-to-grow strawberry plant');
GO


SELECT * FROM Inventory;
GO

PRINT 'Inserting data into Events...';
INSERT INTO Events (EventID, EventTitle, EventType, Date, Time, Location, ExpectedAttendance, Description) VALUES
('E001', 'Summer Flower Workshop', 'Workshop', '2025-06-10', '10:00:00', 'Workshop Area 1', 35, 'Learn to create beautiful summer flower arrangements'),
('E002', 'Kids Bug Hunt', 'Event', '2025-06-15', '14:00:00', 'Outdoor Kids Zone', 60, 'Fun and educational bug hunting for children'),
('E003', 'Container Gardening Basics', 'Workshop', '2025-06-21', '11:00:00', 'Workshop Area 2', 30, 'Tips and tricks for successful container gardening'),
('E004', 'Garden Photography Walk', 'Event', '2025-06-28', '09:30:00', 'Garden Paths', 20, 'Capture the beauty of the garden centre'),
('E005', 'Herb Garden Workshop', 'Workshop', '2025-07-05', '10:00:00', 'Workshop Area 1', 40, 'Grow your own culinary and medicinal herbs'),
('E006', 'BBQ & Garden Party', 'Event', '2025-07-12', '15:00:00', 'Outdoor Patio', 120, 'Annual summer celebration with food and music'),
('E007', 'Attracting Butterflies', 'Workshop', '2025-07-19', '13:00:00', 'Workshop Area 2', 25, 'Learn which plants attract pollinators'),
('E008', 'Kids Potting Class', 'Event', '2025-07-20', '11:00:00', 'Outdoor Kids Zone', 50, 'Children plant their own seeds to take home'),
('E009', 'Composting Masterclass', 'Workshop', '2025-07-26', '10:30:00', 'Composting Area', 30, 'Advanced techniques for home composting'),
('E010', 'Late Summer Garden Tour', 'Event', '2025-07-27', '14:00:00', 'Garden Paths', 45, 'Guided tour of the garden centre''s summer displays');
GO

SELECT * FROM Events;
GO


PRINT 'Inserting data into Suppliers...';
INSERT INTO Suppliers (SupplierID, SupplierName, Address, ContactNumber, Email) VALUES
('S001', 'GreenScape Nurseries', '10 Nursery Way, Plant City', '1012345670', 'info@greenscapenurseries.com'),
('S002', 'ToolMaster Co.', '25 Tool St, Craft Town', '1012345671', 'sales@toolmaster.com'),
('S003', 'Accessory World Ltd.', '40 Gadget Rd, Supply Ville', '1012345672', 'contact@accessoryworld.net'),
('S004', 'Seed Emporium', '55 Seed Lane, Sprout City', '1012345673', 'support@seedemporium.org'),
('S005', 'Organic Goods Inc.', '70 Organic Blvd, Eco Town', '1012345674', 'hello@organicgoods.com'),
('S006', 'Floral Imports', '85 Bloom Ave, Flower Haven', '1012345675', 'orders@floralimports.net'),
('S007', 'Irrigation Solutions', '100 Water Way, Flow City', '1012345676', 'sales@irrigationsolutions.com'),
('S008', 'Hardscape Supply', '115 Stone Circle, Rock Ridge', '1012345677', 'info@hardscapesupply.com'),
('S009', 'Pest Control Pros', '130 Bug Off Rd, Defense Town', '1012345678', 'contact@pestcontrolpros.com'),
('S010', 'Furniture & Decor Co.', '145 Patio Place, Comfort Corner', '1012345679', 'sales@furnituredecor.net');
GO

SELECT * FROM Suppliers;
GO

PRINT 'Inserting data into Roles...';
INSERT INTO Roles (RoleID, TrainingRecord, Qualification, RoleTitle) VALUES
('R001', 'Completed Sales Training 2024', 'Retail Certificate', 'Sales Associate'),
('R002', 'Completed Horticulture Training 2023', 'Diploma in Horticulture', 'Plant Specialist'),
('R003', 'Event Management Training 2024', 'Certificate in Event Coordination', 'Events Coordinator'),
('R004', 'Inventory Management Training 2023', 'Supply Chain Certification', 'Inventory Manager'),
('R005', 'Advanced Database Admin 2024', 'Computer Science Degree', 'Database Administrator');
GO

SELECT * FROM Roles;
GO


PRINT 'Inserting data into Employees...';
INSERT INTO Employees (EmployeeID, EmployeeName, RoleID, WorkHour, ContactNumber, Email, Address, NRC) VALUES
('E001', 'Liam Chen', 'R001', 40, '1012345001', 'liam.c@email.com', '111 Oak St, Anytown', '123456789010'),
('E002', 'Olivia Garcia', 'R002', 35, '1012345002', 'olivia.g@email.com', '222 Pine Ave, Anytown', '123456789011'),
('E003', 'Noah Kim', 'R003', 45, '1012345003', 'noah.k@email.com', '333 Maple Dr, Anytown', '123456789012'),
('E004', 'Emma Patel', 'R004', 38, '1012345004', 'emma.p@email.com', '444 Elm Ct, Anytown', '123456789013'),
('E005', 'Sophia Lee', 'R001', 40, '1012345005', 'sophia.l@email.com', '555 Birch St, Anytown', '123456789014'),
('E006', 'Jackson Wang', 'R002', 36, '1012345006', 'jackson.w@email.com', '666 Cedar Rd, Anytown', '123456789015'),
('E007', 'Ava Martinez', 'R001', 30, '1012345007', 'ava.m@email.com', '777 Spruce Ln, Anytown', '123456789016'),
('E008', 'Lucas Nguyen', 'R005', 40, '1012345008', 'lucas.n@email.com', '888 Fir Bvld, Anytown', '123456789017'),
('E009', 'Mia Brown', 'R003', 42, '1012345009', 'mia.b@email.com', '999 Poplar Ct, Anytown', '123456789018'),
('E010', 'Elijah Davis', 'R004', 37, '1012345010', 'elijah.d@email.com', '101 Pine St, Anytown', '123456789019');
GO

SELECT * FROM Employees;
GO

PRINT 'Inserting data into Sales (TotalPrice calculated)...';
INSERT INTO Sales (SaleID, CustomerID, EmployeeID, SaleDate, TotalPrice) VALUES
('SL001', 'C001', 'E001', '2025-06-01', 43.00),
('SL002', 'C002', 'E005', '2025-06-01', 83.00),
('SL003', 'C003', 'E007', '2025-06-02', 17.50),
('SL004', 'C004', 'E001', '2025-06-03', 68.00),
('SL005', 'C005', 'E005', '2025-06-03', 34.00),
('SL006', 'C006', 'E007', '2025-06-04', 31.00),
('SL007', 'C007', 'E001', '2025-06-05', 53.00),
('SL008', 'C008', 'E005', '2025-06-05', 30.00),
('SL009', 'C009', 'E007', '2025-06-06', 48.00),
('SL010', 'C010', 'E001', '2025-06-06', 47.00);
GO


SELECT * FROM Sales;
GO

PRINT 'Inserting data into SalesTransactions (using matching UnitPrice)...';
INSERT INTO SalesTransactions (SaleID, ProductID, SaleQuantity, SaleUnitPrice) VALUES
('SL001', 'P001', 1, 15.50),
('SL001', 'P003', 2, 10.00),
('SL001', 'P006', 1, 7.50), 
('SL002', 'P002', 1, 20.00),
('SL002', 'P005', 1, 35.00),
('SL002', 'P008', 1, 28.00),
('SL003', 'P004', 5, 3.50),
('SL004', 'P007', 2, 12.00),
('SL004', 'P008', 1, 28.00),
('SL004', 'P010', 2, 8.00), 
('SL005', 'P010', 3, 8.00),
('SL005', 'P003', 1, 10.00),
('SL006', 'P001', 2, 15.50),
('SL007', 'P005', 1, 35.00),
('SL007', 'P009', 1, 18.00), 
('SL008', 'P006', 4, 7.50),
('SL009', 'P002', 1, 20.00),
('SL009', 'P008', 1, 28.00), 
('SL010', 'P004', 10, 3.50),
('SL010', 'P007', 1, 12.00); 
GO


SELECT * FROM SalesTransactions;
GO



PRINT 'Inserting data into Purchases...';
INSERT INTO Purchases (PurchaseID, SupplierID, EmployeeID, PurchaseDate, TotalPrice) VALUES
('PH001', 'S001', 'E004', '2025-05-10', 870.00),
('PH002', 'S002', 'E010', '2025-05-11', 1160.00),
('PH003', 'S003', 'E004', '2025-05-12', 1700.00),
('PH004', 'S004', 'E010', '2025-05-13', 410.00),
('PH005', 'S005', 'E004', '2025-05-14', 630.00);
GO


SELECT * FROM Purchases;
GO

PRINT 'Inserting data into PurchaseDetails...';
INSERT INTO PurchaseDetails (PurchaseID, ProductID, PurchaseQuantity, PurchaseUnitPrice) VALUES
('PH001', 'P001', 50, 12.00),
('PH001', 'P007', 30, 9.00),  
('PH002', 'P002', 40, 15.00),
('PH002', 'P005', 20, 28.00),
('PH003', 'P003', 100, 7.00), 
('PH003', 'P008', 50, 20.00), 
('PH004', 'P004', 80, 2.00),  
('PH004', 'P010', 50, 5.00),  
('PH005', 'P006', 60, 4.00),  
('PH005', 'P009', 30, 13.00); 
GO


SELECT * FROM PurchaseDetails;
GO



PRINT 'Inserting data into EmployeeAssigns...';
INSERT INTO EmployeeAssigns (EmployeeID, EventID, AssignedDate, AssignedRole) VALUES
('E002', 'E001', '2025-06-10', 'Horticulturist'),
('E005', 'E001', '2025-06-10', 'Assistant'),
('E003', 'E002', '2025-06-15', 'Coordinator'),
('E001', 'E002', '2025-06-15', 'Support'),
('E002', 'E003', '2025-06-21', 'Assistant'),
('E006', 'E003', '2025-06-21', 'Horticulturist'),
('E003', 'E004', '2025-06-28', 'Guide'),
('E009', 'E004', '2025-06-28', 'Assistant'),
('E002', 'E005', '2025-07-05', 'Horticulturist'),
('E005', 'E005', '2025-07-05', 'Assistant');
GO


SELECT * FROM EmployeeAssigns;
GO


PRINT 'Inserting data into Registers...';
INSERT INTO Registers (CustomerID, EventID, RegisterDate, NumOfAttendees) VALUES
('C001', 'E001', '2025-05-20', 2),
('C002', 'E001', '2025-05-21', 1),
('C003', 'E001', '2025-05-22', 3),
('C004', 'E002', '2025-06-01', 2),
('C005', 'E002', '2025-06-02', 4),
('C006', 'E003', '2025-06-05', 1),
('C007', 'E003', '2025-06-06', 2),
('C008', 'E004', '2025-06-10', 3),
('C009', 'E004', '2025-06-11', 2),
('C010', 'E005', '2025-06-15', 1);
GO


SELECT * FROM Registers;
GO

PRINT 'All INSERT statements executed with pre-calculated Sale TotalPrices.';
UPDATE Inventory
SET UnitPrice = UnitPrice * 1.1
WHERE ProductType = 'Gardening Tool'


select * from Inventory




SELECT ProductName,ProductType,UnitPrice,Description from Inventory 
WHERE ProductType = 'Plant' 
  AND UnitPrice = (SELECT MAX(UnitPrice) FROM Inventory
  WHERE ProductType = 'Plant');

SELECT ProductName,ProductType,UnitPrice,Description from Inventory 
WHERE ProductType = 'Gardening Tool' 
  AND UnitPrice = (SELECT MAX(UnitPrice) FROM Inventory
  WHERE ProductType = 'Gardening Tool');

SELECT ProductName,ProductType,UnitPrice,Description from Inventory 
WHERE ProductType = 'Accessory' 
  AND UnitPrice = (SELECT MAX(UnitPrice) FROM Inventory
  WHERE ProductType = 'Accessory');


WITH RankedProducts AS (
    SELECT
        ProductName,
        ProductType,
        UnitPrice,
        Description,
        ROW_NUMBER() OVER(PARTITION BY ProductType ORDER BY UnitPrice DESC) as rn
    FROM Inventory
    WHERE ProductType IN ('Plant', 'Gardening Tool', 'Accessory')
)
SELECT
    ProductName,
    ProductType,
    UnitPrice,
    Description
FROM RankedProducts
WHERE rn = 1;


SELECT
    i.ProductType AS ItemCategory,
    SUM(st.SaleQuantity) AS TotalQuantitySold,
    SUM(st.SaleQuantity * st.SaleUnitPrice) AS TotalRevenue
FROM Sales s
JOIN SalesTransactions st ON s.SaleID = st.SaleID
JOIN Inventory i ON st.ProductID = i.ProductID
WHERE YEAR(s.SaleDate) = 2025
AND MONTH(s.SaleDate) = 6
GROUP BY i.ProductType
ORDER BY TotalRevenue DESC;
GO

SELECT
    e.EventTitle,
    e.Date AS EventDate,
    e.Time AS EventTime,
    SUM(COALESCE(r.NumOfAttendees, 0)) AS CurrentRegisteredParticipants
FROM Events e
LEFT JOIN Registers r ON e.EventID = r.EventID
WHERE e.Date BETWEEN '2025-06-01' AND '2025-07-31'
GROUP BY e.EventID, e.EventTitle, e.Date, e.Time
ORDER BY e.Date, e.Time;
GO

SELECT
    emp.EmployeeName,
    SUM(s.TotalPrice) AS TotalRevenueGenerated,
    RANK() OVER (ORDER BY SUM(s.TotalPrice) DESC) AS RevenueRank
FROM Employees emp
JOIN Sales s ON emp.EmployeeID = s.EmployeeID
WHERE s.SaleDate <= '2025-07-31'
GROUP BY emp.EmployeeID, emp.EmployeeName
ORDER BY RevenueRank;
GO







CREATE ROLE sales;

CREATE LOGIN SalesLogin WITH PASSWORD = 'SalesUser123';
CREATE USER SalesUser FOR LOGIN SalesLogin;


EXEC sp_addrolemember 'sales', 'SalesUser';

GRANT SELECT ON Employees TO sales;
GRANT SELECT, INSERT ON Sales TO sales;
GRANT SELECT, INSERT ON SalesTransactions TO sales;
GRANT SELECT ON Inventory TO sales;
GO

EXECUTE AS USER = 'SalesUser';

---- AdminUser should be able to ----(Allowed)
SELECT * FROM Sales;--- Allowed

INSERT INTO Sales (SaleID, CustomerID, EmployeeID, SaleDate, TotalPrice) VALUES
('SL011', 'C001', 'E005', '2025-06-10', 27.50),
('SL012', 'C002', 'E001', '2025-06-11', 88.00);
GO

Delete from Sales where SaleID = 'SL01'; -- Not Allowed

SELECT * FROM Inventory; -- Allowed

INSERT INTO Inventory (ProductID, ProductName, Stock, UnitPrice, ProductType, Description) VALUES
('P012', 'Ceramic Pot Medium Blue', 80, 15.00, 'Accessory', 'Medium sized blue ceramic pot');

SELECT * FROM SalesTransactions;


SELECT * FROM Employees; -- Allowed

INSERT INTO Employees (EmployeeID, EmployeeName, RoleID, WorkHour, ContactNumber, Email, Address, NRC) VALUES
('E011', 'Chris Adams', 'R001', 38, '0912345011', 'chris.a@email.com', '123 Rose Lane, Anytown', '123456789020'); -- Not Allowed
GO

DELETE From Employees WHERE EmployeeID = 'E010'; -- Not Allowed







CREATE ROLE admin;

EXEC sp_addrolemember 'admin', 'AdminUser';

CREATE LOGIN AdminLogin WITH PASSWORD = 'AdminUsers123';
CREATE USER AdminUser FOR LOGIN AdminLogin;

EXECUTE AS USER = 'AdminUser';

GRANT SELECT, INSERT, UPDATE, DELETE ON Employees TO admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON Sales TO admin;

SELECT * FROM Employees;

INSERT INTO Employees (EmployeeID, EmployeeName, RoleID, WorkHour, ContactNumber, Email, Address, NRC) VALUES
('E011', 'Chris Adams', 'R001', 38, '0912345011', 'chris.a@email.com', '123 Rose Lane, Anytown', '123456789020');
GO

UPDATE Employees
SET ContactNumber = '0912345099'
WHERE EmployeeID = 'E011';
GO

DELETE FROM Employees WHERE EmployeeID = 'E011';


SELECT * FROM Sales;


INSERT INTO Sales (SaleID, CustomerID, EmployeeID, SaleDate, TotalPrice) VALUES
('SL011', 'C001', 'E005', '2025-07-01', 20.00); 
GO

DELETE FROM Sales WHERE SaleID = 'SL011';

INSERT INTO SalesTransactions (SaleID, ProductID, SaleQuantity, SaleUnitPrice) VALUES
('SL011', 'P003', 2, 10.00); 
GO

UPDATE Sales
SET TotalPrice = 25.00 
WHERE SaleID = 'SL011';
GO