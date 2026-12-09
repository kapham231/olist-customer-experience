-- Điểm review trung bình và tỷ lệ review thấp theo tháng
SELECT
    DATE_TRUNC(
        'month',
        order_purchase_timestamp
    ) AS purchase_month,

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

-- Review theo bang
SELECT
    customer_state,

    COUNT(*) FILTER (
        WHERE avg_review_score IS NOT NULL
    ) AS orders_with_reviews,

    ROUND(
        AVG(avg_review_score)::numeric,
        2
    ) AS average_review_score,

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
GROUP BY customer_state
HAVING COUNT(*) FILTER (
    WHERE avg_review_score IS NOT NULL
) >= 100
ORDER BY low_review_rate DESC;