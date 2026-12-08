-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Find product names containing Masala.
SELECT product_id, product_name, brand, category
FROM products
WHERE product_name LIKE '%Masala%'
ORDER BY product_name;

-- 2. Practice 1
-- Question: Find Nescafe in product names or brands, ignoring case.
SELECT product_id, product_name, brand
FROM products
WHERE product_name ILIKE '%nescafe%'
   OR brand ILIKE '%nescafe%';

-- 3. Practice 2
-- Question: Find products containing Multigrain.
SELECT product_id, product_name, brand, category, price
FROM products
WHERE product_name LIKE '%Multigrain%';

-- 4. Practice 3
-- Question: Find Spices & Masala products whose names do not contain Masala.
SELECT product_id, product_name, brand
FROM products
WHERE category = 'Grocery - Spices & Masala'
  AND product_name NOT LIKE '%Masala%'
ORDER BY product_name;

-- 5. Practice 4
-- Question: Find brands with exactly four characters.
SELECT product_id, product_name, brand
FROM products
WHERE brand LIKE '____'
ORDER BY brand;

-- 6. Challenge Task
-- Question: Find red chili or chilli powder products, sorted by price.
SELECT brand, product_name, unit, price
FROM products
WHERE product_name ILIKE '%Red%Chili%Powder%'
   OR product_name ILIKE '%Red%Chilli%Powder%'
ORDER BY price ASC;
