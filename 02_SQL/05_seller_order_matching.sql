-- SQLite | Olist Analytics Case Study
-- Read-only queries. Run against Olist_Analytics_v2.db.
-- Provenance: Recovered Day 11 count queries, plus calculated percentage

SELECT
    COUNT(*) AS total_deals,
    COUNT(seller_id) AS records_with_seller_id,
    COUNT(DISTINCT seller_id) AS unique_sellers
FROM deals;

SELECT
    COUNT(DISTINCT deals.seller_id)
        AS total_won_sellers,

    COUNT(DISTINCT order_items.seller_id)
        AS sellers_with_orders,

    COUNT(DISTINCT deals.seller_id)
    - COUNT(DISTINCT order_items.seller_id)
        AS sellers_without_observed_orders

FROM deals

LEFT JOIN order_items
ON deals.seller_id = order_items.seller_id;

SELECT ROUND(100.0 * COUNT(DISTINCT oi.seller_id) / NULLIF(COUNT(DISTINCT d.seller_id),0),2) AS observed_match_pct
FROM deals d LEFT JOIN order_items oi ON d.seller_id = oi.seller_id;
