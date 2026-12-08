-- Questions reconstructed from the supplied SQL solutions; not verbatim task sheets. Original queries retained; not execution-tested.
-- 1. Core Task
-- Question: Create returns_log with the specified primary key, foreign keys and constraints.
CREATE TABLE returns_log (
    return_id SERIAL PRIMARY KEY,
    sale_id INT NOT NULL REFERENCES sales(sale_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    return_date DATE NOT NULL,
    quantity_returned INT NOT NULL CHECK (quantity_returned > 0),
    return_reason VARCHAR(50) NOT NULL CHECK (return_reason IN ('Damaged', 'Wrong Item', 'Quality Issue', 'Customer Changed Mind', 'Other')),
    refund_amount NUMERIC(10,2) NOT NULL CHECK (refund_amount >= 0),
    processed_by VARCHAR(80) NOT NULL
);

-- 2. ALTER TABLE
-- Question: Add a required status column defaulting to Pending.
ALTER TABLE returns_log ADD COLUMN status VARCHAR(20) NOT NULL DEFAULT 'Pending';

-- 3. NOT NULL: intentional error; run separately.
-- Question: Test the NOT NULL constraint by omitting processed_by.
INSERT INTO returns_log (sale_id, product_id, return_date, quantity_returned, return_reason, refund_amount)
VALUES (1, 1, CURRENT_DATE, 2, 'Damaged', 500);

-- 4. CHECK: intentional error; run separately.
-- Question: Test the CHECK constraint using a negative returned quantity.
INSERT INTO returns_log (sale_id, product_id, return_date, quantity_returned, return_reason, refund_amount, processed_by)
VALUES (1, 1, CURRENT_DATE, -1, 'Damaged', 500, 'Amar');

-- 5. FOREIGN KEY: intentional error; run separately.
-- Question: Test the foreign key constraint using sale ID 99999.
INSERT INTO returns_log (sale_id, product_id, return_date, quantity_returned, return_reason, refund_amount, processed_by)
VALUES (99999, 1, CURRENT_DATE, 1, 'Wrong Item', 500, 'Amar');

-- 6. NULL Handling
-- Question: Display zero for NULL product discounts.
SELECT product_id, discount_percent, COALESCE(discount_percent, 0) AS final_discount
FROM products;

-- 7. Challenge Task
-- Question: Summarize returns count and refund amount by reason, highest refund first.
SELECT return_reason, COUNT(*) AS total_returns, SUM(refund_amount) AS total_refund_amount
FROM returns_log
GROUP BY return_reason
ORDER BY total_refund_amount DESC;
