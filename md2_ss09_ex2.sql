CREATE TABLE customers(
customer_id INT PRIMARY KEY AUTO_INCREMENT,
customer_name VARCHAR(50) NOT NULL,
email VARCHAR(100) NOT NULL,
phone VARCHAR(50) NOT NULL,
address VARCHAR(255) NOT NULL
);
CREATE UNIQUE INDEX idx_customers_email 
ON customers(email);
CREATE INDEX idx_customers_phone
ON customers(phone);

INSERT INTO customers (customer_name, email, phone, address)
VALUES
    ('Nguyen Van A', 'a.nguyen@example.com',  '0901234567', '123 Le Loi, Q1, HCM'),
    ('Tran Thi B',   'b.tran@example.com',    '0912345678', '45 Hai Ba Trung, Q3, HCM'),
    ('Le Van C',     'c.le@example.com',      '0987654321', '12 Nguyen Hue, Q1, HCM'),
    ('Pham Thi D',   'd.pham@example.com',    '0933112233', '89 Tran Phu, Da Nang'),
    ('Hoang Van E',  'e.hoang@example.com',   '0944556677', '56 Ly Thuong Kiet, Ha Noi'),
    ('Vo Thi F',     'f.vo@example.com',      '0977990011', '7 Tran Hung Dao, Ha Noi'),
    ('Do Van G',     'g.do@example.com',      '0908889990', '101 Phan Chu Trinh, Da Nang'),
    ('Bui Thi H',    'h.bui@example.com',     '0911223344', '22 Nguyen Trai, HCM'),
    ('Phan Van I',   'i.phan@example.com',    '0933557799', '35 Cach Mang Thang 8, HCM'),
    ('Dang Thi K',   'k.dang@example.com',    '0988111222', '78 Dien Bien Phu, Ha Noi');
CREATE VIEW  view_customer_contact AS
SELECT 
customer_id,
customer_name,
email,
phone
FROM customers;   
SELECT * FROM view_customer_contact;
