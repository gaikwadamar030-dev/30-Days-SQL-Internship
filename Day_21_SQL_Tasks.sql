-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Use multiple CTEs to report clearance-product units sold and revenue by store.
WITH category_avg AS (
    SELECT category, AVG(price) AS avg_price
    FROM products
    GROUP BY category
), clearance_products AS (
    SELECT p.product_id
    FROM products p
    JOIN category_avg c ON p.category = c.category
    WHERE p.stock_quantity > 300 AND p.price > c.avg_price
), store_sales AS (
    SELECT s.store_name, SUM(s.quantity_sold) AS units_sold,
           SUM(s.sale_amount) AS total_revenue
    FROM sales s
    JOIN clearance_products p ON s.product_id = p.product_id
    GROUP BY s.store_name
)
SELECT l.store_name, COALESCE(s.units_sold, 0) AS units_sold,
       COALESCE(s.total_revenue, 0) AS total_revenue
FROM store_locations l
LEFT JOIN store_sales s ON l.store_name = s.store_name
ORDER BY units_sold DESC;

-- 2. Practice Task 1
-- Question: Count premium products priced above category average by category.
WITH category_avg AS (
    SELECT category, AVG(price) AS avg_price
    FROM products
    GROUP BY category
), premium_products AS (
    SELECT p.product_id, p.category
    FROM products p
    JOIN category_avg c ON p.category = c.category
    WHERE p.price > 350 AND p.price > c.avg_price
)
SELECT category, COUNT(*) AS product_count
FROM premium_products
GROUP BY category
ORDER BY category;

-- 3. Practice Task 2
-- Question: Summarize sales of low-stock products.
WITH stock_status AS (
    SELECT product_id,
           CASE
               WHEN stock_quantity < 50 THEN 'Low Stock'
               WHEN stock_quantity <= 300 THEN 'OK Stock'
               ELSE 'Overstocked'
           END AS stock_label
    FROM products
), low_stock_sales AS (
    SELECT s.sale_id, s.sale_amount
    FROM sales s
    JOIN stock_status p ON s.product_id = p.product_id
    WHERE p.stock_label = 'Low Stock'
)
SELECT COUNT(*) AS total_orders, SUM(sale_amount) AS total_revenue
FROM low_stock_sales;

-- 4. Practice Task 3
-- Question: Calculate average non-NULL discount by category.
WITH discounted_products AS (
    SELECT category, discount_percent
    FROM products
    WHERE discount_percent IS NOT NULL
), category_discount AS (
    SELECT category, AVG(discount_percent) AS avg_discount
    FROM discounted_products
    GROUP BY category
)
SELECT category, ROUND(avg_discount::numeric, 2) AS avg_discount
FROM category_discount
ORDER BY category;

-- 5. Practice Task 4
-- Question: Calculate price-band revenue for Powai and Andheri.
WITH price_bands AS (
    SELECT product_id,
           CASE
               WHEN price < 150 THEN 'Budget'
               WHEN price <= 350 THEN 'Mid-Range'
               ELSE 'Premium'
           END AS price_band
    FROM products
), band_revenue AS (
    SELECT p.price_band, SUM(s.sale_amount) AS total_revenue
    FROM sales s
    JOIN price_bands p ON s.product_id = p.product_id
    WHERE s.store_name IN ('GreenLeaf Powai', 'GreenLeaf Andheri')
    GROUP BY p.price_band
)
SELECT price_band, total_revenue
FROM band_revenue
ORDER BY total_revenue DESC;

-- 6. Challenge Task
-- Question: Find the five overstocked products with the largest positive price gap from category average.
WITH category_avg AS (
    SELECT category, AVG(price) AS avg_price
    FROM products
    GROUP BY category
), clearance_products AS (
    SELECT p.product_name, p.category, p.price,
           c.avg_price, p.price - c.avg_price AS price_gap
    FROM products p
    JOIN category_avg c ON p.category = c.category
    WHERE p.stock_quantity > 300 AND p.price > c.avg_price
)
SELECT product_name, category, price,
       ROUND(avg_price::numeric, 2) AS category_avg_price,
       ROUND(price_gap::numeric, 2) AS price_difference
FROM clearance_products
ORDER BY price_gap DESC, product_name
LIMIT 5;
