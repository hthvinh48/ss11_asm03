-- tạo bảng products
create table products (
    product_id serial primary key,
    product_name varchar(100),
    stock int,
    price numeric(10,2)
);

-- tạo bảng orders
create table orders (
    order_id serial primary key,
    customer_name varchar(100),
    total_amount numeric(10,2),
    created_at timestamp default now()
);

-- tạo bảng order_items
create table order_items (
    order_item_id serial primary key,
    order_id int references orders(order_id),
    product_id int references products(product_id),
    quantity int,
    subtotal numeric(10,2)
);

-- dữ liệu mẫu
insert into products(product_name, stock, price)
values
('Laptop', 10, 15000000),
('Mouse', 20, 300000);

-- transaction đặt hàng thành công
begin;

-- tạo đơn hàng
insert into orders(customer_name, total_amount)
values ('Nguyen Van A', 0);

-- thêm chi tiết đơn hàng
insert into order_items(order_id, product_id, quantity, subtotal)
values
(1, 1, 2, 30000000),
(1, 2, 1, 300000);

-- cập nhật tồn kho
update products
set stock = stock - 2
where product_id = 1;

update products
set stock = stock - 1
where product_id = 2;

-- cập nhật tổng tiền
update orders
set total_amount = (
    select sum(subtotal)
    from order_items
    where order_id = 1
)
where order_id = 1;

commit;

-- kiểm tra kết quả
select * from products;
select * from orders;
select * from order_items;

-- mô phỏng lỗi
update products
set stock = 0
where product_id = 2;

begin;

insert into orders(customer_name, total_amount)
values ('Nguyen Van A', 0);

-- sản phẩm 2 hết hàng
rollback;

-- kiểm tra lại dữ liệu
select * from products;
select * from orders;
select * from order_items;