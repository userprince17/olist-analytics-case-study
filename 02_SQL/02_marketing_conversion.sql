-- SQLite | Olist Analytics Case Study
-- Read-only queries. Run against Olist_Analytics_v2.db.
-- Provenance: Reconstructed Day 7 and tested

SELECT l.origin AS marketing_source,
    COUNT(*) AS total_leads,
    COUNT(d.mql_id) AS won_leads,
    ROUND(100.0 * COUNT(d.mql_id) / NULLIF(COUNT(*), 0), 2) AS observed_conversion_pct
FROM leads l
LEFT JOIN deals d ON l.mql_id = d.mql_id
GROUP BY l.origin
ORDER BY observed_conversion_pct DESC;
