-- SQLite | Olist Analytics Case Study
-- Read-only queries. Run against Olist_Analytics_v2.db.
-- Provenance: Reconstructed final summary and repaired median, tested

WITH clean_orders AS (
    SELECT
        order_id,
        COALESCE(
            DATETIME(order_purchase_timestamp),
            DATETIME(
                '20' ||
                SUBSTR(order_purchase_timestamp, 7, 2) || '-' ||
                SUBSTR(order_purchase_timestamp, 4, 2) || '-' ||
                SUBSTR(order_purchase_timestamp, 1, 2) || ' ' ||
                CASE
                    WHEN LENGTH(TRIM(SUBSTR(
                        order_purchase_timestamp, 10))) = 4
                    THEN '0'
                    ELSE ''
                END ||
                TRIM(SUBSTR(order_purchase_timestamp, 10))
            )
        ) AS order_at
    FROM orders
),

won_sellers AS (
    SELECT
        seller_id,
        MIN(DATETIME(won_date)) AS won_at
    FROM deals
    WHERE seller_id IS NOT NULL
      AND TRIM(seller_id) <> ''
    GROUP BY seller_id
),

seller_activity AS (
    SELECT
        w.seller_id,
        w.won_at,
        MAX(c.order_at) AS any_order_at,
        MIN(
            CASE
                WHEN c.order_at >= w.won_at
                THEN c.order_at
            END
        ) AS first_order_at
    FROM won_sellers w
    LEFT JOIN order_items oi
        ON w.seller_id = oi.seller_id
    LEFT JOIN clean_orders c
        ON oi.order_id = c.order_id
    GROUP BY w.seller_id, w.won_at
),

durations AS (
    SELECT *,
        JULIANDAY(DATE(first_order_at))
        - JULIANDAY(DATE(won_at))
        AS days_to_first_order
    FROM seller_activity
), ranked AS (
    SELECT days_to_first_order,
        ROW_NUMBER() OVER (ORDER BY days_to_first_order) AS rn,
        COUNT(*) OVER () AS n
    FROM durations WHERE days_to_first_order IS NOT NULL
)
SELECT COUNT(*) AS total_won_sellers,
    COUNT(any_order_at) AS sellers_with_parseable_order_timestamp,
    COUNT(first_order_at) AS post_deal_sellers,
    COUNT(*) - COUNT(first_order_at) AS without_qualifying_orders,
    ROUND(100.0 * COUNT(first_order_at) / NULLIF(COUNT(*),0),2) AS post_deal_order_pct,
    ROUND(AVG(days_to_first_order),2) AS mean_days,
    (SELECT AVG(days_to_first_order) FROM ranked WHERE rn IN ((n+1)/2,(n+2)/2)) AS median_days,
    MIN(days_to_first_order) AS minimum_days,
    MAX(days_to_first_order) AS maximum_days,
    COUNT(*) - COUNT(won_at) AS invalid_won_dates
FROM durations;
