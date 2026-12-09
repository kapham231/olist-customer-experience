Created **4 tables** from raw data:
- **order_item_summary**: transform data grain from 1 order_item/row to 1 order/row
- **order_review_summary**: transform data grain from 1 review/row to 1 order_review/row and get avg review score instead of raw review score
- **order_analysis**: main analytical table used to analyze data in PowerBI, all data of order with grain 1 order/row
- **category_by_order**: 1 order with category / row, to summarize data about category such as total revenue, total freight price per order.