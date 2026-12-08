-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Combine products with stock below 20 or price above 500 using UNION.
SELECT product_id, product_name, category, price, stock_quantity
FROM products
WHERE stock_quantity < 20
UNION
SELECT product_id, product_name, category, price, stock_quantity
FROM products
WHERE price > 500;

-- 2. Practice Task 1
-- Question: Repeat using UNION ALL and compare duplicate behavior.
SELECT product_id, product_name, category, price, stock_quantity
FROM products
WHERE stock_quantity < 20
UNION ALL
SELECT product_id, product_name, category, price, stock_quantity
FROM products
WHERE price > 500;

-- UNION ALL keeps duplicate rows when a product matches both conditions.
-- Compare the number of rows returned by queries 1 and 2.

-- 3. Practice Task 2
-- Question: List products sold at Vashi or Thane using UNION.
SELECT DISTINCT p.product_name
FROM products p
JOIN sales s ON p.product_id = s.product_id
WHERE s.store_name = 'GreenLeaf Vashi'
UNION
SELECT DISTINCT p.product_name
FROM products p
JOIN sales s ON p.product_id = s.product_id
WHERE s.store_name = 'GreenLeaf Thane';

-- 4. Practice Task 3
-- Question: Combine total revenue for Andheri and Powai.
SELECT 'GreenLeaf Andheri' AS store_name,
       COALESCE(SUM(sale_amount), 0) AS total_revenue
FROM sales
WHERE store_name = 'GreenLeaf Andheri'
UNION ALL
SELECT 'GreenLeaf Powai' AS store_name,
       COALESCE(SUM(sale_amount), 0) AS total_revenue
FROM sales
WHERE store_name = 'GreenLeaf Powai';

-- 5. Practice Task 4
-- Question: Combine high-value and low-stock alerts using UNION ALL.
SELECT product_id, product_name, category, price, stock_quantity,
       'High Value Alert' AS flag
FROM products
WHERE price > 500
UNION ALL
SELECT product_id, product_name, category, price, stock_quantity,
       'Low Stock Alert' AS flag
FROM products
WHERE stock_quantity < 15;

-- 6. Challenge Task
-- Question: List Beverages and Dairy products never sold at Andheri or Powai, with separate store labels.
SELECT p.product_name, p.category, p.price,
       'Never Sold at GreenLeaf Andheri' AS issue
FROM products p
WHERE p.category IN ('Beverages', 'Dairy')
AND NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.product_id = p.product_id
    AND s.store_name = 'GreenLeaf Andheri'
)
UNION ALL
SELECT p.product_name, p.category, p.price,
       'Never Sold at GreenLeaf Powai' AS issue
FROM products p
WHERE p.category IN ('Beverages', 'Dairy')
AND NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.product_id = p.product_id
    AND s.store_name = 'GreenLeaf Powai'
);
