use order_management;

create table users (
    userId int primary key auto_increment,
    fullName varchar(100) not null,
    total_orders int
);

insert into users (fullName, total_orders)
values
	('Nguyễn Văn L', 45),
	('Trần Thị M', 110),
	('Lê Văn N', 520),
	('Phạm Thị O', 250),
	('Hoàng Văn P', null),
	('Vũ Thị Q', 90),
	('Đỗ Văn R', 800),
	('Bùi Thị S', null),
	('Ngô Văn T', 150),
	('Dương Thị U', 30);
    
select fullName,
	case
		when total_orders is null then 'Bạc'
        when total_orders > 500 then 'Kim Cương'
        when total_orders between 100 and 500 then 'Vàng'
        else 'Bạc'
	end as Xep_Hang
from users;