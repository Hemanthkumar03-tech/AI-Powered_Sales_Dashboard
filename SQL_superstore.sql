CREATE DATABASE sales_dashboard;

USE sales_dashboard;

SHOW TABLES;

DESCRIBE superstore;


SELECT COUNT(*) AS total_rows
FROM superstore;


SELECT *
FROM superstore
LIMIT 10;

-- Check NULL values
SELECT
    COUNT(*) AS total_rows,
    COUNT(Order_ID) AS order_id,
    COUNT(Customer_ID) AS customer_id,
    COUNT(Product_ID) AS product_id,
    COUNT(Sales) AS sales,
    COUNT(Quantity) AS quantity,
    COUNT(Profit) AS profit
FROM superstore;


-- Check duplicate Row IDs
SELECT
    `Row ID`,
    COUNT(*) AS duplicate_count
FROM superstore
GROUP BY `Row ID`
HAVING COUNT(*) > 1;

-- Check Sales and Profit
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore;

-- Total orders
SELECT
    COUNT(DISTINCT `Order_ID`) AS Total_Orders
FROM superstore;

-- Average Orders
SELECT
    SUM(Sales) / COUNT(DISTINCT `Order_ID`) AS Average_Order_Value
FROM superstore;


-- Profit margin
SELECT
    (SUM(Profit) / SUM(Sales)) * 100 AS Profit_Margin_Percent
FROM superstore;


-- All Main KPIs Together
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT `Order_ID`) AS Total_Orders,
    SUM(Sales) / COUNT(DISTINCT `Order_ID`) AS Average_Order_Value,
    (SUM(Profit) / SUM(Sales)) * 100 AS Profit_Margin_Percent
FROM superstore;

    
-- convert date formate
SELECT
    `Order_Date`,
    COUNT(*) AS Row_Count
FROM superstore
WHERE STR_TO_DATE(`Order_Date`, '%d-%m-%Y') IS NULL
GROUP BY `Order_Date`;



-- Handle Both Date Formats
SELECT
    `Order_Date`,
    CASE
        WHEN `Order_Date` LIKE '%/%'
            THEN STR_TO_DATE(`Order_Date`, '%m/%d/%Y')
        ELSE
            STR_TO_DATE(`Order_Date`, '%d-%m-%Y')
    END AS Converted_Date
FROM superstore
LIMIT 20;



-- Monthly Sales Analysis
SELECT
    YEAR(
        CASE
            WHEN `Order_Date` LIKE '%/%'
                THEN STR_TO_DATE(`Order_Date`, '%m/%d/%Y')
            ELSE
                STR_TO_DATE(`Order_Date`, '%d-%m-%Y')
        END
    ) AS Sales_Year,

    MONTH(
        CASE
            WHEN `Order_Date` LIKE '%/%'
                THEN STR_TO_DATE(`Order_Date`, '%m/%d/%Y')
            ELSE
                STR_TO_DATE(`Order_Date`, '%d-%m-%Y')
        END
    ) AS Sales_Month,

    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit

FROM superstore

GROUP BY
    YEAR(
        CASE
            WHEN `Order_Date` LIKE '%/%'
                THEN STR_TO_DATE(`Order_Date`, '%m/%d/%Y')
            ELSE
                STR_TO_DATE(`Order_Date`, '%d-%m-%Y')
        END
    ),
    MONTH(
        CASE
            WHEN `Order_Date` LIKE '%/%'
                THEN STR_TO_DATE(`Order_Date`, '%m/%d/%Y')
            ELSE
                STR_TO_DATE(`Order_Date`, '%d-%m-%Y')
        END
    )

ORDER BY
    Sales_Year,
    Sales_Month;
    

-- Category Analysis
SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;



-- Sub-Category Analysis
SELECT
    `Sub-Category`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY `Sub-Category`
ORDER BY Total_Sales DESC;



-- Regional Analysis
SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;



-- Customer Analysis
SELECT
    `Customer_ID`,
    `Customer Name`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT `Order_ID`) AS Total_Orders
FROM superstore
GROUP BY
    `Customer_ID`,
    `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;


-- Product Analysis
SELECT
    `Product_ID`,
    `Product Name`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY
    `Product_ID`,
    `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;


-- Top 10 Products by Profit
SELECT
    `Product_ID`,
    `Product Name`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY
    `Product_ID`,
    `Product Name`
ORDER BY Total_Profit DESC
LIMIT 10;



-- Loss-Making Products
SELECT
    `Product_ID`,
    `Product Name`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY
    `Product_ID`,
    `Product Name`
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;


-- Segment Analysis
SELECT
    Segment,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT `Order_ID`) AS Total_Orders
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;


-- Discount Analysis
SELECT
    Discount,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    COUNT(*) AS Total_Transactions
FROM superstore
GROUP BY Discount
ORDER BY Discount;


-- Ship Mode Analysis
SELECT
    `Ship Mode`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT `Order_ID`) AS Total_Orders
FROM superstore
GROUP BY `Ship Mode`
ORDER BY Total_Sales DESC;


-- State Analysis
SELECT
    State,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT `Order_ID`) AS Total_Orders
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC;


-- Profit Margin by Category
SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Percent
FROM superstore
GROUP BY Category
ORDER BY Profit_Margin_Percent DESC;


-- Yearly Sales & Profit
SELECT
    YEAR(
        CASE
            WHEN `Order_Date` LIKE '%/%'
                THEN STR_TO_DATE(`Order_Date`, '%m/%d/%Y')
            ELSE
                STR_TO_DATE(`Order_Date`, '%d-%m-%Y')
        END
    ) AS Sales_Year,
    
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT `Order_ID`) AS Total_Orders

FROM superstore

GROUP BY
    YEAR(
        CASE
            WHEN `Order_Date` LIKE '%/%'
                THEN STR_TO_DATE(`Order_Date`, '%m/%d/%Y')
            ELSE
                STR_TO_DATE(`Order_Date`, '%d-%m-%Y')
        END
    )

ORDER BY Sales_Year;
