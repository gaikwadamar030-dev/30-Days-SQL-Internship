-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Classify products into Budget, Mid-Range and Premium price bands and summarize counts and average prices.

SELECT product_name, price,
       CASE
           WHEN price < 150 THEN 'Budget'
           WHEN price <= 350 THEN 'Mid-Range'
           ELSE 'Premium'
       END AS price_band
FROM products;

SELECT price_band, COUNT(*) AS product_count,
       ROUND(AVG(price)::numeric, 2) AS average_price
FROM (
    SELECT price,
           CASE
               WHEN price < 150 THEN 'Budget'
               WHEN price <= 350 THEN 'Mid-Range'
               ELSE 'Premium'
           END AS price_band
    FROM products
) p
GROUP BY price_band;

-- 2. Practice Task 1
-- Question: Count products by stock status.

SELECT stock_status, COUNT(*) AS product_count
FROM (
    SELECT CASE
               WHEN stock_quantity < 50 THEN 'Low Stock'
               WHEN stock_quantity <= 300 THEN 'OK Stock'
               ELSE 'Overstocked'
           END AS stock_status
    FROM products
) p
GROUP BY stock_status;

-- 3. Practice Task 2
-- Question: Classify stores by total revenue.

SELECT store_name, SUM(sale_amount) AS total_revenue,
       CASE
           WHEN SUM(sale_amount) >= 2150000 THEN 'High'
           WHEN SUM(sale_amount) >= 2000000 THEN 'Medium'
           ELSE 'Low'
       END AS revenue_band
FROM sales
GROUP BY store_name
ORDER BY total_revenue DESC;

-- 4. Practice Task 3
-- Question: Compare weekday and weekend sales counts and revenue.

SELECT day_type, COUNT(*) AS total_sales,
       SUM(sale_amount) AS total_revenue
FROM (
    SELECT sale_amount,
           CASE
               WHEN EXTRACT(DOW FROM sale_date) IN (0, 6) THEN 'Weekend'
               ELSE 'Weekday'
           END AS day_type
    FROM sales
) s
GROUP BY day_type;

-- 5. Practice Task 4
-- Question: Count products in each price band by category.

SELECT category,
       SUM(CASE WHEN price < 150 THEN 1 ELSE 0 END) AS budget_count,
       SUM(CASE WHEN price BETWEEN 150 AND 350 THEN 1 ELSE 0 END) AS mid_range_count,
       SUM(CASE WHEN price > 350 THEN 1 ELSE 0 END) AS premium_count
FROM products
GROUP BY category
ORDER BY category;

-- 6. Challenge Task
-- Question: Find premium products with low stock and display both classifications.

SELECT product_name, brand, category, price, stock_quantity,
       CASE
           WHEN price < 150 THEN 'Budget'
           WHEN price <= 350 THEN 'Mid-Range'
           ELSE 'Premium'
       END AS price_band,
       CASE
           WHEN stock_quantity < 50 THEN 'Low Stock'
           WHEN stock_quantity <= 300 THEN 'OK Stock'
           ELSE 'Overstocked'
       END AS stock_status
FROM products
WHERE price > 350 AND stock_quantity < 50
ORDER BY stock_quantity ASC;
