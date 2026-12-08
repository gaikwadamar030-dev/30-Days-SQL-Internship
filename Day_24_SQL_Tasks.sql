-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Show previous and next prices for Beverages using LAG and LEAD.
SELECT product_name, price,
       LAG(price) OVER (ORDER BY price, product_id) AS previous_cheaper_price,
       LEAD(price) OVER (ORDER BY price, product_id) AS next_costlier_price
FROM products
WHERE category = 'Beverages'
ORDER BY price, product_id;

-- 2. Practice Task 1
-- Question: Show previous prices for Dairy.
SELECT product_name, price,
       LAG(price) OVER (ORDER BY price, product_id) AS previous_cheaper_price
FROM products
WHERE category = 'Dairy'
ORDER BY price, product_id;

-- 3. Practice Task 2
-- Question: Show next prices for Snacks & Namkeen.
SELECT product_name, price,
       LEAD(price) OVER (ORDER BY price, product_id) AS next_costlier_price
FROM products
WHERE category = 'Snacks & Namkeen'
ORDER BY price, product_id;

-- 4. Practice Task 3
-- Question: Compare Andheri daily revenue with the previous recorded day.
WITH daily_sales AS (
    SELECT sale_date, SUM(sale_amount) AS daily_revenue
    FROM sales
    WHERE store_name = 'GreenLeaf Andheri'
    GROUP BY sale_date
), previous_sales AS (
    SELECT sale_date, daily_revenue,
           LAG(daily_revenue) OVER (ORDER BY sale_date) AS previous_day_revenue
    FROM daily_sales
)
SELECT sale_date, daily_revenue, previous_day_revenue,
       daily_revenue - previous_day_revenue AS change
FROM previous_sales
ORDER BY sale_date;

-- 5. Practice Task 4
-- Question: Find price gaps above 100 within categories.
WITH price_gaps AS (
    SELECT category, product_name, price,
           price - LAG(price) OVER (
               PARTITION BY category ORDER BY price, product_id
           ) AS price_gap
    FROM products
)
SELECT category, product_name, price, price_gap
FROM price_gaps
WHERE price_gap > 100
ORDER BY price_gap DESC;

-- 6. Challenge Task
-- Question: Find the five largest price gaps within the three specified grocery categories.
WITH price_gaps AS (
    SELECT category, product_name, brand, price,
           price - LAG(price) OVER (
               PARTITION BY category ORDER BY price, product_id
           ) AS price_gap
    FROM products
    WHERE category IN ('Grocery - Rice & Grains',
                       'Grocery - Cooking Oil',
                       'Grocery - Atta & Flour')
)
SELECT category, product_name, brand, price, price_gap
FROM price_gaps
WHERE price_gap IS NOT NULL
ORDER BY price_gap DESC, category, product_name
LIMIT 5;
