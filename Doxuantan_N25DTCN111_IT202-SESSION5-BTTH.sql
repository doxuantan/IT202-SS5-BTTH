/* 1. Bản vẽ Logic – mổ xẻ “bẫy OR”
Sai lầm phổ biến:
WHERE total_amount BETWEEN 2000000 AND 5000000  AND status <> 'CANCELLED'  AND note LIKE '%gấp%'  OR user_id IS NULL
Vấn đề:
Trong SQL, AND có độ ưu tiên cao hơn OR. Mệnh đề trên sẽ được hiểu như:
( A AND B AND C ) OR D
→ Chỉ cần user_id IS NULL (D) đúng là toàn bộ điều kiện còn lại bị bypass.
Kết quả: lọt cả đơn CANCELLED hoặc > 5.000.000.
Kỹ thuật khóa bẫy
Dùng ngoặc () để nhóm điều kiện OR:
A AND B AND (C OR D)
→ Bắt buộc phải thỏa điều kiện lõi (A, B) trước, sau đó mới xét nhánh OR.

2. Quy trình chống bẫy đầu vào (Pagination)
Công thức OFFSET


Page = 3


Limit = 20


OFFSET = (Page - 1) * Limit       = (3 - 1) * 20       = 40

Chặn input lỗi ở Backend (pseudo-code)
if (page <= 0) {    page = 1;}if (limit <= 0) {    limit = 20;}offset = (page - 1) * limit;
→ Đảm bảo:


Không có OFFSET âm


Không crash query


Không lộ dữ liệu sai

*/

-- 3. SQL hoàn chỉnh (chuẩn, sạch, không lỗ hổng)
SELECT  id,  total_amount,  status,  note,  user_id,    
CASE       
 WHEN total_amount > 4000000 THEN 'Nguy hiểm'        
	 ELSE 'Bình thường'    
END AS Alert_LevelFROM OrdersWHERE    