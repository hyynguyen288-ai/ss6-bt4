create database phantich;
use phantich;

create table orders(
	hotel_id int,
    status varchar(15),
    total_price int
);

INSERT INTO orders VALUES
(1, 'COMPLETED', 4000000),
(1, 'COMPLETED', 4200000),
(1, 'COMPLETED', 3800000),
(1, 'COMPLETED', 4100000),
(1, 'COMPLETED', 3900000),
(1, 'COMPLETED', 4000000),
(1, 'COMPLETED', 4200000),
(1, 'COMPLETED', 3800000),
(1, 'COMPLETED', 4100000),
(1, 'COMPLETED', 3900000),
(1, 'COMPLETED', 4000000),
(1, 'COMPLETED', 4200000),
(1, 'COMPLETED', 3800000),
(1, 'COMPLETED', 4100000),
(1, 'COMPLETED', 3900000),
(1, 'COMPLETED', 4000000),
(1, 'COMPLETED', 4200000),
(1, 'COMPLETED', 3800000),
(1, 'COMPLETED', 4100000),
(1, 'COMPLETED', 3900000),
(1, 'COMPLETED', 4000000),
(1, 'COMPLETED', 4200000),
(1, 'COMPLETED', 3800000),
(1, 'COMPLETED', 4100000),
(1, 'COMPLETED', 3900000),
(1, 'COMPLETED', 4000000),
(1, 'COMPLETED', 4200000),
(1, 'COMPLETED', 3800000),
(1, 'COMPLETED', 4100000),
(1, 'COMPLETED', 3900000),
(1, 'COMPLETED', 4000000),
(1, 'COMPLETED', 4200000),
(1, 'COMPLETED', 3800000),
(1, 'COMPLETED', 4100000),
(1, 'COMPLETED', 3900000);




INSERT INTO orders VALUES
(2, 'COMPLETED', 5000000),
(2, 'COMPLETED', 4800000),
(2, 'COMPLETED', 4700000);

-- - Cach 1 (loc tre - HAVING):
-- + Phai doc va xu ly toan bo du lieu (ke ca don FAILED/CANCELLED)
-- + GROUP BY tren tap du lieu rat lon 
 -- + Sau khi tinh xong moi loai bo → lang phi tai nguyen

-- - Cach 2 (loc som - WHERE):
-- + Loai bo du lieu khong can ngay tu dau
-- + Du lieu dua vao GROUP BY nho hon nhieu



select hotel_id 
from orders
where status = 'COMPLETED'
group by hotel_id
having count(*) >= 50
and avg(total_price)>3000000;