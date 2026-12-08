-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- Query draft; not executed. Verify quantity, price, category and cutoff year.
-- Use your actual sales transaction price if present.

-- Core Task
-- Question: Report beverage quantity and revenue by store, area and city.
SELECT l.store_name, l.area, l.city,
       SUM(s.quantity) AS total_quantity,
       SUM(s.quantity * p.price) AS total_revenue
FROM sales AS s
JOIN products AS p ON s.product_id = p.product_id
JOIN store_locations AS l ON s.store_name = l.store_name
WHERE p.category = 'Beverages'
GROUP BY l.store_name, l.area, l.city
ORDER BY total_revenue DESC;

-- Practice Task 1
-- Question: Report all sales quantity and revenue by store, area and city.
SELECT l.store_name, l.area, l.city,
       SUM(s.quantity) AS total_quantity,
       SUM(s.quantity * p.price) AS total_revenue
FROM sales AS s
JOIN products AS p ON s.product_id = p.product_id
JOIN store_locations AS l ON s.store_name = l.store_name
GROUP BY l.store_name, l.area, l.city
ORDER BY total_revenue DESC;

-- Practice Task 2
-- Question: Count stores and calculate revenue by city, including stores without sales.
SELECT l.city,
       COUNT(DISTINCT l.store_name) AS total_stores,
       COALESCE(SUM(s.quantity * p.price), 0) AS total_revenue
FROM store_locations AS l
LEFT JOIN sales AS s ON s.store_name = l.store_name
LEFT JOIN products AS p ON s.product_id = p.product_id
GROUP BY l.city
ORDER BY total_revenue DESC;

-- Practice Task 3
-- Question: Count distinct products sold and revenue by store type.
SELECT l.store_type,
       COUNT(DISTINCT p.product_id) AS distinct_products,
       SUM(s.quantity * p.price) AS total_revenue
FROM sales AS s
JOIN products AS p ON s.product_id = p.product_id
JOIN store_locations AS l ON s.store_name = l.store_name
GROUP BY l.store_type
ORDER BY total_revenue DESC;

-- Practice Task 4
-- Question: Calculate revenue by store type and category.
SELECT l.store_type, p.category,
       SUM(s.quantity * p.price) AS total_revenue
FROM sales AS s
JOIN products AS p ON s.product_id = p.product_id
JOIN store_locations AS l ON s.store_name = l.store_name
GROUP BY l.store_type, p.category
ORDER BY l.store_type, total_revenue DESC;

-- Challenge Task A
-- Question: Report sales for stores opened before 2021.
SELECT l.store_name, l.opened_year, l.area, l.city,
       SUM(s.quantity) AS total_quantity,
       SUM(s.quantity * p.price) AS total_revenue
FROM sales AS s
JOIN products AS p ON s.product_id = p.product_id
JOIN store_locations AS l ON s.store_name = l.store_name
WHERE l.opened_year < 2021
GROUP BY l.store_name, l.opened_year, l.area, l.city
ORDER BY total_revenue DESC;

-- Challenge Task B
-- Question: Report sales for stores opened in 2021 or later.
SELECT l.store_name, l.opened_year, l.area, l.city,
       SUM(s.quantity) AS total_quantity,
       SUM(s.quantity * p.price) AS total_revenue
FROM sales AS s
JOIN products AS p ON s.product_id = p.product_id
JOIN store_locations AS l ON s.store_name = l.store_name
WHERE l.opened_year >= 2021
GROUP BY l.store_name, l.opened_year, l.area, l.city
ORDER BY total_revenue DESC;
