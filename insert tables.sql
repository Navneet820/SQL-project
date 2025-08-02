-- Customers
INSERT INTO Customers VALUES 
(1, 'Alice', 'North'), (2, 'Bob', 'East'), (3, 'Charlie', 'West');

-- Products
INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Phone', 'Electronics', 20000),
(103, 'Table', 'Furniture', 5000);

-- Orders
INSERT INTO Orders VALUES
(1001, 1, '2025-07-01'),
(1002, 2, '2025-07-02'),
(1003, 3, '2025-07-03');

-- Order Details
INSERT INTO Order_Details (order_id, product_id, quantity, discount) VALUES
(1001, 101, 1, 0.10),
(1002, 102, 2, 0.05),
(1003, 103, 3, 0.00);