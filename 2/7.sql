EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, created_at, total_amount FROM orders
WHERE status = 'cancelled' ORDER BY created_at DESC, order_id DESC LIMIT 50;
CREATE INDEX idx_orders_cancelled_recent
ON orders (created_at DESC, order_id DESC) WHERE status = 'cancelled';
EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, created_at, total_amount FROM orders
WHERE status = 'cancelled' ORDER BY created_at DESC, order_id DESC LIMIT 50;
