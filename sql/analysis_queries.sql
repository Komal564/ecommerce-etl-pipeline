USE ecommerce_etl;

-- 0. Row count (9994 hona chahiye)
SELECT COUNT(*) AS total_rows FROM sales;

-- 1. KPIs
SELECT ROUND(SUM(sales), 2)                            AS total_sales,
       ROUND(SUM(profit), 2)                           AS total_profit,
       COUNT(DISTINCT order_id)                        AS total_orders,
       COUNT(DISTINCT customer_id)                     AS total_customers,
       ROUND(SUM(sales) / COUNT(DISTINCT order_id), 2) AS avg_order_value,
       ROUND(AVG(discount), 4)                         AS average_discount
FROM sales;

-- 2. 2017 check (Tableau: sales 733,215, profit 93,439, orders 1,687)
SELECT ROUND(SUM(sales), 2)     AS total_sales,
       ROUND(SUM(profit), 2)    AS total_profit,
       COUNT(DISTINCT order_id) AS total_orders
FROM sales
WHERE order_year = 2017;

-- 3. ACC. TO YEAR
SELECT order_year,
       ROUND(SUM(sales), 2)  AS yearly_sales,
       ROUND(SUM(profit), 2) AS yearly_profit
FROM sales
GROUP BY order_year
ORDER BY order_year;

-- 4. Top 5 months by sales
SELECT order_year, order_month, ROUND(SUM(sales), 2) AS monthly_sales
FROM sales
GROUP BY order_year, order_month
ORDER BY monthly_sales DESC
LIMIT 5;

-- 5. Category
SELECT category,
       COUNT(*)              AS total_records,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY category
ORDER BY total_sales DESC;

-- 6. Sub-category
SELECT sub_category,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY sub_category
ORDER BY total_sales DESC;

-- 7. Region
SELECT region,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

-- 8. Segment
SELECT segment,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY segment
ORDER BY total_sales DESC;

-- 9. Top 10 states
SELECT state,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;

-- 10. Top 10 cities (city + state)
SELECT city, state,
       COUNT(DISTINCT order_id) AS total_orders,
       ROUND(SUM(sales), 2)     AS total_sales,
       ROUND(SUM(profit), 2)    AS total_profit
FROM sales
GROUP BY city, state
ORDER BY total_sales DESC
LIMIT 10;

-- 11. Ship mode
SELECT ship_mode,
       COUNT(DISTINCT order_id)     AS total_orders,
       ROUND(SUM(sales), 2)         AS total_sales,
       ROUND(SUM(profit), 2)        AS total_profit,
       ROUND(AVG(delivery_days), 2) AS avg_delivery_days
FROM sales
GROUP BY ship_mode
ORDER BY total_sales DESC;

-- 12. Discount level
SELECT CASE
           WHEN discount = 0     THEN 'No Discount'
           WHEN discount <= 0.20 THEN 'Low Discount'
           WHEN discount <= 0.40 THEN 'Medium Discount'
           ELSE 'High Discount'
       END AS discount_level,
       COUNT(*)              AS total_records,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY discount_level
ORDER BY MIN(discount);

-- 13. Top 10 profitable products
SELECT product_name,
       SUM(quantity)         AS total_quantity,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- 14. Top 10 loss-making products
SELECT product_name,
       SUM(quantity)         AS total_quantity,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_profit ASC
LIMIT 10;

-- 15. Top 10 customers
SELECT customer_name,
       COUNT(DISTINCT order_id) AS total_orders,
       ROUND(SUM(sales), 2)     AS total_sales,
       ROUND(SUM(profit), 2)    AS total_profit
FROM sales
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 16. Tables ki list
SHOW TABLES;

SELECT ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce_etl.sales
WHERE order_year = 2017;