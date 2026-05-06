/* 
1. KIẾN TRÚC DỮ LIỆU: "DERIVED TABLE" (BẢNG DẪN XUẤT) LÀ GÌ?
   - Định nghĩa: Derived Table là một truy vấn con (Subquery) nằm ở mệnh đề FROM. 
     Thay vì truy vấn trực tiếp từ một bảng vật lý trên ổ cứng, SQL sẽ tạo ra 
     một "bảng tạm thời" trong bộ nhớ từ kết quả của Subquery này để truy vấn tiếp.
     
   - Tại sao bắt buộc phải có Alias (Bí danh)?
     + Tính định danh: SQL cần một cái tên cụ thể để tham chiếu đến các cột 
       trong bảng tạm đó (ví dụ: AliasName.column_name).
     + Tránh xung đột: Trong một câu lệnh phức tạp có nhiều bảng lồng nhau, 
       việc đặt tên giúp trình biên dịch phân biệt được dữ liệu đang lấy từ 
       "túi" nào. Nếu không có tên, bảng đó sẽ "biến mất" trong mắt MySQL.

2. THỰC THI (IMPLEMENTATION):
   - Lỗi Syntax "Every derived table must have its own alias" biến mất chỉ bằng 
     cách thêm một từ khóa định danh sau dấu đóng ngoặc của Subquery.
*/

-- Câu lệnh SQL đã sửa chuẩn ngữ pháp:
SELECT 
    SUM(vip_customers.total_spent) AS total_revenue_from_vips
FROM (
    SELECT 
        student_id, 
        SUM(amount) AS total_spent
    FROM 
        Payments
    GROUP BY 
        student_id
    HAVING 
        SUM(amount) > 10000000
) AS vip_customers; 
