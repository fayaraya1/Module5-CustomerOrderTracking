-- Module 5: Customer Order Tracking System
CREATE DATABASE CustomerOrderTracking;
GO
USE CustomerOrderTracking;
GO

CREATE TABLE dbo.Customers
(
    CustomerID INT NOT NULL PRIMARY KEY,
    CustomerName NVARCHAR(100) NOT NULL,
    City NVARCHAR(100) NOT NULL
);

CREATE TABLE dbo.Orders
(
    OrderID INT NOT NULL PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    Amount DECIMAL(12, 2) NOT NULL,
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID)
);

INSERT INTO dbo.Customers (CustomerID, CustomerName, City) VALUES
(1, N'Arjun', N'Salem'),
(2, N'Priya', N'Erode'),
(3, N'Karthik', N'Salem'),
(4, N'Divya', N'Rasipuram');

INSERT INTO dbo.Orders (OrderID, CustomerID, OrderDate, Amount) VALUES
(101, 1, '2026-11-10', 2500.00),
(102, 1, '2026-11-15', 1200.00),
(103, 2, '2026-11-18', 4500.00),
(104, 4, '2026-12-01', 800.00);

-- 1. Active orders: only customers who have placed orders.
SELECT o.OrderID, c.CustomerName, c.City, o.Amount
FROM dbo.Orders AS o
INNER JOIN dbo.Customers AS c ON c.CustomerID = o.CustomerID
ORDER BY o.OrderID;

-- 2. Inactive customers: customers who have never placed an order.
SELECT c.CustomerID, c.CustomerName, c.City
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o ON o.CustomerID = c.CustomerID
WHERE o.OrderID IS NULL;

-- 3. Spending summary: include customers with no orders and display zero values.
SELECT c.CustomerName,
       COUNT(o.OrderID) AS TotalOrders,
       COALESCE(SUM(o.Amount), 0.00) AS TotalAmountSpent
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY c.CustomerID;
