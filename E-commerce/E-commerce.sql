CREATE TABLE Customer (
    Customer_ID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(255)
);

CREATE TABLE Categories (
    Category_ID INT IDENTITY(1,1) PRIMARY KEY,
    Category_name VARCHAR(100),
    Category_type VARCHAR(50)
);

CREATE TABLE Delivery (
    Delivery_ID INT IDENTITY(1,1) PRIMARY KEY,
    Type VARCHAR(50),
    Status VARCHAR(50)
);

CREATE TABLE Products (
    Product_ID INT IDENTITY(1,1) PRIMARY KEY,
    Product_name VARCHAR(100),
    Category_ID INT,
    FOREIGN KEY (Category_ID) REFERENCES Categories(Category_ID)
);

CREATE TABLE [Order] (
    Order_ID INT IDENTITY(1,1) PRIMARY KEY,
    Order_date DATETIME,
    Delivery_ID INT,
    Customer_ID INT,
    FOREIGN KEY (Delivery_ID) REFERENCES Delivery(Delivery_ID),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

CREATE TABLE OrderDetail (
    Order_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    PRIMARY KEY (Order_ID, Product_ID),
    FOREIGN KEY (Order_ID) REFERENCES [Order](Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);