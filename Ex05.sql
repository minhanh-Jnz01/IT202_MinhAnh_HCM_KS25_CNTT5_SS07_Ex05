-- Scalar subquery là truy vấn con trả về một giá trị duy nhất (ví dụ: AVG toàn bảng).
-- Khi đặt trong SELECT, giá trị này được tính một lần, không làm mất chi tiết từng dòng.
-- Mỗi dòng khóa học vẫn được giữ nguyên (title, price không bị gộp).
-- Giá trung bình được “gắn kèm” vào từng dòng như một hằng số động.
-- Từ đó có thể tính chênh lệch giữa từng khóa học và mặt bằng chung.-- 

SELECT 
    title,
    price,
    price - (SELECT AVG(price) FROM courses) AS Price_Difference
FROM courses;