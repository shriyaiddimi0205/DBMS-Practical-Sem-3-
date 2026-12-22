

CREATE DATABASE normalized_orders;
USE normalized_orders;
CREATE TABLE Customer (customer_id INT PRIMARY KEY,customer_name VARCHAR(60),customer_city VARCHAR(60));
CREATE TABLE Orders (order_id INT PRIMARY KEY,order_date DATE,customer_id INT NOT NULL,FOREIGN KEY(customer_id) REFERENCES Customer(customer_id));
CREATE TABLE Product (product_id INT PRIMARY KEY,product_name VARCHAR(60),unit_price DECIMAL(10,2));
CREATE TABLE Order_Item (order_id INT,product_id INT,quantity INT CHECK(quantity>0),PRIMARY KEY(order_id,product_id),FOREIGN KEY(order_id) REFERENCES Orders(order_id),FOREIGN KEY(product_id) REFERENCES Product(product_id));
INSERT INTO Customer VALUES (1,'Asha','Bhopal');
INSERT INTO Orders VALUES (1,'2026-01-10',1);
INSERT INTO Product VALUES (1,'Pen',10),(2,'Book',100);
INSERT INTO Order_Item VALUES (1,1,2),(1,2,1);
SELECT o.order_id,o.order_date,c.customer_id,c.customer_name,c.customer_city,p.product_id,p.product_name,p.unit_price,i.quantity FROM Orders o JOIN Customer c ON c.customer_id=o.customer_id JOIN Order_Item i ON i.order_id=o.order_id JOIN Product p ON p.product_id=i.product_id;
