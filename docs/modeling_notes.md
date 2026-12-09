| Table |	Grain |	Primary Key |	Relationships |	Purpose |
| orders |	1 row/order	order_id |	customer_id |	Delivery analysis |
| order_items |	1 row/order item |	order_id + order_item_id |	order_id, product_id, seller_id |	Product analysis |
| order_reviews |	1 row/review record	Verify review_id uniqueness |	order_id	Satisfaction analysis |
| order_payments |	1 row/payment record |	order_id + payment_sequential |	order_id |	Payment analysis |
| customers	 | 1 row/customer record |	customer_id	 | |	Customer geography |
| products |	1 row/product |	product_id |		| Category analysis