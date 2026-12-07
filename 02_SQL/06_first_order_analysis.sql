-- SQLite | Olist Analytics Case Study
-- Read-only queries. Run against Olist_Analytics_v2.db.
-- Provenance: Recovered Day 12 final query, unchanged except comments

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
)
SELECT

    seller_id,

    won_at,

    first_order_at,

    days_to_first_order,



    CASE

        WHEN first_order_at IS NOT NULL

        THEN 'Observed post-deal order'

        ELSE 'No qualifying observed order'

    END AS seller_status



FROM durations

ORDER BY seller_id;
