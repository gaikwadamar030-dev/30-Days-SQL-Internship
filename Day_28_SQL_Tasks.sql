-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Create returns_log with the specified primary key, foreign keys and constraints.
CREATE TABLE returns_log (
    return_id SERIAL PRIMARY KEY,
    sale_id INTEGER NOT NULL REFERENCES sales(sale_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    return_date DATE NOT NULL,
    quantity_returned INTEGER NOT NULL CHECK (quantity_returned > 0),
    return_reason VARCHAR(50) NOT NULL CHECK (return_reason IN (
        'Damaged', 'Wrong Item', 'Quality Issue',
        'Customer Changed Mind', 'Other'
    )),
    refund_amount NUMERIC(10, 2) NOT NULL CHECK (refund_amount >= 0),
    processed_by VARCHAR(80) NOT NULL
);

-- 2. Practice 1 - ALTER TABLE
-- Question: Add a required status column defaulting to Pending.
ALTER TABLE returns_log
ADD COLUMN status VARCHAR(20) NOT NULL DEFAULT 'Pending';

-- Run Practice 2, 3 and 4 separately. These inserts intentionally fail.

-- 3. Practice 2 - NOT NULL
-- Question: Test the NOT NULL constraint by omitting processed_by.
INSERT INTO returns_log
    (sale_id, product_id, return_date, quantity_returned,
     return_reason, refund_amount)
SELECT sale_id, product_id, CURRENT_DATE, 1, 'Damaged', 50.00
FROM sales
ORDER BY sale_id
LIMIT 1;

-- Expected error: null value in column "processed_by" violates not-null constraint.
-- Reason: processed_by is required but no value was supplied.

-- 4. Practice 3 - CHECK
-- Question: Test the CHECK constraint using a negative returned quantity.
INSERT INTO returns_log
    (sale_id, product_id, return_date, quantity_returned,
     return_reason, refund_amount, processed_by)
SELECT sale_id, product_id, CURRENT_DATE, -1, 'Damaged', 50.00, 'Staff'
FROM sales
ORDER BY sale_id
LIMIT 1;

-- Expected error: violates check constraint "returns_log_quantity_returned_check".
-- Reason: quantity_returned must be greater than zero.

-- 5. Practice 4 - FOREIGN KEY
-- Question: Test the foreign key constraint using sale ID 99999.
INSERT INTO returns_log
    (sale_id, product_id, return_date, quantity_returned,
     return_reason, refund_amount, processed_by)
SELECT 99999, product_id, CURRENT_DATE, 1, 'Damaged', 50.00, 'Staff'
FROM sales
ORDER BY sale_id
LIMIT 1;

-- Expected error: violates foreign key constraint "returns_log_sale_id_fkey".
-- Reason: sale_id 99999 does not exist in the sales table.

-- 6. Practice 5 - NULL handling
-- Question: Display zero for NULL product discounts.
SELECT product_id, discount_percent,
       COALESCE(discount_percent, 0) AS display_discount
FROM products;

-- 7. Challenge Task
-- Question: Summarize returns count and refund amount by reason, highest refund first.
SELECT return_reason,
       COUNT(*) AS total_returns,
       SUM(refund_amount) AS total_refund_amount
FROM returns_log
GROUP BY return_reason
ORDER BY total_refund_amount DESC;

-- The summary is empty until valid return records are inserted.
