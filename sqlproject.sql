create database sqlproject;
use sqlproject;
show tables;
CREATE TABLE Customers (
customer_id INT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
phone VARCHAR(15),
city VARCHAR(255),
registration_date DATE
);
CREATE TABLE Categories (
category_id INT PRIMARY KEY,
category_name VARCHAR(100) NOT NULL,
description VARCHAR(255)
);
CREATE TABLE Products (
product_id INT PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
price DECIMAL(10,2),
stock_quantity INT,
category_id INT,
added_date DATE,
FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);
CREATE TABLE Orders (
order_id INT PRIMARY KEY,
customer_id INT,
order_date DATE,
total_amount DECIMAL(10,2),
status VARCHAR(20),
FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
CREATE TABLE Order_Items (
order_item_id INT PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT,
price DECIMAL(10,2),
subtotal DECIMAL(10,2),
FOREIGN KEY (order_id) REFERENCES Orders(order_id),
FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
desc Customers;
desc Categories;
desc products;
desc Orders;
desc Order_Items;
INSERT INTO Customers VALUES
(101,'Vennela','vennela@gmail.com','9876543210','Hyderabad','2024-01-10'),
(102,'Rishikesh','rishikesh@gmail.com','9876543211','Chennai','2024-02-15'),
(103,'Vinay','vinay@gmail.com','9876543212','Bangalore','2024-03-05'),
(104,'Sneha','sneha@gmail.com','9876543213','Mumbai','2024-04-20'),
(105,'Srijan','srijan@gmail.com','9876543214','Hyderabad','2024-05-12'),
(106,'Amshika','amshika@gmail.com','9876543215','Delhi','2024-06-01'),
(107,'Sankeerthana','sankeerthana@gmail.com','9876543216','Pune','2024-07-18'),
(108,'Ruchitha','ruchitha@gmail.com','9876543217','Kolkata','2024-08-25'),
(109,'Malavika','malavika@gmail.com','9876543218','Vishakapattanam','2024-09-14'),
(110,'Rithesh','rithesh@gmail.com','9876543219','Hyderabad','2024-10-08');
select * from customers;

INSERT INTO Categories VALUES
(1,'Electronics','Electronic Gadgets'),
(2,'Clothing','Men and Women Clothing'),
(3,'Books','Educational and Story Books'),
(4,'Home Appliances','Kitchen and Home Products'),
(5,'Sports','Sports Equipment'),
(6,'Beauty','Beauty and Personal Care'),
(7,'Furniture','Home Furniture'),
(8,'Toys','Kids Toys'),
(9,'Groceries','Daily Essentials'),
(10,'Accessories','Fashion Accessories');
select * from categories;

INSERT INTO Products VALUES
(201,'Laptop',65000.00,20,1,'2023-03-15'),
(202,'Smartphone',25000.00,35,1,'2023-08-22'),
(203,'T-Shirt',800.00,100,2,'2024-01-10'),
(204,'Panchatantra Stories',500.00,50,3,'2024-05-18'),
(205,'Microwave Oven',12000.00,15,4,'2024-09-25'),
(206,'Cricket Bat',2500.00,40,5,'2025-01-05'),
(207,'Face Wash',350.00,80,6,'2025-02-12'),
(208,'Office Chair',7000.00,25,7,'2025-03-20'),
(209,'Toy Car',900.00,60,8,'2025-04-15'),
(210,'Wrist Watch',3500.00,45,10,'2026-06-30');
select * from products;

INSERT INTO Orders VALUES
(301,101,'2024-02-18',65000.00,'Delivered'),
(302,102,'2024-05-12',25000.00,'Delivered'),
(303,103,'2024-08-27',1600.00,'Delivered'),
(304,104,'2024-11-09',12000.00,'Pending'),
(305,105,'2025-01-25',5500.00,'Delivered'),
(306,106,'2025-03-14',700.00,'Cancelled'),
(307,107,'2025-07-19',10500.00,'Delivered'),
(308,108,'2025-10-30',7000.00,'Delivered'),
(309,109,'2026-02-11',4300.00,'Pending'),
(310,110,'2026-08-05',66800.00,'Delivered');
select * from orders;
INSERT INTO Order_Items VALUES
(401,301,201,1,65000.00,65000.00),
(402,302,202,1,25000.00,25000.00),
(403,303,203,2,800.00,1600.00),
(404,304,205,1,12000.00,12000.00),
(405,305,206,2,2500.00,5000.00),
(406,305,204,1,500.00,500.00),
(407,306,207,2,350.00,700.00),
(408,307,208,1,7000.00,7000.00),
(409,307,210,1,3500.00,3500.00),
(410,308,208,1,7000.00,7000.00),
(411,309,209,2,900.00,1800.00),
(412,309,206,1,2500.00,2500.00),
(413,310,201,1,65000.00,65000.00),
(414,310,203,1,800.00,800.00),
(415,310,204,2,500.00,1000.00);
select * from order_items;

-- 2.Display products with price greater than 1000.
select * from products where price>1000;

-- 3.Show all customers from Hyderabad.
select * from customers where city="hyderabad";

-- 4.List products belonging to Electronics category.
select p.*,c.category_name
from Products p
inner join Categories c
ON p.category_id = c.category_id
where c.category_name ='Electronics';

-- 5.Display products added after 2024.
select * from products where added_date >'2024-12-31';

-- 1.Show customer name with their orders.
select c.name,o.*
from Customers c
inner join Orders o
on c.customer_id=o.customer_id;

-- 2.Display product name with order quantity.
select product_name,sum(oi.quantity) as order_quantity
from products p
inner join  Order_Items oi
on p.product_id = oi.product_id
GROUP BY  p.product_name;

-- 3.Show order details with customer information.
select o.*, c.*
from Orders o
inner join Customers c
on o.customer_id = c.customer_id;

-- 4.List products with category name.
select p.*,c.category_name
from Products p
inner join Categories c
on p.category_id = c.category_id;

-- 5.Show customers with products they purchased.
select c.*,product_name
from Customers c
inner join Orders o
on c.customer_id = o.customer_id
inner join Order_Items oi
on o.order_id = oi.order_id
inner join Products p
on oi.product_id = p.product_id;

-- 1.Count total number of products.
select count(*) as total_products from products; 

-- 2.Find average product price.
select avg(price) from products;

-- 3.Calculate total sales amount.
select sum(total_amount) as total_sales_amt from Orders;

-- 4.count total orders placed
select count(*) as total_orders from Orders;

-- 5.Find highest priced product.
 select * from products where price=(select max(price) from products);
 
-- 1.	Find customers who never placed orders.
select *
from customers
where customer_id not in(
select customer_id
from Orders
);

-- 2.	Find products never ordered.
select * 
from products
where product_id not in(
select product_id
from Order_Items
);

-- 3.	Show products with price greater than average price.
select * from products
where price>(select avg(price) from products);

-- 4.	Find customers who spent more than average spending.
select * from customers
where customer_id in(select customer_id from Orders group by customer_id
having sum(total_amount)>(select avg(total_amount)from orders));

-- 5.	Show orders above average total amount.
select * from Orders 
where total_amount>(select avg(total_amount) from Orders);

-- 1.Update product price.
update products set price=68000 where product_id=201;
select * from products;

-- 2.Change customer email.
update customers set email="vennela16@gmail.com" where customer_id=101;
select * from customers;

-- 3.Update product category.


update products set category_id=1 where product_id=205;
select * from products;

set sql_safe_updates=0;
-- 4.Delete cancelled orders.
Delete From Order_Items Where order_id in(
Select order_id from(Select order_id from Orders Where status='Cancelled') AS t
);
Delete from Orders where status='Cancelled';
select * from orders;

-- 5.Delete customers with no orders.
delete from customers where customer_id not in(select customer_id from Orders);
select * from customers;

-- 1.Create a view to display customer orders
create view customerorders_view AS(
select c.customer_id,c.name,o.order_id,o.order_date,o.total_amount,o.status 
from customers c inner join orders o 
on c.customer_id=o.customer_id);
select * from customerorders_view;

-- 2.Create a view for product details with category
create view product_category as(
select p.product_id,p.product_name,p.price,p.stock_quantity,c.category_name
from products p inner join Categories c 
on p.category_id=c.category_id);
select * from product_category;

-- 3.Create a view showing order item details
create view order_item_view as(select * from Order_items);
select * from order_item_view;

-- 4Create a view to display total spending by each customer
Create view customer_total_spending as
select c.customer_id,c.name,sum(o.total_amount) as total_spending
from Customers c
inner join Orders o
on c.customer_id = o.customer_id
group by c.customer_id,c.name;
select * from customer_total_spending;

-- 5.Create a view showing best-selling products
create view best_selling_products as(
select p.product_id,p.product_name,SUM(oi.quantity) as total_quantity_sold
from Products p
inner join Order_Items oi
on  p.product_id = oi.product_id
group by  p.product_id, p.product_name
order by total_quantity_sold desc);
select * from best_selling_products;


-- 1.Create a stored procedure to insert a new customer.
-- The procedure should accept name, email, phone, address, and registration_date as input.
DELIMITER $$
CREATE PROCEDURE insert_customer(
    IN customer_id INT,
    IN name VARCHAR(100),
    IN email VARCHAR(100),
    IN phone VARCHAR(15),
    IN city VARCHAR(255),
    IN registration_date DATE
)
BEGIN
    INSERT INTO Customers
    VALUES (customer_id, name, email, phone, city, registration_date);
END $$
DELIMITER ;
call insert_customer(113,'Ram','ram1@gmail.com','9876543287','Mumbai','2025-07-28');
SHOW PROCEDURE STATUS;
select * from customers;
-- 2.Create a stored procedure to update product price
--  Pass product_id and new_price as parameters.
DELIMITER $$
CREATE PROCEDURE update_product_price(
    IN p_product_id INT,
    IN p_new_price DECIMAL(10,2)
)
BEGIN
    UPDATE Products
    SET price = p_new_price
    WHERE product_id = p_product_id;
END $$
DELIMITER ;
CALL update_product_price(201,70000);
select * from products;

-- 3.create a stored procedure to display all orders of a customer
--  Pass customer_id and return all orders placed by that customer.
DELIMITER $$
CREATE PROCEDURE customer_orders(
    IN p_customer_id INT
)
BEGIN
    SELECT *
    FROM Orders
    WHERE customer_id = p_customer_id;
END $$
DELIMITER ;
CALL customer_orders(103);

-- 4.Create a stored procedure to calculate total sales
-- The procedure should return the total sales amount from Orders table.
DELIMITER $$
CREATE PROCEDURE total_sales()
BEGIN
    SELECT SUM(total_amount) AS total_sales
    FROM Orders;
END $$
DELIMITER ;
CALL total_sales();

-- 5.Create a stored procedure to list products in a category
--  Pass category_id and display all products belonging to that category.
DELIMITER $$
CREATE PROCEDURE products_in_category(
IN p_category_id INT
)
BEGIN
    SELECT *
    FROM Products
    WHERE category_id = p_category_id;
END $$
DELIMITER ;
CALL products_in_category(1);

-- 1.Top 5 best selling products.
SELECT p.product_id,p.product_name,SUM(oi.quantity) AS total_quantity_sold
FROM Products p
INNER JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

-- 2.Most frequent customers.
SELECT c.customer_id,c.name,COUNT(o.order_id) AS total_orders
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_orders DESC;

-- 3.Monthly sales report.
SELECT MONTH(order_date) AS month,YEAR(order_date) AS year,SUM(total_amount) AS monthly_sales
FROM Orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY YEAR(order_date), MONTH(order_date)asc;

-- 4.Category generating highest revenue.
SELECT c.category_id,c.category_name,SUM(oi.subtotal) AS total_revenue
FROM Categories c
INNER JOIN Products p
ON c.category_id = p.category_id
INNER JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY c.category_id, c.category_name
ORDER BY total_revenue DESC
LIMIT 1;

-- 5.Customer spending analysis.
SELECT c.customer_id,c.name,SUM(o.total_amount) AS total_spending
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spending DESC;





















 
 
 
 








