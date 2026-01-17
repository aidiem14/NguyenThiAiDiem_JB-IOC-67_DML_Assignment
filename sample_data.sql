create table customers (
	customer_id serial primary key,
	full_name varchar(100),
	email varchar(100) unique,
	phone varchar(15),
	city varchar,
	join_date date
);

create table products (
	product_id serial primary key,
	product_name varchar(100),
	category varchar(100),
	price int,
	stock_quantity int
);

create table orders (
	order_id serial primary key,
	customer_id int references customers(customer_id),
	order_date date,
	total_amount int,
	status varchar(50)
);

insert into customers (full_name, email, phone, city, join_date) values
('Nguyễn Văn An', 'an@gmail.com', '0901111111', 'Hà Nội', '2022-01-10'),
('Trần Thị Bình', 'binh@gmail.com', null, 'Hồ Chí Minh', '2021-05-12'),
('Lê Quốc Cường', 'cuong@gmail.com', '0902222222', 'Đà Nẵng', '2020-03-18'),
('Phạm Ngọc Dung', 'dung@gmail.com', '0903333333', 'Hà Nội', '2023-07-01'),
('Hoàng Minh Đức', 'duc@gmail.com', null, 'Cần Thơ', '2019-11-20'),
('Vũ Thị Hoa', 'hoa@gmail.com', '0904444444', 'Hải Phòng', '2022-09-15'),
('Đặng Quốc Huy', 'huy@gmail.com', '0905555555', 'Hà Nội', '2020-12-30'),
('Bùi Thị Lan', 'lan@gmail.com', '0906666666', 'Hồ Chí Minh', '2021-08-08'),
('Phan Văn Nam', 'nam@gmail.com', null, 'Đà Nẵng', '2023-02-14'),
('Ngô Thị Oanh', 'oanh@gmail.com', '0907777777', 'Huế', '2018-06-05');

insert into products (product_name, category, price, stock_quantity) values
('Laptop Dell', 'Electronics', 20000000, 10),
('iPhone 15', 'Electronics', 25000000, 5),
('Tai nghe Sony', 'Electronics', 3000000, 0),
('TV Samsung', 'Electronics', 15000000, 7),
('Chuột Logitech', 'Accessories', 500000, 20),
('Bàn phím cơ', 'Accessories', 1200000, 15),
('Sách SQL', 'Books', 300000, 30),
('Sách Python', 'Books', 350000, 0),
('Balo laptop', 'Accessories', 800000, 12),
('Máy in HP', 'Electronics', 5000000, 3),
('Ổ cứng SSD', 'Electronics', 1800000, 25),
('Router Wifi', 'Electronics', 2200000, 6),
('Notebook', 'Books', 50000, 100),
('Bút bi', 'Books', 10000, 200),
('Webcam', 'Electronics', 1200000, 0);

insert into orders (customer_id, order_date, total_amount, status) values
(1, '2023-01-05', 22000000, 'Confirmed'),
(2, '2023-02-10', 15000000, 'Pending'),
(3, '2023-03-15', 5000000, 'Cancelled'),
(4, '2023-04-20', 3000000, 'Confirmed'),
(5, '2023-05-01', 1800000, 'Pending'),
(1, '2023-06-18', 1200000, 'Confirmed'),
(7, '2023-07-25', 800000, 'Confirmed'),
(8, '2023-08-30', 350000, 'Pending');