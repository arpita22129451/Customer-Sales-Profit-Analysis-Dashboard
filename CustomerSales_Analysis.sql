USE CustomerSalesDB;

SELECT
    YEAR(order_date) AS Order_Year,
    COUNT(DISTINCT customer) AS Unique_Customers,
    COUNT(DISTINCT order_id) AS Total_Orders,
    SUM(sales) AS Total_Sales,
    SUM(profit) AS Total_Profit
FROM dbo.CustomerSalesData
GROUP BY YEAR(order_date)
ORDER BY Order_Year;