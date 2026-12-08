SELECT * FROM pizza_sales

---1. KEY PERFORMANCE INDICATORS----
--TOTAL REVENUE
select sum(total_price) as Total_Revenue from pizza_sales

--AVERAGE ORDER VALUE
SELECT SUM(total_price) / COUNT (DISTINCT order_id) as Avg_Order_Value from pizza_sales

--TOTAL PIZZA SOLD
SELECT SUM(quantity) from pizza_sales

--TOTAL ORDERS PLACED
SELECT COUNT(DISTINCT order_id) as Total_Orders  FROM pizza_sales

--AVERAGE PIZZAS PER ORDER
SELECT CAST (CAST(SUM (quantity) AS DECIMAL (10,2)) / 
CAST (COUNT (DISTINCT order_id) AS DECIMAL (10,2)) AS DECIMAL (10,2))  AS Avg_Pizzas_Per_Order from pizza_sales

--2. CHARTS REQUIREMENTS
--DAILY TREND FOR TOTAL ORDERS 
SELECT DATENAME (DW, order_date) as Order_day, COUNT(DISTINCT order_id) AS Total_orders from pizza_sales
GROUP BY DATENAME (DW, order_date)

--MONTHLY TREND FOR TOTAL ORDERS 
SELECT DATENAME (Month, order_date) as Month_Name, COUNT (DISTINCT order_id) AS Total_Orders from pizza_sales
GROUP BY DATENAME (Month, order_date)
ORDER BY Total_Orders DESC

--PERCENTAGE OF SALES BY PIZZA CATEGORY
SELECT pizza_category, SUM (Total_price) as Total_Sales, SUM (total_price) * 100 / (SELECT SUM (total_price) from pizza_sales) as PCT
from pizza_sales 
--WHERE MONTH (order_date) = 1 
GROUP BY  pizza_category

--PERCENTAGE OF SALES BY PIZZA SIZE
SELECT pizza_size, CAST( SUM (Total_price) AS DECIMAL (10,2)) as Total_Sales, CAST (SUM (total_price) * 100 / (SELECT SUM (total_price) from pizza_sales WHERE DATEPART (quarter, order_date) =1) AS DECIMAL (10,2) ) as PCT
from pizza_sales
WHERE DATEPART (quarter, order_date) =1
GROUP BY  pizza_size
ORDER BY PCT DESC

--TOP 5 BEST SELLERS BY REVENUE, TOTAL QUANTITY AND TOTAL ORDERS 
--Revenue
 
--Total Quantity
SELECT TOP 5 pizza_name, SUM (quantity) as Total_Quantity from pizza_sales
GROUP BY pizza_name
ORDER BY Total_Quantity DESC
--Total Orders
SELECT TOP 5 pizza_name,  COUNT(DISTINCT order_id) as Total_Orders from pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders DESC

--BOTTOM 5 BEST SELLERS BY REVENUE, TOTAL QUANTITY AND TOTAL ORDERS 
SELECT TOP 5 pizza_name, SUM (Total_price) as Total_Revenue from pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue ASC 
--Total Quantity
SELECT TOP 5 pizza_name, SUM (quantity) as Total_Quantity from pizza_sales
GROUP BY pizza_name
ORDER BY Total_Quantity ASC
--Total Orders
SELECT TOP 5 pizza_name,  COUNT(DISTINCT order_id) as Total_Orders from pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders ASC
