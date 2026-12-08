-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Insert product 509 and verify the record and product count.

INSERT INTO products (product_id, product_name, brand, category, unit,
                      price, stock_quantity, discount_percent)
VALUES (509, 'Aashirvaad Select Sharbati Atta', 'Aashirvaad',
        'Grocery - Atta & Flour', '5 kg', 245.50, 120, NULL);

SELECT * FROM products WHERE product_id = 509;

SELECT COUNT(*) AS total_products FROM products;


-- 2. Practice Task 1
-- Question: Update product 6 price to 248.20 and verify before and after.

SELECT product_id, product_name, price
FROM products WHERE product_id = 6;

UPDATE products
SET price = 248.20
WHERE product_id = 6;

SELECT product_id, product_name, price
FROM products WHERE product_id = 6;


-- 3. Practice Task 2
-- Question: Update product 10 stock to 65 and verify before and after.

SELECT product_id, product_name, stock_quantity
FROM products WHERE product_id = 10;

UPDATE products
SET stock_quantity = 65
WHERE product_id = 10;

SELECT product_id, product_name, stock_quantity
FROM products WHERE product_id = 10;


-- 4. Practice Task 3
-- Question: Delete sale 5 and check the sales count.

SELECT * FROM sales WHERE sale_id = 5;

DELETE FROM sales WHERE sale_id = 5;

SELECT COUNT(*) AS total_sales FROM sales;


-- 5. Practice Task 4
-- Question: Insert products 510 and 511 and check product count.

INSERT INTO products (product_id, product_name, brand, category, unit,
                      price, stock_quantity, discount_percent)
VALUES
(510, 'Fortune Chakki Fresh Atta', 'Fortune',
 'Grocery - Atta & Flour', '1 kg', 95.40, 200, NULL),
(511, 'Fortune Chakki Fresh Atta', 'Fortune',
 'Grocery - Atta & Flour', '5 kg', 410.75, 150, 10.00);

SELECT COUNT(*) AS total_products FROM products;


-- 6. Challenge Task
-- Question: Delete product 9 only if unsold, insert product 512, update product 13 price and check final count.

SELECT * FROM sales WHERE product_id = 9;

SELECT * FROM products WHERE product_id = 9;

DELETE FROM products p
WHERE p.product_id = 9
AND NOT EXISTS (
    SELECT 1 FROM sales s WHERE s.product_id = p.product_id
);

INSERT INTO products (product_id, product_name, brand, category, unit,
                      price, stock_quantity, discount_percent)
VALUES (512, 'Aashirvaad Chakki Fresh Atta', 'Aashirvaad',
        'Grocery - Atta & Flour', '10 kg', 335.00, 90, NULL);

SELECT product_id, product_name, price
FROM products WHERE product_id = 13;

UPDATE products
SET price = 276.94
WHERE product_id = 13;

SELECT product_id, product_name, price
FROM products WHERE product_id = 13;

SELECT COUNT(*) AS total_products FROM products;
-- Expected final product count: 511.
