CREATE TABLE Customer (
    CustomerId INT PRIMARY KEY IDENTITY(1,1), -- Primary key with auto-increment
    CustomerName NVARCHAR(255) NOT NULL,      -- Required field
    CustomerTypeId INT NOT NULL,              -- Customer Type ID
    Address NVARCHAR(255) NULL,               -- Street Address
    City NVARCHAR(100) NULL,                  -- City
    State NVARCHAR(100) NULL,                 -- State
    ZipCode NVARCHAR(20) NULL,                -- Zip Code
    Phone NVARCHAR(50) NULL,                  -- Phone
    Email NVARCHAR(255) NULL,                 -- Email
    ContactPerson NVARCHAR(255) NULL          -- Contact Person
);
CREATE TABLE CashBank (
    CashBankId INT PRIMARY KEY IDENTITY(1,1),  -- Primary key with auto-increment
    CashBankName NVARCHAR(255) NULL,           -- Cash/Bank Name
    Description NVARCHAR(500) NULL             -- Description
);
CREATE TABLE CustomerType (
    CustomerTypeId INT PRIMARY KEY IDENTITY(1,1),  -- Primary key with auto-increment
    CustomerTypeName NVARCHAR(255) NOT NULL,       -- Required Customer Type Name
    Description NVARCHAR(500) NULL                 -- Description
);
CREATE TABLE Branch (
    BranchId INT PRIMARY KEY IDENTITY(1,1),
    BranchName NVARCHAR(255) NOT NULL,
    Location NVARCHAR(500) NULL
);
CREATE TABLE ShipmentType (
    ShipmentTypeId INT PRIMARY KEY IDENTITY(1,1),
    ShipmentTypeName NVARCHAR(255) NOT NULL,
    Description NVARCHAR(500) NULL
);
CREATE TABLE SalesType (
    SalesTypeId INT PRIMARY KEY IDENTITY(1,1),
    SalesTypeName NVARCHAR(255) NOT NULL,
    Description NVARCHAR(500) NULL
);
CREATE TABLE Currency (
    CurrencyId INT PRIMARY KEY IDENTITY(1,1),
    CurrencyCode NVARCHAR(10) NOT NULL,
    CurrencyName NVARCHAR(255) NOT NULL,
    Symbol NVARCHAR(10) NULL
);
CREATE TABLE PaymentReceive (
    PaymentReceiveId INT PRIMARY KEY IDENTITY(1,1),  -- Primary key with auto-increment
    PaymentReceiveName NVARCHAR(255) NOT NULL,       -- Unique name or code for Payment Receive
    Description NVARCHAR(500) NULL,                 -- Description of the payment
    Amount DECIMAL(18, 2) NOT NULL,                 -- Amount received
    PaymentDate DATETIME NOT NULL,                  -- Date of payment
    CustomerId INT NOT NULL,                        -- Foreign key to Customer table
    CashBankId INT NOT NULL,                        -- Foreign key to CashBank table
    CreatedAt DATETIME DEFAULT GETDATE(),           -- Timestamp for when the record was created
    UpdatedAt DATETIME DEFAULT GETDATE()            -- Timestamp for when the record was last updated
);

ALTER TABLE PaymentReceive
ADD CONSTRAINT FK_PaymentReceive_Customer
FOREIGN KEY (CustomerId) REFERENCES Customer(CustomerId);

CREATE TABLE Product (
    ProductId INT PRIMARY KEY IDENTITY(1,1),
    ProductName NVARCHAR(255) NOT NULL,
    ProductCode NVARCHAR(100) NULL,
    Barcode NVARCHAR(100) NULL,
    Description NVARCHAR(500) NULL,
    ProductImageUrl NVARCHAR(500) NULL,
    UnitOfMeasureId INT NOT NULL,
    DefaultBuyingPrice FLOAT NOT NULL DEFAULT 0.0,
    DefaultSellingPrice FLOAT NOT NULL DEFAULT 0.0,
    BranchId INT NOT NULL,
    CurrencyId INT NOT NULL
);
CREATE TABLE PurchaseOrder (
    PurchaseOrderId INT PRIMARY KEY IDENTITY(1,1),
    PurchaseOrderName NVARCHAR(255) NULL,
    BranchId INT NOT NULL,
    VendorId INT NOT NULL,
    OrderDate DATETIMEOFFSET NOT NULL,
    DeliveryDate DATETIMEOFFSET NOT NULL,
    CurrencyId INT NOT NULL,
    PurchaseTypeId INT NOT NULL,
    Remarks NVARCHAR(500) NULL,
    Amount FLOAT NOT NULL,
    SubTotal FLOAT NOT NULL,
    Discount FLOAT NOT NULL,
    Tax FLOAT NOT NULL,
    Freight FLOAT NOT NULL,
    Total FLOAT NOT NULL
);
CREATE TABLE SalesOrder (
    SalesOrderId INT PRIMARY KEY IDENTITY(1,1),
    SalesOrderName NVARCHAR(255) NULL,
    BranchId INT NOT NULL,
    CustomerId INT NOT NULL,
    OrderDate DATETIMEOFFSET NOT NULL,
    DeliveryDate DATETIMEOFFSET NOT NULL,
    CurrencyId INT NOT NULL,
    CustomerRefNumber NVARCHAR(255) NULL,
    SalesTypeId INT NOT NULL,
    Remarks NVARCHAR(500) NULL,
    Amount FLOAT NOT NULL,
    SubTotal FLOAT NOT NULL,
    Discount FLOAT NOT NULL,
    Tax FLOAT NOT NULL,
    Freight FLOAT NOT NULL,
    Total FLOAT NOT NULL,
    FOREIGN KEY (BranchId) REFERENCES Branch(BranchId),
    FOREIGN KEY (CustomerId) REFERENCES Customer(CustomerId),
    FOREIGN KEY (CurrencyId) REFERENCES Currency(CurrencyId),
    FOREIGN KEY (SalesTypeId) REFERENCES SalesType(SalesTypeId)
);
CREATE TABLE Warehouse (
    WarehouseId INT PRIMARY KEY IDENTITY(1,1),
    WarehouseName NVARCHAR(255) NOT NULL,
    Description NVARCHAR(500) NULL,
    BranchId INT NOT NULL,
    FOREIGN KEY (BranchId) REFERENCES Branch(BranchId)
);
CREATE TABLE Shipment (
    ShipmentId INT PRIMARY KEY IDENTITY(1,1),
    ShipmentName NVARCHAR(255) NULL,
    SalesOrderId INT NOT NULL,
    ShipmentDate DATETIMEOFFSET NOT NULL,
    ShipmentTypeId INT NOT NULL,
    WarehouseId INT NOT NULL,
    IsFullShipment BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (SalesOrderId) REFERENCES SalesOrder(SalesOrderId),
    FOREIGN KEY (ShipmentTypeId) REFERENCES ShipmentType(ShipmentTypeId),
    FOREIGN KEY (WarehouseId) REFERENCES Warehouse(WarehouseId)
);
CREATE TABLE SalesOrderLine (
    SalesOrderLineId INT PRIMARY KEY IDENTITY(1,1),
    SalesOrderId INT NOT NULL,
    ProductId INT NOT NULL,
    Description NVARCHAR(500) NULL,
    Quantity FLOAT NOT NULL,
    Price FLOAT NOT NULL,
    Amount FLOAT NOT NULL,
    DiscountPercentage FLOAT NOT NULL,
    DiscountAmount FLOAT NOT NULL,
    SubTotal FLOAT NOT NULL,
    TaxPercentage FLOAT NOT NULL,
    TaxAmount FLOAT NOT NULL,
    Total FLOAT NOT NULL,
    FOREIGN KEY (SalesOrderId) REFERENCES SalesOrder(SalesOrderId),
    FOREIGN KEY (ProductId) REFERENCES Product(ProductId)
);
