USE sql_session7;
-- Cơ chế 'Short-circuit' của NOT EXISTS nghĩa là khi sql lọc qua bản ghi đầu tiên đáp ứng đúng đk nó sẽ dùng luôn chứ k chạy các data còn lại
-- khác với nó, NOT IN phải quét bảng Payments, lấy ra toàn bộ ID của những người đã mua khóa học trong năm 2024 và lưu vào một danh sách tạm trong bộ nhớ điều này gây tốn RAM và bộ nhớ, làm chậm chương trình.

-- sửa code
SELECT stu_id
FROM Students s
WHERE NOT EXISTS (
    SELECT stu_id
    FROM Payments p
    WHERE p.stu_id = s.stu_id 
      AND p.payment_date >= '2024-01-01 00:00:00' 
      AND p.payment_date < '2025-01-01 00:00:00'
);