CREATE INDEX idx_orders_customer_cover
ON orders (customer_id) INCLUDE (created_at);
VACUUM (ANALYZE) orders;
EXPLAIN (ANALYZE, BUFFERS)
SELECT customer_id, created_at FROM orders WHERE customer_id = 777;
