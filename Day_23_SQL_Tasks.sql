-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Calculate daily revenue and running revenue by store.
WITH daily_sales AS (
    SELECT store_name, sale_date, SUM(sale_amount) AS daily_revenue
    FROM sales
    GROUP BY store_name, sale_date
)
SELECT store_name, sale_date, daily_revenue,
       SUM(daily_revenue) OVER (
           PARTITION BY store_name ORDER BY sale_date
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_total
FROM daily_sales
ORDER BY store_name, sale_date;

-- 2. Practice 1
-- Question: Calculate company-wide daily running revenue.
WITH daily_sales AS (
    SELECT sale_date, SUM(sale_amount) AS daily_revenue
    FROM sales
    GROUP BY sale_date
)
SELECT sale_date, daily_revenue,
       SUM(daily_revenue) OVER (ORDER BY sale_date) AS running_total
FROM daily_sales
ORDER BY sale_date;

-- 3. Practice 2
-- Question: Calculate running daily revenue by category.
WITH daily_sales AS (
    SELECT p.category, s.sale_date, SUM(s.sale_amount) AS daily_revenue
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    GROUP BY p.category, s.sale_date
)
SELECT category, sale_date, daily_revenue,
       SUM(daily_revenue) OVER (
           PARTITION BY category ORDER BY sale_date
       ) AS running_total
FROM daily_sales
ORDER BY category, sale_date;

-- 4. Practice 3
-- Question: Calculate running average sale amount for Andheri.
SELECT sale_id, sale_date, sale_amount,
       ROUND(AVG(sale_amount) OVER (
           ORDER BY sale_date, sale_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ), 2) AS running_average
FROM sales
WHERE store_name = 'GreenLeaf Andheri'
ORDER BY sale_date, sale_id;

-- 5. Practice 4
-- Question: Calculate running order counts by store and find when each reaches 100 orders.
SELECT store_name, sale_date, sale_id,
       COUNT(*) OVER (
           PARTITION BY store_name ORDER BY sale_date, sale_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_count
FROM sales
ORDER BY store_name, sale_date, sale_id;

-- First store to reach 100 orders (one sales row = one order)
WITH order_counts AS (
    SELECT store_name, sale_date,
           COUNT(*) OVER (
               PARTITION BY store_name ORDER BY sale_date, sale_id
           ) AS running_count
    FROM sales
)
SELECT store_name, sale_date AS crossing_date
FROM order_counts
WHERE running_count = 100
ORDER BY crossing_date, store_name;

-- 6. Challenge Task
-- Question: Find the date each store reaches cumulative revenue of 1,000,000.
WITH daily_sales AS (
    SELECT store_name, sale_date, SUM(sale_amount) AS daily_revenue
    FROM sales
    GROUP BY store_name, sale_date
), running_sales AS (
    SELECT store_name, sale_date,
           SUM(daily_revenue) OVER (
               PARTITION BY store_name ORDER BY sale_date
           ) AS running_total
    FROM daily_sales
)
SELECT store_name, MIN(sale_date) AS crossing_date
FROM running_sales
WHERE running_total >= 1000000
GROUP BY store_name
ORDER BY crossing_date, store_name;
