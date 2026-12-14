EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM orders WHERE status = 'delivered';
CREATE INDEX idx_orders_status ON orders (status);
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM orders WHERE status = 'delivered';
SELECT count(*) FILTER (WHERE status = 'delivered') AS delivered,
       count(*) AS all_orders,
       round(100.0 * count(*) FILTER (WHERE status = 'delivered') / count(*), 2) AS percent
FROM orders;
