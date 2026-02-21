SELECT * FROM blinkit_data

SELECT COUNT(*) FROM blinkit_data

--Cleaning the column 1 that is Item_Fat_Content
UPDATE blinkit_data
SET Item_Fat_Content =
CASE
WHEN Item_Fat_Content IN ('LF','low fat') THEN 'Low Fat'
WHEN Item_Fat_Content = 'reg' THEN 'Regular'
ELSE Item_Fat_Content
END

SELECT DISTINCT(Item_Fat_Content) FROM blinkit_data

--Finding the total sales in million...
SELECT CAST(SUM(Sales)/1000000 AS DECIMAL(10,2)) AS Total_Sales_Millions
FROM blinkit_data

--Finging the average sales...
SELECT CAST(AVG(Sales) AS decimal(10,0)) AS Avg_Sales
FROM blinkit_data

--Finding the number 0f items...
SELECT COUNT(*) AS No_Of_Items FROM blinkit_data

--Finding the total sales for the low fat items..
SELECT CAST(SUM(Sales)/1000000 AS DECIMAL(10,2)) AS Total_low_fat_sales
FROM blinkit_data
WHERE Item_Fat_Content ='Low Fat'

--Finding the total sales for the outlet establishment year= 2022
SELECT CAST(SUM(Sales)/1000000 AS DECIMAL(10,2)) AS Total_Sales_for_2022
FROM blinkit_data
WHERE Outlet_Establishment_Year=2022

--Finding the average rating..
SELECT CAST(AVG(Rating) AS decimal(10,2)) AS Avg_Rating
FROM blinkit_data

--Above all queries are for the KPI Requirement

--Granular Requirement

--Finding the Total Sales by Fat Content..
SELECT Item_Fat_Content, 
        CAST(SUM(Sales)/1000 AS decimal(10,2)) AS Total_Sales_Thousands,
        CAST(AVG(Sales) AS decimal(10,0)) AS Avg_Sales,
        COUNT(*) AS No_Of_Items,
        CAST(AVG(Rating) AS decimal(10,2)) AS Avg_Rating
FROM blinkit_data
--WHERE Outlet_Establishment_Year=2022
GROUP BY Item_Fat_Content
ORDER BY Total_Sales_Thousands DESC


--Finding the Total Sales by Item Type..
SELECT TOP 5 Item_Type, 
        CAST(SUM(Sales) AS decimal(10,2)) AS Total_Sales,
        CAST(AVG(Sales) AS decimal(10,1)) AS Avg_Sales,
        COUNT(*) AS No_Of_Items,
        CAST(AVG(Rating) AS decimal(10,2)) AS Avg_Rating
FROM blinkit_data
--WHERE Outlet_Establishment_Year=2022
GROUP BY Item_Type
ORDER BY Total_Sales DESC  --FOR finding the bottom 5 ,write ASC instead of DESC


--Finding the Fat Content by Outlet for Total Sales..
--query 1...
SELECT Outlet_Location_Type, Item_Fat_Content,
        CAST(SUM(Sales) AS decimal(10,2)) AS Total_Sales,
        CAST(AVG(Sales) AS decimal(10,1)) AS Avg_Sales,
        COUNT(*) AS No_Of_Items,
        CAST(AVG(Rating) AS decimal(10,2)) AS Avg_Rating
FROM blinkit_data
GROUP BY Outlet_Location_Type, Item_Fat_Content
ORDER BY Total_Sales ASC


--query 2...
SELECT Outlet_Location_Type, 
       ISNULL([Low Fat], 0) AS Low_Fat, 
       ISNULL([Regular], 0) AS Regular
FROM 
(
    SELECT Outlet_Location_Type, Item_Fat_Content, 
           CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
    FROM blinkit_data
    GROUP BY Outlet_Location_Type, Item_Fat_Content
) AS SourceTable
PIVOT 
(
    SUM(Total_Sales) 
    FOR Item_Fat_Content IN ([Low Fat], [Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type;


--Finding Total Sales by Outlet Establishment

SELECT Outlet_Establishment_Year,
        CAST(SUM(Sales) AS decimal(10,2)) AS Total_Sales,
        CAST(AVG(Sales) AS decimal(10,1)) AS Avg_Sales,
        COUNT(*) AS No_Of_Items,
        CAST(AVG(Rating) AS decimal(10,2)) AS Avg_Rating
FROM blinkit_data
GROUP BY Outlet_Establishment_Year
--ORDER BY Outlet_Establishment_Year ASC
ORDER BY Total_Sales DESC


-- Finding the percentage of sales by outlet size:
SELECT 
    Outlet_Size, 
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM blinkit_data
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;


--Finding Sales by Outlet Location:
SELECT Outlet_Location_Type,
        CAST(SUM(Sales) AS decimal(10,2)) AS Total_Sales,
        CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage,
        CAST(AVG(Sales) AS decimal(10,1)) AS Avg_Sales,
        COUNT(*) AS No_Of_Items,
        CAST(AVG(Rating) AS decimal(10,2)) AS Avg_Rating
FROM blinkit_data
--WHERE Outlet_Establishment_Year=2022
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC


--Finding All Metrics by Outlet Type....
SELECT Outlet_Type,
        CAST(SUM(Sales) AS decimal(10,2)) AS Total_Sales,
        CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage,
        CAST(AVG(Sales) AS decimal(10,1)) AS Avg_Sales,
        COUNT(*) AS No_Of_Items,
        CAST(AVG(Rating) AS decimal(10,2)) AS Avg_Rating
FROM blinkit_data
--WHERE Outlet_Establishment_Year=2022
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC







