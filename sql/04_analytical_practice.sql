-- Phân tích tỷ lệ giao trễ theo tháng
SELECT
    DATE_TRUNC(
        'month',
        order_purchase_timestamp
    )::DATE AS purchase_month,

    COUNT(*) AS total_delivered_orders,

    COUNT(*) FILTER (
        WHERE is_late_delivery = TRUE
    ) AS late_orders,

    ROUND(
        COUNT(*) FILTER (
            WHERE is_late_delivery = TRUE
        ) * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS late_delivery_rate

FROM orders_analysis

WHERE order_delivered_customer_date IS NOT NULL
  AND is_late_delivery IS NOT NULL

GROUP BY
    DATE_TRUNC('month', order_purchase_timestamp)::DATE

ORDER BY purchase_month;

-- So sánh review giữa đơn giao đúng hạn và giao trễ
SELECT
    CASE
        WHEN is_late_delivery = TRUE
            THEN 'Late'
        WHEN is_late_delivery = FALSE
            THEN 'On-time'
    END AS delivery_group,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(avg_review_score),
        2
    ) AS avg_review_score,

    COUNT(*) FILTER (
        WHERE avg_review_score <= 2
    ) AS low_review_orders

FROM orders_analysis

WHERE is_late_delivery IS NOT NULL
  AND avg_review_score IS NOT NULL

GROUP BY
    is_late_delivery

ORDER BY
    is_late_delivery;

-- Xếp hạng các bang theo tỷ lệ giao trễ
WITH state_delivery AS (
    SELECT
        customer_state,

        COUNT(*) AS total_delivered_orders,

        COUNT(*) FILTER (
            WHERE is_late_delivery = TRUE
        ) AS late_orders,

        ROUND(
            COUNT(*) FILTER (
                WHERE is_late_delivery = TRUE
            ) * 100.0
            / NULLIF(COUNT(*), 0),
            2
        ) AS late_delivery_rate

    FROM orders_analysis

    WHERE order_delivered_customer_date IS NOT NULL
      AND is_late_delivery IS NOT NULL
      AND customer_state IS NOT NULL

    GROUP BY customer_state

    HAVING COUNT(*) >= 100
)

SELECT
    customer_state,
    total_delivered_orders,
    late_orders,
    late_delivery_rate,

    RANK() OVER (
        ORDER BY late_delivery_rate DESC
    ) AS late_rate_rank

FROM state_delivery

ORDER BY late_rate_rank;

-- Phân tích xu hướng thay đổi theo tháng
WITH monthly_delivery AS (
    SELECT
        DATE_TRUNC(
            'month',
            order_purchase_timestamp
        )::DATE AS purchase_month,

        COUNT(*) AS total_orders,

        COUNT(*) FILTER (
            WHERE is_late_delivery = TRUE
        ) AS late_orders,

        COUNT(*) FILTER (
            WHERE is_late_delivery = TRUE
        ) * 100.0
        / NULLIF(COUNT(*), 0) AS late_delivery_rate

    FROM orders_analysis

    WHERE order_delivered_customer_date IS NOT NULL
      AND is_late_delivery IS NOT NULL

    GROUP BY
        DATE_TRUNC(
            'month',
            order_purchase_timestamp
        )::DATE
),

monthly_comparison AS (
    SELECT
        purchase_month,
        total_orders,
        late_delivery_rate,

        LAG(late_delivery_rate) OVER (
            ORDER BY purchase_month
        ) AS previous_month_rate

    FROM monthly_delivery
)

SELECT
    purchase_month,
    total_orders,

    ROUND(late_delivery_rate, 2)
        AS current_month_rate,

    ROUND(previous_month_rate, 2)
        AS previous_month_rate,

    ROUND(
        late_delivery_rate - previous_month_rate,
        2
    ) AS rate_change_pp

FROM monthly_comparison

ORDER BY purchase_month;