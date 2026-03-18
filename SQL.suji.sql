CREATE DATABASE SalesDB;
USE SalesDB;

-- Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    City VARCHAR(50),
    Country VARCHAR(50)
);

-- Products
CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

-- Salespersons
CREATE TABLE Salespersons (
    SalespersonID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Region VARCHAR(50),
    Email VARCHAR(100)
);

-- SalesOrders
CREATE TABLE SalesOrders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    SalespersonID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (SalespersonID) REFERENCES Salespersons(SalespersonID)
);

-- OrderDetails
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    LineTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES SalesOrders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Sample Inserts (you’ll expand these to ~600 rows)
INSERT INTO Customers (Name, Email, Phone, City, Country)
VALUES 
('Alice Johnson', 'alice@example.com', '1234567890', 'New York', 'USA'),
('Ravi Kumar', 'ravi@example.com', '9876543210', 'Chennai', 'India'),
('Maria Lopez', 'maria@example.com', '5551234567', 'Madrid', 'Spain');

INSERT INTO Products (ProductName, Category, Price, Stock)
VALUES
('Laptop', 'Electronics', 800.00, 50),
('Smartphone', 'Electronics', 500.00, 100),
('Desk Chair', 'Furniture', 120.00, 200);

INSERT INTO Salespersons (Name, Region, Email)
VALUES
('John Smith', 'North America', 'john.smith@example.com'),
('Priya Sharma', 'Asia', 'priya.sharma@example.com'),
('Carlos Mendes', 'Europe', 'carlos.mendes@example.com');

INSERT INTO SalesOrders (CustomerID, SalespersonID, OrderDate, TotalAmount)
VALUES
(1, 1, '2026-03-01', 1300.00),
(2, 2, '2026-03-05', 500.00),
(3, 3, '2026-03-10', 120.00);

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, LineTotal)
VALUES
(1, 1, 1, 800.00),
(1, 2, 1, 500.00),
(2, 2, 1, 500.00),
(3, 3, 1, 120.00);
