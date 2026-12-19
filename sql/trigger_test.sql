-- SAFE TRIGGER TEST
-- Run this AFTER complete_project.sql.
-- Product 1 currently has stock 18.
-- Order 5 already contains product 6 and product 10, so order 1 + product 7 is a safe new pair.
-- Use a transaction so ROLLBACK restores the original stock.

BEGIN;

SELECT product_name, stock_quantity
FROM products
WHERE product_id = 7;

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(11, 1, 7, 1, 1499.00);

SELECT product_name, stock_quantity
FROM products
WHERE product_id = 7;

ROLLBACK;

-- After ROLLBACK, stock should return to its original value.
SELECT product_name, stock_quantity
FROM products
WHERE product_id = 7;
