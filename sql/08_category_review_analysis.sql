-- Create Table
CREATE TABLE category_review_analysis AS
SELECT
    c.order_id,
    o.order_purchase_timestamp,

    c.product_category_name,
    c.category_item_count,
    c.category_revenue,
    c.category_freight_value,

    o.avg_review_score,
    o.review_count,
    o.low_review_count

FROM category_by_order c
LEFT JOIN orders_analysis o
    ON c.order_id = o.order_id;