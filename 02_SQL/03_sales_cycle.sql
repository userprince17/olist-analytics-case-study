-- SQLite | Olist Analytics Case Study
-- Read-only queries. Run against Olist_Analytics_v2.db.
-- Provenance: Reconstructed Day 8; preserves raw durations and separately summarizes valid records

WITH durations AS (
    SELECT l.mql_id, l.origin, l.first_contact_date, d.won_date,
        JULIANDAY(DATE(d.won_date)) - JULIANDAY(DATE(l.first_contact_date)) AS sales_cycle_days
    FROM leads l
    INNER JOIN deals d ON l.mql_id = d.mql_id
)
SELECT * FROM durations ORDER BY sales_cycle_days DESC;

WITH durations AS (
    SELECT l.mql_id, l.origin, l.first_contact_date, d.won_date,
        JULIANDAY(DATE(d.won_date)) - JULIANDAY(DATE(l.first_contact_date)) AS sales_cycle_days
    FROM leads l
    INNER JOIN deals d ON l.mql_id = d.mql_id
), ranked AS (
    SELECT sales_cycle_days, ROW_NUMBER() OVER (ORDER BY sales_cycle_days) AS rn,
           COUNT(*) OVER () AS n
    FROM durations WHERE sales_cycle_days >= 0
)
SELECT (SELECT COUNT(*) FROM durations) AS matched_records,
    COUNT(*) AS valid_records,
    (SELECT COUNT(*) FROM durations) - COUNT(*) AS excluded_records,
    ROUND(AVG(sales_cycle_days), 2) AS mean_days,
    (SELECT AVG(sales_cycle_days) FROM ranked WHERE rn IN ((n+1)/2,(n+2)/2)) AS median_days,
    MIN(sales_cycle_days) AS min_days, MAX(sales_cycle_days) AS max_days
FROM ranked;
