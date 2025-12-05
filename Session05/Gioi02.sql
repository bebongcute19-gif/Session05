create schema session05_04;
set search_path to session05_04;
CREATE TABLE customers (
                           customer_id SERIAL PRIMARY KEY,
                           customer_name VARCHAR(100),
                           city VARCHAR(50)
);

-- Bảng đơn hàng
CREATE TABLE orders (
                        order_id SERIAL PRIMARY KEY,
                        customer_id INT REFERENCES customers(customer_id),
                        order_date DATE,
                        total_amount NUMERIC(10,2)
);

-- Bảng chi tiết đơn hàng
CREATE TABLE order_items (
                             item_id SERIAL PRIMARY KEY,
                             order_id INT REFERENCES orders(order_id),
                             product_name VARCHAR(100),
                             quantity INT,
                             price NUMERIC(10,2)
);
INSERT INTO customers (customer_name, city) VALUES
                                                ('Nguyễn Văn A', 'Hà Nội'),
                                                ('Trần Thị B', 'Đà Nẵng'),
                                                ('Lê Văn C', 'Hồ Chí Minh'),
                                                ('Phạm Thị D', 'Hà Nội');

-- Thêm đơn hàng
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
                                                               (1, '2024-12-20', 3000.00),
                                                               (2, '2025-01-05', 1500.00),
                                                               (1, '2025-02-10', 2500.00),
                                                               (3, '2025-02-15', 4000.00),
                                                               (4, '2025-03-01', 800.00);

-- Thêm chi tiết đơn hàng
INSERT INTO order_items (order_id, product_name, quantity, price) VALUES
                                                                      (1, 'Laptop', 2, 1500.00),
                                                                      (2, 'Chuột máy tính', 1, 1500.00),
                                                                      (3, 'Bàn phím', 5, 500.00),
                                                                      (4, 'Màn hình', 4, 1000.00),
                                                                      (5, 'Tai nghe', 2, 400.00);

select c.customer_name as "Tên khách",
       o.order_date as "Ngày đặt hàng",
       sum(total_amount) as "Tổng tiền"
from customers c
         join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name, o.order_date;
--Tổng doanh thu (SUM(total_amount))
select sum(total_amount) as "Tổng doanh thu" from orders;
--Trung bình giá trị đơn hàng (AVG(total_amount))
select avg(orders.total_amount) as"Trung bình giá trị đơn hàng" from   orders;
--Đơn hàng lớn nhất (MAX(total_amount))
select order_id, total_amount from orders where total_amount = (select max(total_amount) from orders );
--Đơn hàng nhỏ nhất (MIN(total_amount))
select order_id, total_amount from orders where total_amount = (select min(total_amount) from orders );
--Số lượng đơn hàng (COUNT(order_id))
select count(orders.order_id) as"Số lượng đơn hàng" from  orders;
--tổng doanh thu theo từng thành phố
select c.city , sum(total_amount)
    from customers c left join orders o on c.customer_id = o.customer_id group by c.city;
--chỉ hiển thị những thành phố có tổng doanh thu lớn hơn 10.000
select c.city , sum(total_amount)
from customers c left join orders o on c.customer_id = o.customer_id group by c.city>10000;

--Liệt kê tất cả các sản phẩm đã bán
SELECT c.customer_name AS "Tên khách hàng",
       o.order_date   AS "Ngày đặt hàng",
       oi.product_name AS "Sản phẩm",
       oi.quantity     AS "Số lượng",
       oi.price        AS "Giá"
FROM customers c
         JOIN orders o
              ON c.customer_id = o.customer_id
         JOIN order_items oi
              ON o.order_id = oi.order_id
ORDER BY o.order_date, c.customer_name;
--Subquery:
select c.customer_name , sum(total_amount) as total
from customers c join orders o on c.customer_id = o.customer_id group by c.customer_id
having sum(total_amount)=(select sum(o.total_amount) as total_rev
from customers c join orders o on c.customer_id = o.customer_id group by c.customer_id
                                                                order by sum(o.total_amount) desc limit 1);
--union
SELECT city
FROM customers

UNION

SELECT DISTINCT city
FROM customers c
         JOIN orders o ON c.customer_id = o.customer_id;
--intersect
SELECT city
FROM customers

INTERSECT

SELECT DISTINCT city
FROM customers c
         JOIN orders o ON c.customer_id = o.customer_id;
