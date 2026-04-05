CREATE DATABASE sales_management;
CREATE TABLE customers (
                           customer_id SERIAL PRIMARY KEY,
                           customer_name VARCHAR(100),
                           city VARCHAR(100)
);
CREATE TABLE orders (
                        order_id SERIAL PRIMARY KEY,
                        customer_id INT,
                        order_date DATE,
                        total_price INT,
                        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
                             item_id SERIAL PRIMARY KEY,
                             order_id INT,
                             product_id INT,
                             quantity INT,
                             price INT,
                             FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
INSERT INTO customers (customer_name, city) VALUES
                                                ('Nguyễn Văn A', 'Hà Nội'),
                                                ('Trần Thị B', 'Đà Nẵng'),
                                                ('Lê Văn C', 'Hồ Chí Minh'),
                                                ('Phạm Thị D', 'Hà Nội');
INSERT INTO orders (customer_id, order_date, total_price) VALUES
                                                              (1, '2024-12-20', 3000),
                                                              (2, '2025-01-05', 1500),
                                                              (1, '2025-02-10', 2500),
                                                              (3, '2025-02-15', 4000),
                                                              (4, '2025-03-01', 800);
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
                                                                    (1, 1, 2, 1500),
                                                                    (2, 2, 1, 1500),
                                                                    (3, 3, 5, 500),
                                                                    (4, 2, 4, 1000);
SELECT *
FROM customers;
SELECT * FROM orders;
SELECT * FROM order_items;
DROP DATABASE sales_management;
CREATE DATABASE sales_management;
/*
 Viết truy vấn hiển thị tổng doanh thu và tổng số đơn hàng của mỗi khách hàng:
Chỉ hiển thị khách hàng có tổng doanh thu > 2000
Dùng ALIAS: total_revenue và order_count
 */
select
    c.customer_name,
    sum(o.total_price ) as total_revenue,
    count(o.order_id ) as order_count
from customers c
         join orders o on c.customer_id = o.customer_id
group by c.customer_name
having sum(o.total_price) > 2000;
/*
 Viết truy vấn con (Subquery) để tìm doanh thu trung bình của tất cả khách hàng
Sau đó hiển thị những khách hàng có doanh thu lớn hơn mức trung bình đó
 */
select c.customer_name ,
            sum(o.total_price) as total_revenue
from customers c
join orders o on c.customer_id = o.customer_id
group by customer_name
having sum(o.total_price) > (select avg(total_revenue)
                             from (select sum(total_price) as total_revenue
                                   from orders
                                   group by customer_id
                                   ) as temp
                             );
/*
 Dùng HAVING + GROUP BY để lọc ra thành phố có tổng doanh thu cao nhất
 */
 select c.city,
 sum(o.total_price) as total_revenue
 from customers c
 join orders o on c.customer_id = o.customer_id
 group by city
having sum(o.total_price) = (
       select max(city)
       from (
           select sum(o.total_price) as city
               from customers c
               join orders o on c.customer_id = o.customer_id
                 group by c.city
            ) as temp
    );

