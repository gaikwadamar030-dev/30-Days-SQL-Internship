-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task - Store Performance Ranking
-- Question: Rank stores by revenue and label ranks 1-2 Top Performer, rank 3 Steady and ranks 4-5 Needs Review.
WITH ranked_stores AS (
    SELECT store_name, total_revenue,
           RANK() OVER (ORDER BY total_revenue DESC) AS store_rank
    FROM store_performance_view
)
SELECT store_name, total_revenue, store_rank,
       CASE
           WHEN store_rank IN (1, 2) THEN 'Top Performer'
           WHEN store_rank = 3 THEN 'Steady'
           WHEN store_rank IN (4, 5) THEN 'Needs Review'
       END AS performance_label
FROM ranked_stores
ORDER BY store_rank ASC;

-- 2. Practice Task 1 - CTE Basics
-- Question: Create a store_revenue CTE and sort by revenue descending.
WITH store_revenue AS (
    SELECT store_name, total_revenue
    FROM store_performance_view
)
SELECT * FROM store_revenue
ORDER BY total_revenue DESC;

-- 3. Practice Task 2 - JOIN + GROUP BY
-- Question: Join products and sales to summarize revenue and sales count by category.
SELECT p.category,
       SUM(s.total_amount) AS total_revenue,
       COUNT(*) AS number_of_sales
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 4. Practice Task 3 - Window Function
-- Question: Add category revenue rank using RANK.
SELECT p.category,
       SUM(s.total_amount) AS total_revenue,
       COUNT(*) AS number_of_sales,
       RANK() OVER (ORDER BY SUM(s.total_amount) DESC) AS category_rank
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 5. Practice Task 4 - NULL Handling
-- Question: Calculate effective price with COALESCE and show the five highest discounts.
SELECT product_name, price, discount_percent,
       price - (price * COALESCE(discount_percent, 0) / 100.0)
           AS effective_price
FROM products
ORDER BY discount_percent DESC NULLS LAST
LIMIT 5;

-- 6. Practice Task 5 - Subquery in HAVING
-- Question: Find categories with revenue above company average category revenue using a HAVING subquery.
SELECT p.category, SUM(s.total_amount) AS total_revenue
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.category
HAVING SUM(s.total_amount) > (
    SELECT SUM(s2.total_amount) / NULLIF(COUNT(DISTINCT p2.category), 0)
    FROM sales s2
    JOIN products p2 ON s2.product_id = p2.product_id
)
ORDER BY total_revenue DESC;

-- 7. Challenge Task - Clearance Planning Report
-- Question: Find premium overstocked products and summarize count and locked stock value by category.
WITH classified_products AS (
    SELECT category, price, stock_quantity,
           CASE WHEN price > 350 THEN 'Premium' ELSE 'Other' END AS price_band,
           CASE WHEN stock_quantity > 300 THEN 'Overstocked' ELSE 'Other' END AS stock_status
    FROM products
)
SELECT category, COUNT(*) AS product_count,
       SUM(price * stock_quantity) AS locked_stock_value
FROM classified_products
WHERE price_band = 'Premium' AND stock_status = 'Overstocked'
GROUP BY category
ORDER BY locked_stock_value DESC;
