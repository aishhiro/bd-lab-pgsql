EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, customer_id, created_at, total_amount FROM orders
WHERE customer_id = 777 ORDER BY created_at DESC, order_id DESC LIMIT 20;
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_orders_created ON orders (created_at);
EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, customer_id, created_at, total_amount FROM orders
WHERE customer_id = 777 ORDER BY created_at DESC, order_id DESC LIMIT 20;
CREATE INDEX idx_orders_customer_history
ON orders (customer_id, created_at DESC, order_id DESC);
EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, customer_id, created_at, total_amount FROM orders
WHERE customer_id = 777 ORDER BY created_at DESC, order_id DESC LIMIT 20;
