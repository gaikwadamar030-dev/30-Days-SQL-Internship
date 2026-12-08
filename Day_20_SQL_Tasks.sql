-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Use a CTE to find overstocked products priced above their category average.
WITH category_avg AS (
    SELECT category, AVG(price) AS avg_price
    FROM products
    GROUP BY category
)
SELECT p.product_name, p.category, p.price,
       ROUND(c.avg_price::numeric, 2) AS category_avg_price
FROM products p
JOIN category_avg c ON p.category = c.category
WHERE p.stock_quantity > 300
  AND p.price > c.avg_price
ORDER BY p.category, p.price DESC;

-- 2. Practice Task 1
-- Question: Find categories with average price above 300 using a CTE.
WITH category_avg AS (
    SELECT category, AVG(price) AS avg_price
    FROM products
    GROUP BY category
)
SELECT category, ROUND(avg_price::numeric, 2) AS avg_price
FROM category_avg
WHERE avg_price > 300;

-- 3. Practice Task 2
-- Question: Join store revenue from a CTE to store locations.
WITH store_revenue AS (
    SELECT store_name, SUM(sale_amount) AS total_revenue
    FROM sales
    GROUP BY store_name
)
SELECT l.store_name, l.area, l.city, r.total_revenue
FROM store_revenue r
JOIN store_locations l ON r.store_name = l.store_name
ORDER BY r.total_revenue DESC;

-- 4. Practice Task 3
-- Question: Calculate stock status counts and percentages.
WITH stock_status AS (
    SELECT CASE
               WHEN stock_quantity < 50 THEN 'Low Stock'
               WHEN stock_quantity <= 300 THEN 'OK Stock'
               ELSE 'Overstocked'
           END AS status,
           COUNT(*) AS product_count
    FROM products
    GROUP BY 1
)
SELECT status AS stock_status, product_count,
       ROUND(100.0 * product_count / SUM(product_count) OVER (), 2) AS percentage
FROM stock_status;

-- 5. Practice Task 4
-- Question: Count discounted products with final price below 100.
WITH discounted_products AS (
    SELECT product_id, price * (1 - discount_percent / 100.0) AS final_price
    FROM products
    WHERE discount_percent IS NOT NULL
)
SELECT COUNT(*) AS product_count
FROM discounted_products
WHERE final_price < 100;

-- 6. Challenge Task
-- Question: Compare store average sale amounts against the company average.
WITH company_avg AS (
    SELECT AVG(sale_amount) AS avg_sale
    FROM sales
), store_avg AS (
    SELECT store_name, AVG(sale_amount) AS avg_sale
    FROM sales
    GROUP BY store_name
)
SELECT s.store_name,
       ROUND(s.avg_sale::numeric, 2) AS store_avg_sale,
       ROUND(c.avg_sale::numeric, 2) AS company_avg_sale,
       ROUND((s.avg_sale - c.avg_sale)::numeric, 2) AS difference
FROM store_avg s
CROSS JOIN company_avg c
WHERE s.avg_sale > c.avg_sale
ORDER BY difference DESC;
