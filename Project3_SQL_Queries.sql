
SELECT * FROM project3_dataset;

SELECT OrderID, Product, Quantity, TotalPrice
FROM project3_dataset;

SELECT *
FROM project3_dataset
WHERE Product = 'Phone';

SELECT *
FROM project3_dataset
WHERE Quantity > 3;

SELECT OrderID, Product, TotalPrice
FROM project3_dataset
ORDER BY TotalPrice DESC;

SELECT OrderID, Product, TotalPrice
FROM project3_dataset
ORDER BY TotalPrice ASC;

SELECT Product, COUNT(*) AS Total_Orders
FROM project3_dataset
GROUP BY Product;
SELECT PaymentMethod, COUNT(*) AS Total_Orders
FROM project3_dataset
GROUP BY PaymentMethod;
SELECT OrderStatus, COUNT(*) AS Total_Orders
FROM project3_dataset
GROUP BY OrderStatus;
SELECT Product, AVG(TotalPrice) AS Average_Price
FROM project3_dataset
GROUP BY Product;
SELECT PaymentMethod, SUM(TotalPrice) AS Total_Sales
FROM project3_dataset
GROUP BY PaymentMethod;
SELECT Product, SUM(Quantity) AS Total_Quantity_Sold
FROM project3_dataset
GROUP BY Product;
SELECT Product, AVG(Quantity) AS Average_Quantity
FROM project3_dataset
GROUP BY Product;
SELECT Product, COUNT(*) AS Total_Orders
FROM project3_dataset
GROUP BY Product
HAVING COUNT(*) > 170;
SELECT PaymentMethod,
ROUND(SUM(TotalPrice), 2) AS Total_Sales
FROM project3_dataset
GROUP BY PaymentMethod;
SELECT OrderID, Product, TotalPrice
FROM project3_dataset
WHERE TotalPrice = (SELECT MAX(TotalPrice) FROM project3_dataset);
SELECT OrderID, Product, TotalPrice
FROM project3_dataset
WHERE TotalPrice = (SELECT MIN(TotalPrice) FROM project3_dataset);
SELECT
COUNT(*) AS Total_Orders,
SUM(TotalPrice) AS Overall_Sales,
ROUND(AVG(TotalPrice), 2) AS Average_Sales,
MAX(TotalPrice) AS Highest_Sales,
MIN(TotalPrice) AS Lowest_Sales
FROM project3_dataset;
SELECT Date, COUNT(*) AS Total_Orders
FROM project3_dataset
GROUP BY Date
ORDER BY Date;
SELECT
DATE_FORMAT(STR_TO_DATE(Date, '%Y-%m-%d'), '%Y-%m') AS Sales_Month,
ROUND(SUM(TotalPrice), 2) AS Monthly_Sales
FROM project3_dataset
GROUP BY Sales_Month
ORDER BY Sales_Month;
SELECT
    PaymentMethod,
    ROUND(SUM(TotalPrice), 2) AS Total_Sales,
    ROUND(
        SUM(TotalPrice) * 100 /
        (SELECT SUM(TotalPrice) FROM project3_dataset), 2
    ) AS Sales_Percentage
FROM project3_dataset
GROUP BY PaymentMethod
ORDER BY Sales_Percentage DESC;
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT OrderID) AS Unique_OrderIDs,
    COUNT(DISTINCT Product) AS Total_Products
FROM project3_dataset;