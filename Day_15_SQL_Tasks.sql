-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Build uppercase brand and product display labels for Spices & Masala.
SELECT product_id,
       CONCAT(UPPER(brand), ' - ', product_name) AS display_label,
       category
FROM products
WHERE category = 'Grocery - Spices & Masala'
ORDER BY display_label;

-- 2. Practice Task 1
-- Question: Show uppercase store names and lowercase manager names.
SELECT UPPER(store_name) AS store_name,
       LOWER(store_manager) AS store_manager
FROM store_locations;

-- 3. Practice Task 2
-- Question: Create three-letter uppercase codes for Snacks & Namkeen products.
SELECT product_id, product_name,
       UPPER(SUBSTRING(product_name, 1, 3)) AS product_code
FROM products
WHERE category = 'Snacks & Namkeen';

-- 4. Practice Task 3
-- Question: Combine trimmed area and city.
SELECT CONCAT(TRIM(area), ', ', TRIM(city)) AS area_city
FROM store_locations;

-- 5. Practice Task 4
-- Question: Build full product descriptions for Instant & Ready to Eat products.
SELECT CONCAT(brand, ' ', product_name, ' (', unit, ')') AS full_description
FROM products
WHERE category = 'Instant & Ready to Eat';

-- 6. Challenge Task
-- Question: Create a formatted store directory.
SELECT CONCAT(UPPER(store_name), ' - ', store_manager, ' - ',
              TRIM(area), ', ', TRIM(city)) AS store_directory
FROM store_locations;
