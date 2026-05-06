USE dtb_ss6;
-- Sai ở chỗ:
-- SUM(total_price) là hàm tổng hợp (aggregate function)
-- Nhưng WHERE chạy trước GROUP BY, nên lúc đó chưa có SUM để dùng → gây lỗi cú pháp

-- Sửa 
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;

