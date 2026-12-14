EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM orders WHERE customer_id = 777;
CREATE INDEX idx_orders_customer_btree ON orders USING btree (customer_id);
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM orders WHERE customer_id = 777;
DROP INDEX idx_orders_customer_btree;
CREATE INDEX idx_orders_customer_hash ON orders USING hash (customer_id);
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM orders WHERE customer_id = 777;
DROP INDEX idx_orders_customer_hash;
