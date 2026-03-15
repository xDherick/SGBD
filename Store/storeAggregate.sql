/*******************************************************************************
    SQL SCRIPT: E-COMMERCE LEARNING DATABASE
    PURPOSE: Teaching Grouping, Aggregation, and Data Analysis.
    COMPATIBILITY: SQL Server
*******************************************************************************/

-- 1. DATABASE SCHEMA CREATION

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY IDENTITY(1,1),
    CategoryName VARCHAR(50) NOT NULL
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductName VARCHAR(100) NOT NULL,
    CategoryID INT FOREIGN KEY REFERENCES Categories(CategoryID),
    UnitPrice DECIMAL(10,2),
    UnitsInStock INT
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50),
    ContactTitle VARCHAR(50) 
);

CREATE TABLE SalesReps (
    SalesRepID INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100),
    JobTitle VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    SalesRepID INT FOREIGN KEY REFERENCES SalesReps(SalesRepID),
    OrderDate DATE
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    Quantity INT,
    SalePrice DECIMAL(10,2),
    Discount DECIMAL(10,2) DEFAULT 0
);

-- 2. DATA INSERTION (DEZENAS DE INSERTS)


INSERT INTO Categories (CategoryName) VALUES 
('Electronics'), ('Office Supplies'), ('Furniture'), ('IT Hardware');


INSERT INTO Products (ProductName, CategoryID, UnitPrice, UnitsInStock) VALUES 
('Gaming Mouse', 4, 150.00, 50), ('Mechanical Keyboard', 4, 350.00, 30),
('24-inch Monitor', 1, 900.00, 15), ('Ergonomic Chair', 3, 1200.00, 10),
('Graphics Tablet', 1, 450.00, 20), ('Stylus Pen', 2, 80.00, 100),
('Heavy Duty Stapler', 2, 45.00, 200), ('Laptop i7', 4, 4500.00, 5),
('USB-C Hub', 1, 60.00, 45), ('Desk Lamp', 3, 120.00, 25);


INSERT INTO Customers (CustomerName, City, Country, ContactTitle) VALUES 
('Alice Winston', 'New York', 'USA', 'Owner'),
('Bruno Ferreira', 'Sao Paulo', 'Brazil', 'Sales Agent'),
('Catherine Deneuve', 'Paris', 'France', 'Owner'),
('Dieter Koch', 'Berlin', 'Germany', 'Manager'),
('Elena Gomez', 'Madrid', 'Spain', 'Owner'),
('Fabio Rossi', 'Rome', 'Italy', 'Sales Agent'),
('Giovanni Silva', 'Rio de Janeiro', 'Brazil', 'Owner'),
('Hans Muller', 'Munich', 'Germany', 'Manager'),
('Isabel Lisboa', 'Lisbon', 'Portugal', 'Owner'),
('John Smith', 'London', 'UK', 'Owner');


INSERT INTO SalesReps (FullName, JobTitle) VALUES 
('Richard Souz', 'Manager'), ('Patricia Lime', 'Senior Seller'), ('Bryan Alvs', 'Junior Seller');

INSERT INTO Orders (CustomerID, SalesRepID, OrderDate) VALUES 
(1, 2, '2026-01-01'), (2, 2, '2026-01-05'), (3, 3, '2026-01-10'), 
(4, 1, '2026-01-12'), (5, 2, '2026-01-15'), (6, 3, '2026-01-20'),
(7, 3, '2026-01-22'), (8, 2, '2026-01-25'), (9, 1, '2026-02-01'),
(10, 2, '2026-02-05'), (1, 3, '2026-02-10'), (2, 1, '2026-02-12');


INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SalePrice, Discount) VALUES 
(1, 1, 2, 140.00, 10.00), (1, 3, 1, 900.00, 0), (2, 8, 1, 4500.00, 200.00),
(3, 4, 1, 1200.00, 50.00), (4, 2, 3, 350.00, 0), (5, 7, 10, 40.00, 5.00),
(6, 1, 5, 150.00, 0), (7, 6, 2, 80.00, 0), (8, 5, 1, 450.00, 0),
(8, 2, 1, 350.00, 10.00), (9, 10, 2, 110.00, 0), (10, 9, 5, 55.00, 5.00),
(11, 1, 10, 130.00, 20.00), (11, 2, 2, 350.00, 0), (12, 3, 4, 850.00, 200.00),
(12, 4, 1, 1200.00, 0), (2, 5, 3, 450.00, 15.00), (3, 6, 20, 75.00, 100.00),
(4, 8, 2, 4400.00, 300.00), (5, 7, 15, 42.00, 0), (6, 1, 3, 150.00, 5.00),
(7, 2, 1, 350.00, 0), (9, 4, 2, 1150.00, 50.00), (10, 3, 1, 900.00, 0),
(1, 5, 2, 450.00, 10.00), (4, 1, 4, 150.00, 0);

