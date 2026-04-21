-- logic
-- Input: Bảng bookings(user_id, booking_id, status)
-- Output: Tổng số đơn ≥ 10, số đơn CANCELLED > 5

-- Ý tưởng logic:
-- Gom nhóm theo user: GROUP BY user_id
-- COUNT(*) đếm tất cả đơn trong mỗi user_id
-- Đếm riêng đơn CANCELLED (quan trọng)
-- Dùng điều kiện trong hàm tổng hợp:
-- COUNT(CASE WHEN status = 'CANCELLED' THEN 1 END)
-- Cơ chế:
-- CANCELLED => trả về 1 => được COUNT
-- khác => NULL => bị bỏ qua => chỉ đếm đúng đơn hủy

-- code
create database vdcs;

use vdcs;

create table bookings(
	bookingId int primary key auto_increment,
    userId varchar(25) not null,
    `status` varchar(25) not null,
    createdAt date default(current_date)
);

INSERT INTO bookings (userId, status, createdAt) VALUES
('U1', 'BOOKED', CURRENT_DATE),
('U2', 'CANCELLED', CURRENT_DATE),
('U2', 'CANCELLED', CURRENT_DATE),
('U2', 'CANCELLED', CURRENT_DATE),
('U2', 'CANCELLED', CURRENT_DATE),
('U1', 'BOOKED', CURRENT_DATE),
('U2', 'CANCELLED', CURRENT_DATE),
('U1', 'BOOKED', CURRENT_DATE),
('U2', 'CANCELLED', CURRENT_DATE),
('U2', 'BOOKED', CURRENT_DATE),
('U2', 'BOOKED', CURRENT_DATE),
('U2', 'BOOKED', CURRENT_DATE),
('U2', 'CANCELLED', CURRENT_DATE),
('U2', 'BOOKED', CURRENT_DATE),
('U2', 'BOOKED', CURRENT_DATE),
('U3', 'BOOKED', CURRENT_DATE),
('U2', 'BOOKED', CURRENT_DATE),
('U3', 'BOOKED', CURRENT_DATE),
('U1', 'BOOKED', CURRENT_DATE),
('U2', 'CANCELLED', CURRENT_DATE);

selecT userId
from bookings
group by userId
having count(*) >= 10
and count(case when status = 'CANCELLED' then 1 end) > 5;