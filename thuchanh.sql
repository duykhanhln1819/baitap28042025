
create database SalesManagement;
use SalesManagement;

create table Product(
    product_id varchar(10) primary key,
    product_name varchar(100) not null,
    manufacturer varchar(100),
    price decimal(12,0),
    stock int default 0
);

create table Customer(
    customer_id varchar(10) primary key,
    name varchar(100) not null,
    email varchar(100) unique,
    phone varchar(15),
    address varchar(255)
);

create table Orders(
    order_id varchar(10) primary key,
    order_date date,
    total_amount decimal(12,0),
    customer_id varchar(10),
    foreign key (customer_id) references Customer(customer_id)
);

create table Order_Detail(
    order_id varchar(10),
    product_id varchar(10),
    quantity int,
    price_at_time decimal(12,0),
    primary key (order_id, product_id),
    foreign key (order_id) references Orders(order_id),
    foreign key (product_id) references Product(product_id)
);

alter table Orders 
add note text;

alter table Product 
change manufacturer nha_san_xuat varchar(100);


insert into Product 
values
('P001', 'MacBook Air M2', 'Apple', 25000000, 10),
('P002', 'iPhone 14', 'Apple', 20000000, 15),
('P003', 'Dell XPS 13', 'Dell', 22000000, 8),
('P004', 'HP Pavilion', 'HP', 15000000, 12),
('P005', 'Asus TUF Gaming', 'Asus', 18000000, 7);

insert into Customer 
values
('C001', 'Nguyen Van A', 'a@gmail.com', '0123456789', 'HCM'),
('C002', 'Tran Thi B', 'b@gmail.com', null, 'HN'),
('C003', 'Le Van C', 'c@gmail.com', '0987654321', 'DN'),
('C004', 'Pham Thi D', 'd@gmail.com', null, 'HCM'),
('C005', 'Hoang Van E', 'e@gmail.com', '0111111111', 'HN');

insert into Orders (order_id, order_date, total_amount, customer_id, note) 
values
('DH001', '2026-04-01', 45000000, 'C001', null),
('DH002', '2026-04-02', 20000000, 'C003', null),
('DH003', '2026-04-03', 15000000, 'C005', null),
('DH004', '2026-04-04', 18000000, 'C001', null),
('DH005', '2026-04-05', 22000000, 'C003', null);

insert into Order_Detail 
values
('DH001', 'P001', 1, 25000000),
('DH001', 'P002', 1, 20000000),
('DH002', 'P002', 1, 20000000),
('DH003', 'P004', 1, 15000000),
('DH004', 'P005', 1, 18000000);

update Product
set price = price * 1.1
where nha_san_xuat = 'Apple';

delete from Customer
where phone is null
and customer_id not in (
    select customer_id from Orders
);

select *
from Product
where price between 10000000 and 20000000;

select product_name
from Product
where product_id in (
    select product_id
    from Order_Detail
    where order_id = 'DH001'
);

select *
from Customer
where customer_id in (
    select customer_id
    from Orders
    where order_id in (
        select order_id
        from Order_Detail
        where product_id in (
            select product_id
            from Product
            where product_name = 'MacBook Air M2'
        )
    )
);


