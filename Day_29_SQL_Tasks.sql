-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Approve return 6 inside a transaction and commit.
BEGIN;

UPDATE returns_log
SET status = 'Approved'
WHERE return_id = 6;

SELECT return_id, return_reason, refund_amount, status
FROM returns_log
WHERE return_id = 6;

COMMIT;

-- 2. Practice 1
-- Question: Reject return 1 inside a transaction, roll back and verify.
BEGIN;

UPDATE returns_log
SET status = 'Rejected'
WHERE return_id = 1;

SELECT return_id, status
FROM returns_log
WHERE return_id = 1;

ROLLBACK;

SELECT return_id, status
FROM returns_log
WHERE return_id = 1;

-- 3. Practice 2
-- Question: Approve return 8, set a savepoint, attempt an invalid refund for return 7 and roll back to the savepoint.
-- Run statements individually in the same pgAdmin Query Tool tab.
BEGIN;

UPDATE returns_log
SET status = 'Approved'
WHERE return_id = 8;

SAVEPOINT after_8;

-- This statement is expected to fail due to the CHECK constraint.
UPDATE returns_log
SET refund_amount = -50
WHERE return_id = 7;

-- Execute this separately after the expected error.
ROLLBACK TO SAVEPOINT after_8;

SELECT return_id, refund_amount, status
FROM returns_log
WHERE return_id IN (7, 8)
ORDER BY return_id;

COMMIT;

-- 4. Practice 3
-- Question: Create a store performance view with sales count, total revenue and average sale.
CREATE VIEW store_performance_view AS
SELECT store_name,
       COUNT(*) AS num_sales,
       SUM(sale_amount) AS total_revenue,
       ROUND(AVG(sale_amount), 2) AS avg_sale
FROM sales
GROUP BY store_name;

SELECT * FROM store_performance_view
ORDER BY total_revenue DESC;

-- 5. Practice 4
-- Question: Replace the view to include distinct product count.
CREATE OR REPLACE VIEW store_performance_view AS
SELECT store_name,
       COUNT(*) AS num_sales,
       SUM(sale_amount) AS total_revenue,
       ROUND(AVG(sale_amount), 2) AS avg_sale,
       COUNT(DISTINCT product_id) AS distinct_products
FROM sales
GROUP BY store_name;

SELECT * FROM store_performance_view
ORDER BY total_revenue DESC;
