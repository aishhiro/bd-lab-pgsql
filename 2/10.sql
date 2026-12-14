EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, metadata, total_amount FROM orders
WHERE metadata @> '{"campaign":"VIP"}'::jsonb;
CREATE INDEX idx_orders_metadata_gin ON orders USING gin (metadata);
EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, metadata, total_amount FROM orders
WHERE metadata @> '{"campaign":"VIP"}'::jsonb;
