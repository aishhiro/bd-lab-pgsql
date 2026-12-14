SELECT indexname, indexdef FROM pg_indexes WHERE tablename = 'orders';
SELECT conname, contype FROM pg_constraint
WHERE conrelid = 'orders'::regclass;
EXPLAIN (ANALYZE, BUFFERS)
SELECT order_id, order_number, status, total_amount
FROM orders WHERE order_number = 'WEB-00500000';
