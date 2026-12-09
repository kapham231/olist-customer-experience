-- Tỷ lệ giao trễ theo tháng
SELECT
    DATE_TRUNC(
        'month',
        order_purchase_timestamp
    ) AS purchase_month,

    COUNT(*) FILTER (
        WHERE is_late_delivery = TRUE
    ) AS late_orders,

    COUNT(*) FILTER (
        WHERE is_late_delivery IS NOT NULL
    ) AS eligible_orders,

    ROUND(
        100.0 *
        COUNT(*) FILTER (
            WHERE is_late_delivery = TRUE
        )
        / NULLIF(
            COUNT(*) FILTER (
                WHERE is_late_delivery IS NOT NULL
            ),
            0
        ),
        2
    ) AS late_delivery_rate

FROM orders_analysis
GROUP BY 1
ORDER BY 1;

-- Xếp hạng bang theo tỷ lệ giao trễ
SELECT
    customer_state,

    COUNT(*) AS eligible_orders,

    COUNT(*) FILTER (
        WHERE is_late_delivery = TRUE
    ) AS late_orders,

    ROUND(
        100.0 *
        COUNT(*) FILTER (
            WHERE is_late_delivery = TRUE
        )
        / NULLIF(COUNT(*), 0),
        2
    ) AS late_delivery_rate

FROM orders_analysis
WHERE is_late_delivery IS NOT NULL
GROUP BY customer_state
HAVING COUNT(*) >= 100
ORDER BY late_delivery_rate DESC;