-- Check grain sau khi join data của bảng order_analysis
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_orders
FROM orders_analysis;

-- Kiểm tra số lượng order trước và sau join
SELECT
	(SELECT COUNT(*) FROM orders) AS source_orders,
    (SELECT COUNT(*) FROM orders_analysis) AS analysis_orders;

-- Kiểm tra category by order
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT (order_id, product_category_name))
        AS unique_order_category
FROM category_by_order;

-- Đối chiếu tổng giá trị sản phẩm
SELECT
    SUM(price) AS raw_total_item_value
FROM order_items;

SELECT
    SUM(total_item_value) AS transformed_total_item_value
FROM order_item_summary;

-- Đối chiếu số lượng items
SELECT
    (SELECT COUNT(*) FROM order_items) AS raw_item_count,

    (
        SELECT SUM(total_items)
        FROM order_item_summary
    ) AS summarized_item_count;

-- Kiểm tra dữ liệu có ngày giao bất thường
SELECT *
FROM orders_analysis
WHERE delivery_days < 0
   OR estimated_delivery_days < 0;

-- Đối chiếu dữ liệu review
SELECT
    (
        SELECT COUNT(*)
        FROM reviews
    ) AS raw_review_records,

    (
        SELECT SUM(review_count)
        FROM order_review_summary
    ) AS summarized_review_records;