CREATE TABLE Headquarters (
    HeadquartersId INT IDENTITY(1,1) PRIMARY KEY,
    HeadquartersName VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE Supplier (
    SupplierId INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName VARCHAR(100),
    ContactDetails VARCHAR(255)
);

CREATE TABLE Branch (
    BranchId INT IDENTITY(1,1) PRIMARY KEY,
    BranchName VARCHAR(100),
    HeadquartersId INT,
    FOREIGN KEY (HeadquartersId) REFERENCES Headquarters(HeadquartersId)
);

CREATE TABLE Product (
    ProductId INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100),
    SupplierId INT,
    FOREIGN KEY (SupplierId) REFERENCES Supplier(SupplierId)
);

CREATE TABLE Orders (
    OrderId INT IDENTITY(1,1) PRIMARY KEY,
    OrderDate DATETIME,
    BranchId INT,
    FOREIGN KEY (BranchId) REFERENCES Branch(BranchId)
);

CREATE TABLE Delivery (
    DeliveryId INT IDENTITY(1,1) PRIMARY KEY,
    DeliveryDate DATETIME,
    SupplierId INT,
    FOREIGN KEY (SupplierId) REFERENCES Supplier(SupplierId)
);

CREATE TABLE OrderDetail (
    OrderDetailId INT IDENTITY(1,1) PRIMARY KEY,
    OrderId INT,
    ProductId INT,
    ProductQuantity INT,
    UnitPrice DECIMAL(10,2),
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId),
    FOREIGN KEY (ProductId) REFERENCES Product(ProductId)
);

CREATE TABLE OrderDetailDelivery (
    OrderDetailDeliveryId INT IDENTITY(1,1) PRIMARY KEY,
    DeliveryId INT,
    OrderId INT,
    Details VARCHAR(MAX),
    FOREIGN KEY (DeliveryId) REFERENCES Delivery(DeliveryId),
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId)
);