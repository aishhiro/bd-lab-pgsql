EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, comment FROM orders WHERE comment ILIKE '%возврат%';
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE INDEX idx_orders_comment_trgm ON orders USING gin (comment gin_trgm_ops);
EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, comment FROM orders WHERE comment ILIKE '%возврат%';
