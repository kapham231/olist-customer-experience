-- Check null
SELECT
    COUNT(*) AS total_orders,
    COUNT(order_delivered_customer_date) AS delivered_date_count,
    COUNT(*) - COUNT(order_delivered_customer_date)
        AS missing_delivered_date_count
FROM orders;

SELECT 
	COUNT(*) AS total_order_items,
	COUNT(product_id) as total_product,
	COUNT(*) - COUNT(product_id) as missing_product,
	COUNT(*) - COUNT(price) as missing_price
FROM order_items

SELECT
	COUNT(*) as total_reviews,
	COUNT (*) - COUNT(review_score) as mising_review_score
FROM reviews

SELECT
	COUNT(*) as total_customer,
	COUNT(*) - COUNT(customer_state) as missing_city,
	COUNT(*) - COUNT(customer_state) as missing_state
FROM customers

SELECT
	COUNT(*) as total_product
FROM products

-- Check duplicate (Chỉ check những bảng có cột id ko phải là PK)
SELECT
    order_id,
	order_item_id,
    COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

SELECT
	review_id,
	COUNT(*) as duplicate_count
FROM reviews
GROUP BY review_id
HAVING COUNT(*) > 1

-- Check khóa tham chiếu
SELECT COUNT(*) AS orphan_order_items
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

SELECT COUNT(*) AS orphan_product
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;

SELECT COUNT(*) AS orphan_order
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT COUNT(*) AS orphan_review
FROM orders o
LEFT JOIN reviews r
    ON o.order_id = r.order_id
WHERE r.order_id IS NULL;

-- Check valid
SELECT *
FROM orders o
join reviews r on o.order_id = r.order_id
WHERE review_score NOT BETWEEN 1 AND 5;

SELECT *
FROM orders
WHERE order_delivered_customer_date
    < order_purchase_timestamp;

SELECT *
FROM orders
WHERE order_purchase_timestamp is null

SELECT *
from orders
WHERE order_estimated_delivery_date
    < order_delivered_customer_date;

SELECT *
FROM order_items
WHERE price < 0 or freight_value < 0

-- Check 1 số phân phối
SELECT
    order_status,
    COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

SELECT
    review_score,
    COUNT(*) AS review_count
FROM orders o join reviews r on o.order_id = r.order_id
GROUP BY review_score
ORDER BY review_score;