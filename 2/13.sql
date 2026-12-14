EXPLAIN (ANALYZE, BUFFERS)
SELECT o.order_id, o.customer_id, o.total_amount
FROM customers c JOIN orders o ON o.customer_id = c.customer_id
WHERE c.customer_id IN (101,202,303,404,505);
CREATE INDEX idx_orders_customer_join ON orders (customer_id);
EXPLAIN (ANALYZE, BUFFERS)
SELECT o.order_id, o.customer_id, o.total_amount
FROM customers c JOIN orders o ON o.customer_id = c.customer_id
WHERE c.customer_id IN (101,202,303,404,505);
