-- 1 ý tưởng logic (i/o + luồng xử lý)
-- mục tiêu là gom dữ liệu theo user_id, sau đó tạo ra 2 chỉ số riêng:
-- tổng số đơn của mỗi user
-- số đơn bị hủy của mỗi user
-- cách database xử lý
-- from lấy toàn bộ bảng booking
-- where không bắt buộc ở bài này vì không lọc trạng thái tổng thể
-- group by user_id gom tất cả đơn của từng user thành 1 nhóm
-- trong mỗi nhóm:
-- đếm tổng số dòng = tổng số lần đặt
-- đếm có điều kiện = chỉ đếm dòng cancel
-- having lọc user theo điều kiện nghiệp vụ

-- 2 cách đếm có điều kiện (trọng tâm bẫy)

-- cách 1 case when trong count
-- count(case when status = 'cancelled' then 1 end)

-- ý nghĩa
-- nếu status = cancelled tính 1
-- nếu không null (count bỏ qua)

-- cách 2 sum boolean
-- sum(case when status = 'cancelled' then 1 else 0 end)

-- 3 câu sql

select user_id
from bookings
group by user_id
having count(*) >= 10
and count(case when status = 'cancelled' then 1 end) > 5

-- 4 giải thích logic cuối

count(*) >= 10
=> tổng số đơn của user (mọi trạng thái)

count(case when status = 'cancelled' then 1 end) > 5
=> chỉ đếm đơn bị hủy trong cùng nhóm user_id

group by user_id
=> bắt buộc để chia dữ liệu theo từng tài khoản