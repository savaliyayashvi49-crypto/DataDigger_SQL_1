SHOW DATABASES;
USE DataDigger;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Address VARCHAR(150)
);

-- Insert at least 5 sample customers
INSERT INTO Customers (Name, Email, Address) VALUES
('Alice', 'alice@gmail.com', 'Surat, Gujarat'),
('Bob', 'bob@gmail.com', 'Ahmedabad, Gujarat'),
('Charlie', 'charlie@gmail.com', 'Vadodara, Gujarat'),
('Diya', 'diya@gmail.com', 'Rajkot, Gujarat'),
('Ethan', 'ethan@gmail.com', 'Mumbai, Maharashtra'),
('Alice', 'alice2@gmail.com', 'Navsari, Gujarat');


SELECT * FROM Customers;


UPDATE Customers
SET Address = 'Surat, Gujarat - Adajan'
WHERE CustomerID = 1;


DELETE FROM Customers WHERE CustomerID = 6;


SELECT * FROM Customers WHERE Name = 'Alice';

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, CURDATE(), 1499.00),
(2, CURDATE() - INTERVAL 5 DAY, 899.00),
(1, CURDATE() - INTERVAL 10 DAY, 2499.00),
(3, CURDATE() - INTERVAL 40 DAY, 599.00),
(4, CURDATE() - INTERVAL 2 DAY, 1999.00),
(5, CURDATE(), 1299.00);


SELECT * FROM Orders WHERE CustomerID = 1;


UPDATE Orders SET TotalAmount = 1599.00 WHERE OrderID = 2;

DELETE FROM Orders WHERE OrderID = 4;


SELECT * FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;


SELECT
    MAX(TotalAmount) AS Highest_Amount,
    MIN(TotalAmount) AS Lowest_Amount,
    AVG(TotalAmount) AS Average_Amount
FROM Orders;


CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
);

INSERT INTO Products (ProductName, Price, Stock) VALUES
('Wireless Headphones', 1499.00, 20),
('Smart Watch', 2499.00, 15),
('Bluetooth Speaker', 899.00, 30),
('Laptop Stand', 499.00, 0),
('USB Cable', 199.00, 100),
('Keyboard', 1299.00, 25);

SELECT * FROM Products ORDER BY Price DESC;


UPDATE Products SET Price = 999.00 WHERE ProductID = 3;


DELETE FROM Products WHERE Stock = 0;


SELECT * FROM Products WHERE Price BETWEEN 500 AND 2000;


SELECT MAX(Price) AS Most_Expensive FROM Products;
SELECT MIN(Price) AS Cheapest FROM Products;
SELECT MAX(Price) AS Most_Expensive, MIN(Price) AS Cheapest FROM Products;

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);


INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 1, 1, 1499.00),
(2, 3, 1, 999.00),
(3, 2, 1, 2499.00),
(5, 6, 1, 1299.00),
(6, 5, 2, 398.00),
(1, 6, 1, 1299.00);

SELECT * FROM OrderDetails WHERE OrderID = 1;


SELECT SUM(SubTotal) AS Total_Revenue FROM OrderDetails;

SELECT ProductID, SUM(Quantity) AS Total_Ordered
FROM OrderDetails
GROUP BY ProductID
ORDER BY Total_Ordered DESC
LIMIT 3;


SELECT COUNT(*) AS Times_Sold
FROM OrderDetails
WHERE ProductID = 6;

SELECT p.ProductName, SUM(od.Quantity) AS Total_Ordered
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY Total_Ordered DESC
LIMIT 3;
