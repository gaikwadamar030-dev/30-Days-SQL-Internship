-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Number products by descending price within each category.
SELECT category, product_name, price,
       ROW_NUMBER() OVER (PARTITION BY category ORDER BY price DESC, product_id) AS price_rank
FROM products
ORDER BY category, price_rank;

-- 2. Practice 1
-- Question: Number products by ascending stock within each category.
SELECT category, product_name, stock_quantity,
       ROW_NUMBER() OVER (PARTITION BY category ORDER BY stock_quantity ASC, product_id) AS stock_rank
FROM products
ORDER BY category, stock_rank;

-- 3. Practice 2
-- Question: Rank stock quantities within each category using RANK.
SELECT category, product_name, stock_quantity,
       RANK() OVER (PARTITION BY category ORDER BY stock_quantity ASC) AS stock_rank
FROM products
ORDER BY category, stock_rank, product_id;

-- 4. Practice 3
-- Question: Rank stock quantities using DENSE_RANK and compare ties.
SELECT category, product_name, stock_quantity,
       DENSE_RANK() OVER (PARTITION BY category ORDER BY stock_quantity ASC) AS stock_rank
FROM products
ORDER BY category, stock_rank, product_id;

-- RANK skips rank numbers after ties, but DENSE_RANK does not skip numbers.

-- 5. Practice 4
-- Question: Find the three highest-priced products per category.
WITH ranked_products AS (
    SELECT category, product_name, price,
           ROW_NUMBER() OVER (PARTITION BY category ORDER BY price DESC, product_id) AS price_rank
    FROM products
)
SELECT category, product_name, price, price_rank
FROM ranked_products
WHERE price_rank <= 3
ORDER BY category, price_rank;

-- 6. Challenge Task
-- Question: Find the top two products per category with price gap and stock status.
WITH ranked_products AS (
    SELECT category, product_name, price, stock_quantity,
           ROW_NUMBER() OVER (PARTITION BY category ORDER BY price DESC, product_id) AS price_rank,
           MAX(price) OVER (PARTITION BY category) AS highest_price
    FROM products
)
SELECT category, product_name, price,
       highest_price - price AS price_gap,
       CASE
           WHEN stock_quantity < 50 THEN 'Low Stock'
           WHEN stock_quantity <= 300 THEN 'OK Stock'
           ELSE 'Overstocked'
       END AS stock_status
FROM ranked_products
WHERE price_rank <= 2
ORDER BY category, price_rank;
