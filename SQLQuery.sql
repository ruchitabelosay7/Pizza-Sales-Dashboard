select * from pizza_sales

select sum(total_price)AS Total_Revenue from pizza_sales

select sum(total_price)/COUNT(DISTINCT order_id)AS Avg_Order_Value from pizza_sales

select sum(quantity)AS Total_Pizza_Sold from pizza_sales

select count(DISTINCT order_id) AS Total_Order_Placed from pizza_sales

select CAST(CAST(sum(quantity)AS DECIMAL(10,2))/
CAST(count(distinct order_id)AS DECIMAL (10,2))AS DECIMAL(10,2))AS AVG_PIZZA_PER_ORDER  from pizza_sales

--daily trend
select DATENAME(DW,order_date) AS order_day,COUNT(DISTINCT order_id)AS Total_orders from pizza_sales
GROUP BY DATENAME(DW,order_date)

--hourly trend
select DATEPART(HOUR,order_time)AS order_hours,COUNT(DISTINCT order_id) from pizza_sales
GROUP BY DATEPART(HOUR,order_time)
ORDER BY DATEPART(HOUR,order_time)

--SALES BY PIZZA CATEGORY
SELECT pizza_category,sum(total_price),sum(total_price)*100/(select sum(total_price) from pizza_sales)AS PCT
from pizza_sales
--WHERE MONTH(order_date)=5
GROUP BY pizza_category

--SALES BY PIZZA size
SELECT pizza_size,CAST(sum(total_price)AS decimal(10,2)) AS Total_sales,CAST(sum(total_price)*100/(select sum(total_price) from pizza_sales)AS DECIMAL(10,2)) PCT
from pizza_sales
--WHERE MONTH(order_date)=5
GROUP BY pizza_size
ORDER BY PCT DESC

--total pizza sold by category
select sum(quantity),pizza_category from pizza_sales
GROUP BY pizza_category

--top 5best sellers by total pizza sold
select TOP 5 sum(quantity),pizza_name
from pizza_sales
group by pizza_name
order by sum(quantity) DESC

--botom 5 pizza by total pizza sold
select TOP 5 sum(quantity),pizza_name
from pizza_sales
group by pizza_name
order by sum(quantity) 
