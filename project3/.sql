SELECT * FROM eda_project.`dataset for data analytics (1) - copy`;
-- 1. View all data
SELECT * FROM sales_data limit 10;


-- 1. View all data
SELECT * FROM sales_data;

-- 2. View selected columns
SELECT OrderID, Product, Quantity, TotalPrice
FROM sales_data;

-- 3. Orders with quantity greater than 5
SELECT *
FROM sales_data
WHERE Quantity > 5;

-- 4. Orders with TotalPrice greater than 1000
SELECT *
FROM sales_data
WHERE TotalPrice > 1000;

-- 5. Sort by TotalPrice (Highest first)
SELECT *
FROM sales_data
ORDER BY TotalPrice DESC;

-- 6. Sort by Date
SELECT *
FROM sales_data
ORDER BY Date;

-- 7. Count total orders
SELECT COUNT(*) AS TotalOrders
FROM sales_data;

-- 8. Total sales
SELECT SUM(TotalPrice) AS TotalSales
FROM sales_data;

-- 9. Average order value
SELECT AVG(TotalPrice) AS AverageSales
FROM sales_data;

-- 10. Maximum sale
SELECT MAX(TotalPrice) AS MaxSale
FROM sales_data;

-- 11. Minimum sale
SELECT MIN(TotalPrice) AS MinSale
FROM sales_data;

-- 12. Total quantity sold
SELECT SUM(Quantity) AS TotalQuantity
FROM sales_data;

-- 13. Sales by Product
SELECT Product,
SUM(TotalPrice) AS Sales
FROM sales_data
GROUP BY Product;

-- 14. Average sales by Product
SELECT Product,
AVG(TotalPrice) AS AvgSales
FROM sales_data
GROUP BY Product;

-- 15. Number of orders by PaymentMethod
SELECT PaymentMethod,
COUNT(*) AS Orders
FROM sales_data
GROUP BY PaymentMethod;

-- 16. Orders by OrderStatus
SELECT OrderStatus,
COUNT(*) AS TotalOrders
FROM sales_data
GROUP BY OrderStatus;

-- 17. Top 5 highest sales
SELECT *
FROM sales_data
ORDER BY TotalPrice DESC
LIMIT 5;

-- 18. Customers with more than one order
SELECT CustomerID,
COUNT(*) AS Orders
FROM sales_data
GROUP BY CustomerID
HAVING COUNT(*) > 1;

-- 19. Total sales by ReferralSource
SELECT ReferralSource,
SUM(TotalPrice) AS Sales
FROM sales_data
GROUP BY ReferralSource;

-- 20. Product-wise total quantity sold
SELECT Product,
SUM(Quantity) AS QuantitySold
FROM sales_data
GROUP BY Product
ORDER BY QuantitySold DESC;
