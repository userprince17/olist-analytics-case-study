-- SQLite | Olist Analytics Case Study
-- Read-only queries. Run against Olist_Analytics_v2.db.
-- Provenance: Reconstructed and tested

SELECT 'leads' AS table_name, COUNT(*) AS row_count FROM leads
UNION ALL SELECT 'deals', COUNT(*) FROM deals
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'orders', COUNT(*) FROM orders;

SELECT 'leads.mql_id' AS key_name, COUNT(*) AS rows, COUNT(DISTINCT mql_id) AS distinct_keys, SUM(CASE WHEN mql_id IS NULL OR TRIM(mql_id) = '' THEN 1 ELSE 0 END) AS missing_keys FROM leads
UNION ALL SELECT 'deals.mql_id', COUNT(*), COUNT(DISTINCT mql_id), SUM(CASE WHEN mql_id IS NULL OR TRIM(mql_id) = '' THEN 1 ELSE 0 END) FROM deals
UNION ALL SELECT 'deals.seller_id', COUNT(*), COUNT(DISTINCT seller_id), SUM(CASE WHEN seller_id IS NULL OR TRIM(seller_id) = '' THEN 1 ELSE 0 END) FROM deals
UNION ALL SELECT 'orders.order_id', COUNT(*), COUNT(DISTINCT order_id), SUM(CASE WHEN order_id IS NULL OR TRIM(order_id) = '' THEN 1 ELSE 0 END) FROM orders;
