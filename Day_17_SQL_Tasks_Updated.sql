-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Summarize sales count and revenue by month.
SELECT TO_CHAR(DATE_TRUNC('month', sale_date), 'FMMonth YYYY') AS month_name,
       COUNT(*) AS total_sales,
       SUM(sale_amount) AS total_revenue
FROM sales
GROUP BY DATE_TRUNC('month', sale_date)
ORDER BY DATE_TRUNC('month', sale_date);

-- 2. Practice Task 1
-- Question: Summarize sales by day of week.
SELECT TO_CHAR(sale_date, 'FMDay') AS day_name,
       COUNT(*) AS total_sales,
       SUM(sale_amount) AS total_revenue
FROM sales
GROUP BY EXTRACT(DOW FROM sale_date), TO_CHAR(sale_date, 'FMDay')
ORDER BY EXTRACT(DOW FROM sale_date);

-- 3. Practice Task 2
-- Question: Find the five weeks with highest revenue.
SELECT DATE_TRUNC('week', sale_date)::date AS week_start,
       COUNT(*) AS total_sales,
       SUM(sale_amount) AS total_revenue
FROM sales
GROUP BY DATE_TRUNC('week', sale_date)
ORDER BY total_revenue DESC
LIMIT 5;

-- 4. Practice Task 3
-- Question: Count sales and revenue from August 1 through August 14, 2026.
SELECT COUNT(*) AS total_sales,
       COALESCE(SUM(sale_amount), 0) AS total_revenue
FROM sales
WHERE sale_date >= DATE '2026-08-01'
  AND sale_date < DATE '2026-08-15';

-- 5. Practice Task 4
-- Question: Count previously sold products inactive for more than 30 days relative to the latest sale date.
SELECT COUNT(*) AS inactive_products
FROM (
    SELECT product_id, MAX(sale_date) AS last_sale
    FROM sales
    WHERE product_id IS NOT NULL
    GROUP BY product_id
) p
WHERE last_sale < (SELECT MAX(sale_date) FROM sales) - INTERVAL '30 days';

-- 6. Challenge Task
-- Question: Compare weekday and weekend revenue and average revenue per sale.
SELECT CASE
           WHEN EXTRACT(DOW FROM sale_date) IN (0, 6) THEN 'Weekend'
           ELSE 'Weekday'
       END AS day_type,
       COUNT(*) AS total_sales,
       SUM(sale_amount) AS total_revenue,
       ROUND(AVG(sale_amount)::numeric, 2) AS average_revenue_per_sale
FROM sales
WHERE sale_date IS NOT NULL
GROUP BY 1
ORDER BY 1;

-- Conclusion (based on the official Day 17 results):
-- Weekend average revenue per sale is about 12% higher,
-- but total weekday revenue is higher overall.
