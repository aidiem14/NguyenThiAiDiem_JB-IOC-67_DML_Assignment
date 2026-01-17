-- Tìm khách hàng theo tên (sử dụng ILIKE)
select * from customers where full_name ilike '%Quốc%';

-- Lọc sản phẩm theo khoảng giá (sử dụng BETWEEN)
select * from products where price between 10000000 and 30000000;

-- Tìm khách hàng chưa có số điện thoại (IS NULL)
select * from customers where phone is null;

-- Top 5 sản phẩm có giá cao nhất (ORDER BY + LIMIT)
select * from products order by price desc limit 5;

-- Phân trang danh sách đơn hàng (LIMIT + OFFSET)
select * from orders order by total_amount desc limit 2 offset 3;

-- Đếm số khách hàng theo thành phố (DISTINCT + COUNT)
select city, count(distinct customer_id) as total_customers
from customers group by city;

-- Tìm đơn hàng trong khoảng thời gian (BETWEEN với DATE)
select * from orders
where order_date between '2023-03-01' and '2023-06-30';

-- Sản phẩm chưa được bán (NOT EXISTS)
select * from products p where not exists (
	select 1
	from orders o
	where o.total_amount > 0
);