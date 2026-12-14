EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, delivery_city, created_at FROM orders
WHERE lower(delivery_city) = 'владивосток';
CREATE INDEX idx_orders_city_lower ON orders (lower(delivery_city));
EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, delivery_city, created_at FROM orders
WHERE lower(delivery_city) = 'владивосток';
