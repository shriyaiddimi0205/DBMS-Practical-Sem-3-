

CREATE DATABASE inventory_audit;
USE inventory_audit;
CREATE TABLE Product (id INT PRIMARY KEY,name VARCHAR(60),stock INT CHECK(stock>=0),price DECIMAL(10,2) CHECK(price>=0));
CREATE TABLE Product_Audit (audit_id INT AUTO_INCREMENT PRIMARY KEY,product_id INT,operation_type VARCHAR(10),old_stock INT,new_stock INT,old_price DECIMAL(10,2),new_price DECIMAL(10,2),changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,db_user VARCHAR(288));
DELIMITER $$
CREATE TRIGGER product_update AFTER UPDATE ON Product FOR EACH ROW
BEGIN
 IF NOT (OLD.stock <=> NEW.stock) OR NOT (OLD.price <=> NEW.price) THEN
 INSERT INTO Product_Audit(product_id,operation_type,old_stock,new_stock,old_price,new_price,db_user) VALUES (OLD.id,'UPDATE',OLD.stock,NEW.stock,OLD.price,NEW.price,USER());
 END IF;
END$$
CREATE TRIGGER product_delete AFTER DELETE ON Product FOR EACH ROW
BEGIN
 INSERT INTO Product_Audit(product_id,operation_type,old_stock,new_stock,old_price,new_price,db_user) VALUES (OLD.id,'DELETE',OLD.stock,NULL,OLD.price,NULL,USER());
END$$
DELIMITER ;
INSERT INTO Product VALUES (1,'Book',10,100);
UPDATE Product SET stock=8,price=110 WHERE id=1;
DELETE FROM Product WHERE id=1;
SELECT * FROM Product_Audit;

CREATE ROLE IF NOT EXISTS 'inventory_admin','inventory_manager','inventory_auditor';
GRANT ALL PRIVILEGES ON inventory_audit.* TO 'inventory_admin';
GRANT SELECT,UPDATE ON inventory_audit.Product TO 'inventory_manager';
GRANT SELECT ON inventory_audit.Product_Audit TO 'inventory_auditor';

