-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Combine low-stock and never-sold products using UNION.
SELECT product_id, product_name, category
FROM products
WHERE stock_quantity < 50
UNION
SELECT product_id, product_name, category
FROM products p
WHERE NOT EXISTS (
    SELECT 1 FROM sales s
    WHERE s.product_id = p.product_id
);

-- 2. Practice Task 1
-- Question: Repeat using UNION ALL and compare row counts.
SELECT product_id, product_name, category
FROM products
WHERE stock_quantity < 50
UNION ALL
SELECT product_id, product_name, category
FROM products p
WHERE NOT EXISTS (
    SELECT 1 FROM sales s
    WHERE s.product_id = p.product_id
);

SELECT
    (SELECT COUNT(*) FROM (
        SELECT product_id, product_name, category
        FROM products WHERE stock_quantity < 50
        UNION
        SELECT product_id, product_name, category
        FROM products p
        WHERE NOT EXISTS (SELECT 1 FROM sales s WHERE s.product_id = p.product_id)
    ) AS u) AS union_count,
    (SELECT COUNT(*) FROM (
        SELECT product_id, product_name, category
        FROM products WHERE stock_quantity < 50
        UNION ALL
        SELECT product_id, product_name, category
        FROM products p
        WHERE NOT EXISTS (SELECT 1 FROM sales s WHERE s.product_id = p.product_id)
    ) AS ua) AS union_all_count;

-- UNION removes duplicate rows, while UNION ALL keeps them.

-- 3. Practice Task 2
-- Question: Find low-stock products priced above their category average using INTERSECT.
SELECT product_id, product_name, category, price, stock_quantity
FROM products
WHERE stock_quantity < 50
INTERSECT
SELECT product_id, product_name, category, price, stock_quantity
FROM products p
WHERE price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category = p.category
);

-- 4. Practice Task 3
-- Question: Find overstocked products that have been sold using EXCEPT.
SELECT product_id, product_name, category, stock_quantity
FROM products
WHERE stock_quantity > 300
EXCEPT
SELECT product_id, product_name, category, stock_quantity
FROM products p
WHERE NOT EXISTS (
    SELECT 1 FROM sales s
    WHERE s.product_id = p.product_id
);

-- 5. Practice Task 4
-- Question: Find dates unique to Andheri and dates common to Andheri and Vashi.
SELECT sale_date
FROM sales
WHERE store_name = 'GreenLeaf Andheri'
EXCEPT
SELECT sale_date
FROM sales
WHERE store_name = 'GreenLeaf Vashi'
ORDER BY sale_date;

SELECT sale_date
FROM sales
WHERE store_name = 'GreenLeaf Andheri'
INTERSECT
SELECT sale_date
FROM sales
WHERE store_name = 'GreenLeaf Vashi'
ORDER BY sale_date;

-- 6. Challenge Task
-- Question: List low-stock, never-sold and overstocked products with reason labels.
SELECT product_id, product_name, category, 'Low Stock' AS reason
FROM products
WHERE stock_quantity < 50
UNION
SELECT product_id, product_name, category, 'Never Sold' AS reason
FROM products p
WHERE NOT EXISTS (
    SELECT 1 FROM sales s
    WHERE s.product_id = p.product_id
)
UNION
SELECT product_id, product_name, category, 'Overstocked' AS reason
FROM products
WHERE stock_quantity > 300
ORDER BY product_id, reason;
