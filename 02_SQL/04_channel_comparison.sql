-- SQLite | Olist Analytics Case Study
-- Read-only queries. Run against Olist_Analytics_v2.db.
-- Provenance: Reconstructed Day 9; SQL summary replicates Excel segmentation

WITH durations AS (
    SELECT l.mql_id, l.origin, l.first_contact_date, d.won_date,
        JULIANDAY(DATE(d.won_date)) - JULIANDAY(DATE(l.first_contact_date)) AS sales_cycle_days
    FROM leads l
    INNER JOIN deals d ON l.mql_id = d.mql_id
), ranked AS (
    SELECT origin, sales_cycle_days,
        ROW_NUMBER() OVER (PARTITION BY origin ORDER BY sales_cycle_days) AS rn,
        COUNT(*) OVER (PARTITION BY origin) AS n
    FROM durations
    WHERE origin IN ('organic_search','paid_search') AND sales_cycle_days >= 0
)
SELECT origin, COUNT(*) AS valid_records,
    (SELECT COUNT(*) FROM durations d WHERE d.origin = ranked.origin) - COUNT(*) AS excluded_records,
    ROUND(AVG(sales_cycle_days), 2) AS mean_days,
    AVG(CASE WHEN rn IN ((n+1)/2,(n+2)/2) THEN sales_cycle_days END) AS median_days,
    MIN(sales_cycle_days) AS min_days, MAX(sales_cycle_days) AS max_days
FROM ranked GROUP BY origin ORDER BY origin;
