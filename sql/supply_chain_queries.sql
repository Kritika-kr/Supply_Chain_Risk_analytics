SELECT ROUND(SUM(`Revenue generated`),2) AS Total_Revenue
FROM supply_chain_data;
SELECT SUM(`Number of products sold`) AS Total_Products_Sold
FROM supply_chain_data;
SELECT ROUND(AVG(Price),2) AS Avg_Product_Price
FROM supply_chain_data;
SELECT ROUND(AVG(`Shipping costs`),2) AS Avg_Shipping_Cost
FROM supply_chain_data;
SELECT ROUND(AVG(`Manufacturing costs`),2) AS Avg_Manufacturing_Cost
FROM supply_chain_data;
SELECT ROUND(AVG(`Defect rates`),2) AS Avg_Defect_Rate
FROM supply_chain_data;
SELECT
    `Product type`,
    ROUND(SUM(`Revenue generated`),2) AS Revenue
FROM supply_chain_data
GROUP BY `Product type`
ORDER BY Revenue DESC;
SELECT
    `Supplier name`,
    ROUND(SUM(`Revenue generated`),2) AS Revenue
FROM supply_chain_data
GROUP BY `Supplier name`
ORDER BY Revenue DESC;
SELECT
    `Customer demographics`,
    ROUND(SUM(`Revenue generated`),2) AS Revenue
FROM supply_chain_data
GROUP BY `Customer demographics`;
SELECT
    `Shipping carriers`,
    ROUND(AVG(`Shipping costs`),2) AS Avg_Shipping_Cost
FROM supply_chain_data
GROUP BY `Shipping carriers`;

SELECT
    `Product type`,
    ROUND(AVG(`Stock levels`),2) AS Avg_Stock_Level
FROM supply_chain_data
GROUP BY `Product type`;
SELECT
    `Inspection results`,
    COUNT(*) AS Total
FROM supply_chain_data
GROUP BY `Inspection results`;
SELECT
    `Transportation modes`,
    COUNT(*) AS Shipments
FROM supply_chain_data
GROUP BY `Transportation modes`;
SELECT
    SKU,
    `Product type`,
    `Revenue generated`
FROM supply_chain_data
ORDER BY `Revenue generated` DESC
LIMIT 10;
SELECT
    SKU,
    `Product type`,
    `Defect rates`
FROM supply_chain_data
ORDER BY `Defect rates` DESC
LIMIT 10;