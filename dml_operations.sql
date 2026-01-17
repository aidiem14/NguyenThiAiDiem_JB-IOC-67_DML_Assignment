-- Cập nhật giá sản phẩm thuộc category 'Electronics' tăng 10%
update products set price = price * 1.10 where category = 'Electronics';

-- Cập nhật số điện thoại cho khách hàng có email cụ thể
update customers
set phone = '0999999999'
where email = 'binh@gmail.com';

-- Cập nhật trạng thái đơn hàng từ 'PENDING' sang 'CONFIRMED'
update orders set status = 'Confirmed' where status = 'Pending';

-- Xóa các sản phẩm có số lượng tồn kho = 0
delete from products where stock_quantity = 0;

-- Xóa khách hàng không có đơn hàng nào
delete from customers
where customer_id in (
	select c.customer_id from customers c
	left join orders o on c.customer_id = o.customer_id
	where o.order_id is null
);