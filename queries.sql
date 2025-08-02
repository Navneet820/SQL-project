-- 1. Total Sales by Region
SELECT c.region, SUM(p.price * od.quantity * (1 - od.discount)) AS total_sales
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Order_Details od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id
GROUP BY c.region;

-- 2. Top Selling Products
SELECT p.name, SUM(od.quantity) AS total_quantity
FROM Order_Details od
JOIN Products p ON od.product_id = p.product_id
GROUP BY p.name
ORDER BY total_quantity DESC;

-- 3. Monthly Sales Trend
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month, 
       SUM(p.price * od.quantity * (1 - od.discount)) AS monthly_sales
FROM Orders o
JOIN Order_Details od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id
GROUP BY month
ORDER BY month;

-- 4. Average Discount Given
SELECT ROUND(AVG(discount) * 100, 2) AS avg_discount_percent
FROM Order_Details;

-- 5. Sales by Product Category
SELECT 
    p.category, 
    SUM(p.price * od.quantity * (1 - od.discount)) AS category_sales
FROM 
    Order_Details od
JOIN 
    Products p ON od.product_id = p.product_id
GROUP BY 
    p.category;
