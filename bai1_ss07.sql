-- bài tập 1
select * 
from course
where price = (select price from (coure)
	where instructor_id=5);
/*
	phân tích vấn đề:
    -nếu trả về 1 giá trị ta lấy dấu bằng nhưng trong trường học trả lại về nhiều giá trị ta dùng in
*/
-- giải quyết vấn đề 
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);