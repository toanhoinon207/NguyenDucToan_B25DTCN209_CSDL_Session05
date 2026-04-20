--       Tiêu chí         |     OR liên tiếp	|     IN (...)
--       Code sạch        |     dài, khó đọc	|   Ngắn gọn, rõ ràng
--  Mở rộng (20+ giá trị) |	   Rất rối, dễ lỗi	|   Dễ thêm phần tử
-- Hiệu năng SQL Engine	  |          Kém	    |      Tốt hơn
-- Chọn GP2: IN (...)

select * from orders
where reason in ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');