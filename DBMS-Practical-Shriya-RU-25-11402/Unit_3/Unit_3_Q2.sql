

CREATE DATABASE retail_analytics;
USE retail_analytics;
CREATE TABLE Customer (id INT PRIMARY KEY,name VARCHAR(60));
CREATE TABLE Product (id INT PRIMARY KEY,name VARCHAR(60),category VARCHAR(40),price DECIMAL(10,2));
CREATE TABLE Orders (id INT PRIMARY KEY,customer_id INT,order_date DATE,FOREIGN KEY(customer_id) REFERENCES Customer(id));
CREATE TABLE Order_Item (order_id INT,product_id INT,quantity INT,unit_price DECIMAL(10,2),PRIMARY KEY(order_id,product_id),FOREIGN KEY(order_id) REFERENCES Orders(id),FOREIGN KEY(product_id) REFERENCES Product(id));
INSERT INTO Customer VALUES (1,'Asha'),(2,'Ravi'),(3,'Neha');
INSERT INTO Product VALUES (1,'Pen','Stationery',10),(2,'Book','Stationery',100),(3,'Mouse','Electronics',500),(4,'Cable','Electronics',100);
INSERT INTO Orders VALUES (1,1,'2026-01-10'),(2,2,'2026-01-15'),(3,1,'2026-02-10');
INSERT INTO Order_Item VALUES (1,1,5,10),(1,2,2,100),(2,3,1,500),(3,2,3,100);

SELECT c.name,COALESCE(SUM(i.quantity*i.unit_price),0) AS total FROM Customer c LEFT JOIN Orders o ON o.customer_id=c.id LEFT JOIN Order_Item i ON i.order_id=o.id GROUP BY c.id,c.name;

SELECT * FROM Product p WHERE NOT EXISTS (SELECT 1 FROM Order_Item i WHERE i.product_id=p.id);

SELECT order_id,SUM(quantity*unit_price) AS total FROM Order_Item GROUP BY order_id ORDER BY total DESC LIMIT 1;
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS month,SUM(i.quantity*i.unit_price) AS revenue FROM Orders o JOIN Order_Item i ON i.order_id=o.id GROUP BY month;
SELECT p.category,SUM(i.quantity*i.unit_price) AS sales FROM Product p JOIN Order_Item i ON p.id=i.product_id GROUP BY p.category HAVING SUM(i.quantity*i.unit_price)>0;

WITH totals AS (SELECT c.id,c.name,COALESCE(SUM(i.quantity*i.unit_price),0) AS total FROM Customer c LEFT JOIN Orders o ON o.customer_id=c.id LEFT JOIN Order_Item i ON i.order_id=o.id GROUP BY c.id,c.name) SELECT * FROM totals WHERE total>(SELECT AVG(total) FROM totals);
