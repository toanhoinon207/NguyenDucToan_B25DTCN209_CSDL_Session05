-- Input: min_trust_score int, status = 'AVAILABLE',
-- Output: Danh sách Drives thỏa mãn, distance_km tăng dần, trust_score giảm dần
-- Nếu nhập min_trust_score là số âm thì luôn đúng với mọi tài xế
-- if (min_trust_score < 0) {min_trust_score = 0}
create database greenSM;
use greenSM;

create table drivers (
    driver_id int primary key,
    name varchar(100),
    status varchar(20),
    trust_score int,
    distance_km decimal(4,2)
);

insert into drivers
values
	(1, 'An', 'AVAILABLE', 85, 1.2),
	(2, 'Bình', 'AVAILABLE', 90, 2.5),
	(3, 'Chi', 'BUSY', 95, 0.8),
	(4, 'Dũng', 'AVAILABLE', 70, 1.0),
	(5, 'Em', 'AVAILABLE', 88, 1.2),
	(6, 'Fah', 'AVAILABLE', 92, 3.0),
	(7, 'Giang', 'OFFLINE', 98, 0.5),
	(8, 'Hà', 'AVAILABLE', 80, 2.0),
	(9, 'Ivy', 'AVAILABLE', 83, 1.2),
	(10, 'Khoa', 'AVAILABLE', 91, 1.5),
	(11, 'Long', 'AVAILABLE', 79, 0.9),
	(12, 'Minh', 'AVAILABLE', 87, 2.2),
	(13, 'Nam', 'AVAILABLE', 93, 1.8),
	(14, 'Oanh', 'AVAILABLE', 86, 1.2),
	(15, 'Phúc', 'AVAILABLE', 82, 2.7),
	(16, 'Quân', 'AVAILABLE', 89, 1.1),
	(17, 'Rin', 'AVAILABLE', 95, 3.5),
	(18, 'Sơn', 'AVAILABLE', 84, 1.2),
	(19, 'Tú', 'AVAILABLE', 90, 0.7),
	(20, 'Uyên', 'AVAILABLE', 88, 1.9),
	(21, 'Vũ', 'AVAILABLE', 92, 2.1),
	(22, 'Vy', 'AVAILABLE', 81, 1.4),
	(23, 'Wendy', 'AVAILABLE', 85, 1.0),
	(24, 'Xoài', 'AVAILABLE', 94, 2.6),
	(25, 'Yến', 'AVAILABLE', 83, 1.2),
	(26, 'Zoe', 'AVAILABLE', 90, 1.8),
	(27, 'An2', 'AVAILABLE', 87, 1.3),
	(28, 'Bình2', 'AVAILABLE', 88, 2.0),
	(29, 'Chi2', 'AVAILABLE', 91, 1.6),
	(30, 'Dũng2', 'AVAILABLE', 85, 1.2);

select * from drivers
where status = 'AVAILABLE' and trust_score >= 80
order by distance_km asc, trust_score desc;
