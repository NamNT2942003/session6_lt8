DROP SCHEMA IF EXISTS lt7 CASCADE;
CREATE SCHEMA lt7;
SET search_path TO lt7;



CREATE TABLE Customer (
                          id SERIAL PRIMARY KEY,
                          name VARCHAR(100)
);

CREATE TABLE Orders (
                        id SERIAL PRIMARY KEY,
                        customer_id INT REFERENCES Customer(id),
                        order_date DATE,
                        total_amount NUMERIC(10,2)
);

INSERT INTO Customer (name)
VALUES
    ('Nguyễn Văn An'),
    ('Trần Thị Bình'),
    ('Lê Hoàng Cường');

INSERT INTO Orders (customer_id, order_date, total_amount)
VALUES
    (1, '2025-11-01', 250.00),
    (2, '2025-11-03', 89.50),
    (1, '2025-11-05', 120.00),
    (3, '2025-11-06', 450.75),
    (2, '2025-11-08', 30.00);

SELECT c.name, sum(o.total_amount) as tong_tien FROM Customer c join Orders O on c.id = O.customer_id
GROUP BY c.name
ORDER BY tong_tien DESC;

SELECT c.name, sum(o.total_amount) as tong_tien FROM Customer c join Orders O on c.id = O.customer_id
GROUP BY c.id
HAVING sum(o.total_amount) = (SELECT max(a.tong_tien) FROM Customer c1
join
(SELECT c.id, sum(o.total_amount) as tong_tien FROM Customer c join Orders O on c.id = O.customer_id
GROUP BY c.id) a on c1.id = a.id);

SELECT * FROM Customer c left join Orders O on c.id = O.customer_id
WHERE o.id IS NULL ;


SELECT c.name, sum(o.total_amount) as tong_tien FROM Customer c join Orders O on c.id = O.customer_id
GROUP BY c.id
HAVING sum(o.total_amount) >
(SELECT avg(a.tong_tien) FROM Customer c1
join
(SELECT c.id, sum (o.total_amount) as tong_tien FROM Customer c join Orders O on c.id = O.customer_id
GROUP BY c.id) a on c1.id = a.id)