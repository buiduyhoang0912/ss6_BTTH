/* 1. SQL sẽ tạo ra 1 khóa nhóm duy nhất dựa trên cặp giá trị 
(User_Name, Star_Rating) nếu khách hàng A ở khách sạn 4s, hệ 
thống tính tổng cho nhóm đó, nếu khách hàng A cũng ở khách sạn 5s
hệ thống sẽ tạo 1 nhóm riêng biệt để tính toán
2. Giải pháp: Sd mệnh đề WHERE

3. Thực thi */

SELECT u.user_name AS [Tên Khách Hàng], h.star_rating AS [Hạng Khách Sạn], SUM(b.total_price) AS [Tổng tiền chi tiêu]
FROM Users u
JOIN Bookings b ON u.user_id = b.user_id
JOIN Hotels h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED' AND b.total_price > 0  
GROUP BY u.user_name, h.star_rating
HAVING SUM(b.total_price) > 50000000 
ORDER BY h.star_rating DESC, [Tổng tiền chi tiêu] DESC;   