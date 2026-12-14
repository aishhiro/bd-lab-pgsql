EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, total_amount FROM orders
ORDER BY total_amount DESC, order_id DESC LIMIT 20;
CREATE INDEX idx_orders_top ON orders (total_amount DESC, order_id DESC);
EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, total_amount FROM orders
ORDER BY total_amount DESC, order_id DESC LIMIT 20;
