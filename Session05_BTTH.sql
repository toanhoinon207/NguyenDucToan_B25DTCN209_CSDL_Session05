use shopping;

create table orders(
	order_id int primary key,
	total_amount int,
	note text,
    user_id int,
    status varchar(10)
);

insert into orders (order_id, total_amount, note, user_id, status)
values
	(1, 1500000, 'Đơn thường', 101, 'COMPLETED'),
	(2, 2500000, 'Gấp giao nhanh', 102, 'COMPLETED'),
	(3, 4200000, 'Gấp, Khách VIP', 103, 'PENDING'),
	(4, 5200000, 'Đơn lớn', 104, 'COMPLETED'),
	(5, 3200000, NULL, 105, 'CANCELLED'),
	(6, 2800000, 'Gấp', NULL, 'COMPLETED'),
	(7, 1800000, 'Bình thường', 106, 'COMPLETED'),
	(8, 4500000, 'Gấp xử lý ngay', 107, 'COMPLETED'),
	(9, 6000000, 'Đơn siêu lớn', 108, 'COMPLETED'),
	(10, 2100000, 'Khách quen', NULL, 'PENDING'),
    (11, 3100000, 'order test', 111, 'COMPLETED'),
	(12, 3200000, NULL, 112, 'COMPLETED'),
	(13, 3300000, 'gấp', NULL, 'COMPLETED'),
	(14, 3400000, 'demo', 114, 'COMPLETED'),
	(15, 3500000, 'gấp giao', 115, 'COMPLETED'),
	(16, 3600000, 'test', 116, 'COMPLETED'),
	(17, 3700000, NULL, 117, 'COMPLETED'),
	(18, 3800000, 'gấp', 118, 'CANCELLED'),
	(19, 3900000, 'normal', NULL, 'COMPLETED'),
	(20, 4000000, 'gấp', 120, 'COMPLETED'),
	(21, 4100000, 'VIP', 121, 'COMPLETED'),
	(22, 4200000, 'gấp', 122, 'COMPLETED'),
	(23, 4300000, NULL, 123, 'COMPLETED'),
	(24, 4400000, 'test', 124, 'COMPLETED'),
	(25, 4500000, 'gấp giao', NULL, 'COMPLETED'),
	(26, 4600000, 'note', 126, 'COMPLETED'),
	(27, 4700000, 'gấp', 127, 'COMPLETED'),
	(28, 4800000, NULL, 128, 'COMPLETED'),
	(29, 4900000, 'test', 129, 'COMPLETED'),
	(30, 5000000, 'gấp', 130, 'COMPLETED');
    
select o.*,
	case
		when o.total_amount > 4000000 then 'Nguy hiểm'
        else 'Bình thường'
	end as alert_level
from orders o
where
	o.total_amount between 2000000 and 5000000
	and o.status <> 'CANCELLED'
    and (o.note like '%gấp%' or o.user_id is null)
order by o.total_amount desc
limit 20 offset 20;