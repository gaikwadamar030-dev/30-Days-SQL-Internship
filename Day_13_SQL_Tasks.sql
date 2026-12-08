-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Find products that have been sold using EXISTS.
SELECT product_id, product_name, brand, category, price
FROM products p
WHERE EXISTS (
    SELECT 1 FROM sales s
    WHERE s.product_id = p.product_id
)
ORDER BY category, product_name;

-- 2. Practice Task 1
-- Question: Find products never sold using NOT EXISTS.
SELECT product_id, product_name, brand, category, price
FROM products p
WHERE NOT EXISTS (
    SELECT 1 FROM sales s
    WHERE s.product_id = p.product_id
)
ORDER BY category, product_name;

-- 3. Practice Task 2
-- Question: Find products sold at GreenLeaf Vashi using IN.
SELECT product_id, product_name
FROM products
WHERE product_id IN (
    SELECT product_id FROM sales
    WHERE store_name = 'GreenLeaf Vashi'
);

-- 4. Practice Task 3
-- Question: Find products not sold at GreenLeaf Vashi using NOT IN.
SELECT product_id, product_name
FROM products
WHERE product_id NOT IN (
    SELECT product_id FROM sales
    WHERE store_name = 'GreenLeaf Vashi'
    AND product_id IS NOT NULL
);

-- 5. Practice Task 4
-- Question: Find Personal Care products not sold at GreenLeaf Thane.
SELECT product_id, product_name, price
FROM products p
WHERE category = 'Personal Care'
AND NOT EXISTS (
    SELECT 1 FROM sales s
    WHERE s.product_id = p.product_id
    AND s.store_name = 'GreenLeaf Thane'
)
ORDER BY price DESC;

-- 6. Challenge Task
-- Question: Find Beverages and Dairy products not sold at either Andheri or Powai.
SELECT product_id, product_name, brand, category, price
FROM products p
WHERE category IN ('Beverages', 'Dairy')
AND NOT EXISTS (
    SELECT 1 FROM sales s
    WHERE s.product_id = p.product_id
    AND s.store_name IN ('GreenLeaf Andheri', 'GreenLeaf Powai')
)
ORDER BY category, product_name;
