-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Display missing discounts as zero using COALESCE.
SELECT product_name, price, discount_percent,
       COALESCE(discount_percent, 0) AS display_discount
FROM products;

-- 2. Practice Task 1
-- Question: Find products with NULL discounts.
SELECT product_name, category, price
FROM products
WHERE discount_percent IS NULL;

-- 3. Practice Task 2
-- Question: Find products with non-NULL discounts.
SELECT product_name, category, discount_percent
FROM products
WHERE discount_percent IS NOT NULL
ORDER BY discount_percent DESC;

-- 4. Practice Task 3
-- Question: Count products with and without discounts by category.
SELECT category,
       COUNT(discount_percent) AS with_discount,
       COUNT(*) - COUNT(discount_percent) AS without_discount
FROM products
GROUP BY category
ORDER BY category;

-- 5. Practice Task 4
-- Question: Calculate revenue per unit in stock while avoiding division by zero.
SELECT p.product_id, p.product_name, p.stock_quantity,
       COALESCE(SUM(s.sale_amount), 0) AS total_revenue,
       COALESCE(SUM(s.sale_amount), 0)::numeric /
       NULLIF(p.stock_quantity, 0) AS revenue_per_unit_in_stock
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name, p.stock_quantity;

-- 6. Challenge Task
-- Question: Calculate discounted prices, flag prices below 50 and count flagged products.
WITH discounted_products AS (
    SELECT product_id, product_name, price, discount_percent,
           price * (1 - discount_percent / 100.0) AS final_price
    FROM products
    WHERE discount_percent IS NOT NULL
)
SELECT product_id, product_name, price, discount_percent,
       ROUND(final_price::numeric, 2) AS final_price,
       CASE
           WHEN final_price < 50 THEN 'Review Required'
           ELSE 'OK'
       END AS price_flag,
       COUNT(*) FILTER (WHERE final_price < 50) OVER () AS below_50_count
FROM discounted_products
ORDER BY final_price;
