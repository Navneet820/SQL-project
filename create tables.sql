CREATE DATABASE Sales;
USE Sales;
CREATE TABLE Customers(
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    region VARCHAR(50)
);
CREATE TABLE Products(
    product_id INT PRIMARY KEY,
    name VARCHAR(50),
    category VARCHAR(50),
    price INT
);
CREATE TABLE Orders(
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers (customer_id)
);
CREATE TABLE Order_Details(
    detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    discount INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);