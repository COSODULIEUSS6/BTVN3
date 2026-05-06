
/* 
   Ý TƯỞNG LOGIC:
   Để hàm SUM() hoặc COUNT() chỉ đếm những đơn có trạng thái 'CANCELLED' trong cùng 
   một nhóm user_id mà không bị lẫn với các trạng thái khác, ta sử dụng kỹ thuật:
   "KẾT HỢP HÀM TỔNG HỢP VỚI BIỂU THỨC RẼ NHÁNH (CASE WHEN)".

   Cụ thể:
   - Với mỗi dòng dữ liệu, ta dùng CASE WHEN để kiểm tra: 
     Nếu status = 'CANCELLED' thì trả về giá trị 1, ngược lại trả về 0 (hoặc NULL).
   - Sau đó, hàm SUM() sẽ cộng tất cả các giá trị 1 đó lại. 
   - Kết quả cuối cùng chính là tổng số đơn bị hủy của riêng user_id đó mà không 
     cần phải dùng đến nhiều câu truy vấn con (Subquery) phức tạp.
*/

/* 
   Yêu cầu nghiệp vụ:
   1. Tổng số lần đặt (bất kể trạng thái) >= 10.
   2. Số đơn bị hủy (status = 'CANCELLED') > 5.
*/

SELECT 
    user_id,
    COUNT(*) AS total_bookings, -- Đếm tổng tất cả các đơn
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM 
    Bookings
GROUP BY 
    user_id
HAVING 
    COUNT(*) >= 10 
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;

-- =============================================================================
-- GHI CHÚ BỔ SUNG
-- =============================================================================

/*
   - Tại sao dùng HAVING mà không dùng WHERE? 
     Vì các điều kiện (>= 10 lần đặt, > 5 lần hủy) là các điều kiện dựa trên kết quả 
     đã được tính toán sau khi gom nhóm theo từng khách hàng.
   - Kỹ thuật này giúp tối ưu hiệu năng vì Database Engine chỉ cần quét bảng 
     một lần duy nhất (Single Pass) để tính toán cả hai tiêu chí.
*/
