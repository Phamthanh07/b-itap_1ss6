
/* 
   NGUYÊN NHÂN SQL ENGINE TỪ CHỐI ĐOẠN CODE:
   
   1. Thứ tự thực thi (Execution Order):
      SQL Engine không thực thi các mệnh đề theo thứ tự viết từ trên xuống dưới. 
      Thứ tự thực tế là: FROM -> WHERE -> GROUP BY -> HAVING -> SELECT.
   
   2. Lỗi tại mệnh đề WHERE:
      Mệnh đề WHERE được thực thi TRƯỚC khi dữ liệu được gom nhóm (GROUP BY). 
      Tại thời điểm WHERE đang chạy, các hàm gom nhóm như SUM(total_price) 
      chưa hề tồn tại giá trị kết quả cuối cùng.
   
   3. Quy tắc của hàm Aggregate:
      SQL nghiêm cấm sử dụng các hàm gom nhóm (SUM, AVG, COUNT,...) trong WHERE 
      vì WHERE dùng để lọc từng dòng đơn lẻ, không phải lọc trên kết quả đã tổng hợp.
      Đây chính là lý do hệ thống báo lỗi cú pháp "đỏ rực".
*/

/* 
   GIẢI PHÁP: 
   - Giữ nguyên 'status = COMPLETED' ở WHERE vì đây là điều kiện lọc dòng.
   - Chuyển điều kiện 'SUM(total_price) > 0' sang mệnh đề HAVING.
   - HAVING được thực thi SAU GROUP BY, cho phép lọc dữ liệu dựa trên kết quả tổng hợp.
*/

-- Câu lệnh SQL chuẩn mục để vá lỗi:
SELECT 
    city, 
    SUM(total_price) AS revenue
FROM 
    Bookings
WHERE 
    status = 'COMPLETED'
GROUP BY 
    city
HAVING 
    SUM(total_price) > 0;

/*
   - Để báo cáo chuyên nghiệp hơn cho Ban Giám đốc, ta nên thêm ORDER BY 
     để hiển thị thành phố có doanh thu cao nhất lên đầu.
   - Cú pháp chuẩn này đảm bảo Database Engine thực thi mượt mà và trả về 
     đúng dữ liệu cần thiết cho biểu đồ Dashboard.
*/
