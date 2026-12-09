-- Tổng hợp order_item về cấp order (1 order/row)
CREATE TABLE order_item_summary AS
SELECT
	order_id,
	COUNT(*) as total_items,
	SUM(price) as total_item_value,
	SUM(freight_value) as total_freight_value
FROM order_items
GROUP BY order_id


-- Kiểm tra grain
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_orders
FROM order_item_summary;

-- Tổng hợp review về cấp order
CREATE TABLE order_review_summary AS
SELECT
	order_id,
	AVG(review_score) as avg_review_score,
	COUNT(*) as review_count,
	COUNT(*) FILTER (
		WHERE review_score <= 2
	) as low_review_count
FROM reviews
GROUP BY order_id

-- Kiểm tra grain
SELECT
	COUNT(*) as total_reivews,
	COUNT(DISTINCT order_id) as unique_orders
FROM order_review_summary


-- Tạo bảng order_analysis để đưa vào PBI
CREATE TABLE orders_analysis AS
SELECT
    o.order_id,
    o.order_status,

    c.customer_id,
    c.customer_unique_id,
    c.customer_state,
    c.customer_city,

    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    EXTRACT(
        EPOCH FROM (
            o.order_delivered_customer_date
            - o.order_purchase_timestamp
        )
    ) / 86400.0 AS delivery_days,

    EXTRACT(
        EPOCH FROM (
            o.order_estimated_delivery_date
            - o.order_purchase_timestamp
        )
    ) / 86400.0 AS estimated_delivery_days,

    EXTRACT(
        EPOCH FROM (
            o.order_delivered_customer_date
            - o.order_estimated_delivery_date
        )
    ) / 86400.0 AS delay_days,

    CASE
        WHEN o.order_delivered_customer_date IS NULL
            THEN NULL
        WHEN o.order_delivered_customer_date
             > o.order_estimated_delivery_date
            THEN TRUE
        ELSE FALSE
    END AS is_late_delivery,

    i.total_items,
    i.total_item_value,
    i.total_freight_value,

    r.avg_review_score,
    r.review_count,
    r.low_review_count

FROM orders o

LEFT JOIN customers c
    ON o.customer_id = c.customer_id

LEFT JOIN order_item_summary i
    ON o.order_id = i.order_id

LEFT JOIN order_review_summary r
    ON o.order_id = r.order_id;

-- Tạo bảng category-by-order để đưa vào PBI
CREATE TABLE category_by_order AS
SELECT
    oi.order_id,
    p.product_category_name,
    COUNT(*) AS category_item_count,
    SUM(oi.price) AS category_revenue,
    SUM(oi.freight_value) AS category_freight_value

FROM order_items oi

LEFT JOIN products p
    ON oi.product_id = p.product_id

GROUP BY
    oi.order_id,
    p.product_category_name;