-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Find products priced above the overall average.
SELECT product_name, category, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- 2. Practice 1
-- Question: Find products priced above their category average.
SELECT p.product_name, p.category, p.price
FROM products p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category = p.category
)
ORDER BY p.category, p.price DESC;

-- 3. Practice 2
-- Question: Find products never sold.
SELECT p.product_name, p.category, p.price, p.stock_quantity
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.product_id = p.product_id
)
ORDER BY p.stock_quantity DESC;

-- 4. Practice 3
-- Question: Display each product with its category average price.
SELECT p.product_name, p.category, p.price,
       (SELECT ROUND(AVG(p2.price)::numeric, 2)
        FROM products p2
        WHERE p2.category = p.category) AS category_avg_price
FROM products p;

-- 5. Practice 4
-- Question: Find stores with revenue above average store revenue.
SELECT store_name, SUM(sale_amount) AS store_revenue
FROM sales
GROUP BY store_name
HAVING SUM(sale_amount) > (
    SELECT AVG(store_revenue)
    FROM (
        SELECT SUM(sale_amount) AS store_revenue
        FROM sales
        GROUP BY store_name
    ) AS store_totals
);

-- 6. Challenge Task
-- Question: Find overstocked products never sold.
SELECT p.product_name, p.category, p.price, p.stock_quantity
FROM products p
WHERE p.stock_quantity > 300
AND NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.product_id = p.product_id
)
ORDER BY p.stock_quantity DESC;
