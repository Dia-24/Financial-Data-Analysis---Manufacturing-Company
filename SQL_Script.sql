create database db_finance
use db_finance;

select * from fdata;

#Checking for null values in data
SELECT 
SUM(CASE WHEN Segment IS NULL THEN 1 ELSE 0 END) AS Segment_nullCount,
SUM(CASE WHEN Country IS NULL THEN 1 ELSE 0 END) AS Country_nullCount,
SUM(CASE WHEN Product IS NULL THEN 1 ELSE 0 END) AS Product_nullCount,
SUM(CASE WHEN Discount_Band IS NULL THEN 1 ELSE 0 END) AS DiscountBand_nullCount,
SUM(CASE WHEN Units_Sold IS NULL THEN 1 ELSE 0 END) AS UnitsSold_nullCount,
SUM(CASE WHEN Manufacturing_Price IS NULL THEN 1 ELSE 0 END) AS MP_nullCount,
SUM(CASE WHEN Sale_Price IS NULL THEN 1 ELSE 0 END) AS Sp_nullCount,
SUM(CASE WHEN Gross_Sales IS NULL THEN 1 ELSE 0 END) AS GS_nullCount,
SUM(CASE WHEN Discounts IS NULL THEN 1 ELSE 0 END) AS Discounts_nullCount,
SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Sales_nullCount,
SUM(CASE WHEN COGS IS NULL THEN 1 ELSE 0 END) AS COGS_nullCount,
SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Profit_nullCount,
SUM(CASE WHEN Date IS NULL THEN 1 ELSE 0 END) AS Date_nullCount,
SUM(CASE WHEN Month_Number IS NULL THEN 1 ELSE 0 END) AS MN_nullCount,
SUM(CASE WHEN Month_Name IS NULL THEN 1 ELSE 0 END) AS Mname_nullCount,
SUM(CASE WHEN Year IS NULL THEN 1 ELSE 0 END) AS Year_nullCount
from fdata;

# Display unique countries
SELECT DISTINCT Country from fdata;


# Display total sales and profit
SELECT Round(SUM(Sales)) as Total_Sales,
round(SUM(Profit)) as Total_Profit
from fdata;

# Display total sales and profit for each segment
SELECT Segment, Round(SUM(Sales)) as Total_Sales,
round(SUM(Profit)) as Total_Profit
from fdata
group by Segment;

# Min, Max and Average Units sold by Product
SELECT Product, min(Units_Sold) as Min_Unit,
round(max(Units_Sold)) as Max_Unit,
round(avg(Units_Sold)) as Avg_Unit
from fdata
group by Product;

# Monthly Sales Trend
SELECT Year, Month_Name, round(SUM(Sales)) as Monthly_Sales
from fdata
group by Year, Month_Name
order by Year, Monthly_Sales;

# Sales by Product and Discount Band
SELECT Product, Discount_Band, round(sum(Sales)) as Total_Sales
from fdata
group by Product, Discount_Band
order by Total_Sales desc;

# Comparison of Average of Manufacturing Price and sale price per Product
SELECT Product, round(avg(Manufacturing_Price)) AS Avg_MF,
round(avg(Sale_Price)) as Avg_SP
from fdata
group by Product;

# Profit Margin by Product
SELECT Product, 
round((SUM(Profit)/SUM(Sales))*100) as Profit_Percentage
from fdata
group by Product;

# COGS vs Profit by Segment
SELECT Segment,
round(sum(COGS)) as Total_COGS,
round(sum(Profit)) as Total_Profit
FROM fdata
group by Segment;

# Find SALES above $50,000.
SELECT * FROM fdata
where Sales >= 50000; 

select count(*) from fdata as total_count where Sales>=50000;

# Find Profit less than 20000 from France
SELECT * FROM fdata
where Profit<=20000 and Country = "France";



# Top 3 countries with highest sales
SELECT Country,
ROUND(SUM(Sales)) as total_sales
from fdata
group by Country
order by total_sales desc
LIMIT 3;

# Top 3 Products by Profit
SELECT Product,
round(sum(Profit)) as Total_Profit
from fdata
group by Product
order by Total_Profit desc
LIMIT 3;

