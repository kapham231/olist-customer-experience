-- So sánh Late và On-time
SELECT
    CASE
        WHEN is_late_delivery = TRUE
            THEN 'Late'
        WHEN is_late_delivery = FALSE
            THEN 'On-time'
        ELSE 'Unknown'
    END AS delivery_status,

    COUNT(*) AS total_orders,

    COUNT(*) FILTER (
        WHERE avg_review_score IS NOT NULL
    ) AS orders_with_reviews,

    ROUND(
        AVG(avg_review_score)::numeric,
        2
    ) AS average_review_score,

    COUNT(*) FILTER (
        WHERE avg_review_score <= 2
    ) AS low_review_orders,

    ROUND(
        100.0 *
        COUNT(*) FILTER (
            WHERE avg_review_score <= 2
        )
        / NULLIF(
            COUNT(*) FILTER (
                WHERE avg_review_score IS NOT NULL
            ),
            0
        ),
        2
    ) AS low_review_rate

FROM orders_analysis
GROUP BY 1
ORDER BY 1;

-- Review theo mức độ giao trễ
WITH classified_orders AS (
    SELECT
        *,
        CASE
            WHEN delay_days <= 0 THEN 'On-time / Early'
            WHEN delay_days <= 3 THEN '1-3 Days Late'
            WHEN delay_days <= 7 THEN '4-7 Days Late'
            ELSE 'More than 7 Days Late'
        END AS delay_group
    FROM orders_analysis
    WHERE delay_days IS NOT NULL
)
SELECT
    delay_group,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE avg_review_score IS NOT NULL
    ) AS orders_with_reviews,
    ROUND(
        AVG(avg_review_score)::numeric,
        2
    ) AS average_review_score
FROM classified_orders
GROUP BY delay_group
ORDER BY
    CASE delay_group
        WHEN 'On-time / Early' THEN 1
        WHEN '1-3 Days Late' THEN 2
        WHEN '4-7 Days Late' THEN 3
        ELSE 4
    END;