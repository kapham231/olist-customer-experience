| Issue | Table | Impact | Decision |
| Duplicate review_id + order_id không tồn tại trong bảng order | reviews | Có thể ảnh hưởng đến việc phân tích review | Remove đi để không ảnh hưởng phân tích |
| Một số đơn hàng có ngày ước tính giao > ngày khách nhận | orders | giữ lại để phân tích vì đây có thể là giao trễ chứ không hẳn là invalid |