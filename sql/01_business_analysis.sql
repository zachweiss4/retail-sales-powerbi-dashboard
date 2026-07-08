-- Executive KPIs
SELECT ROUND(SUM(sales),2) AS revenue, ROUND(SUM(profit),2) AS profit,
       ROUND(100.0*SUM(profit)/NULLIF(SUM(sales),0),2) AS margin_pct,
       COUNT(DISTINCT order_id) AS orders, SUM(quantity) AS units
FROM sales;

-- Monthly sales and year-over-year growth
WITH monthly AS (
 SELECT substr(order_date,1,7) AS month, SUM(sales) AS revenue, SUM(profit) AS profit
 FROM sales GROUP BY 1
)
SELECT month, ROUND(revenue,2) revenue, ROUND(profit,2) profit,
 ROUND(100.0*(revenue-LAG(revenue,12) OVER(ORDER BY month))/NULLIF(LAG(revenue,12) OVER(ORDER BY month),0),2) yoy_pct
FROM monthly ORDER BY month;

-- Category and sub-category profitability
SELECT category, sub_category, ROUND(SUM(sales),2) revenue, ROUND(SUM(profit),2) profit,
 ROUND(100.0*SUM(profit)/NULLIF(SUM(sales),0),2) margin_pct
FROM sales GROUP BY category, sub_category ORDER BY profit DESC;

-- Discount leakage: revenue and profit by discount band
SELECT CASE WHEN discount=0 THEN '0%'
            WHEN discount<=0.10 THEN '1-10%'
            WHEN discount<=0.20 THEN '11-20%'
            WHEN discount<=0.30 THEN '21-30%' ELSE '31%+' END discount_band,
       ROUND(SUM(sales),2) revenue, ROUND(SUM(profit),2) profit,
       ROUND(100.0*SUM(profit)/NULLIF(SUM(sales),0),2) margin_pct
FROM sales GROUP BY 1 ORDER BY MIN(discount);

-- Regional scorecard
SELECT region, ROUND(SUM(sales),2) revenue, ROUND(SUM(profit),2) profit,
 COUNT(DISTINCT order_id) orders, ROUND(AVG(ship_days),1) avg_ship_days
FROM sales GROUP BY region ORDER BY revenue DESC;

-- Products destroying the most value (minimum $5,000 sales)
SELECT product_name, sub_category, ROUND(SUM(sales),2) revenue, ROUND(SUM(profit),2) profit
FROM sales GROUP BY product_name, sub_category HAVING SUM(sales)>=5000
ORDER BY profit ASC LIMIT 15;
