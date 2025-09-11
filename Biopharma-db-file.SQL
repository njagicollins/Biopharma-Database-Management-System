CREATE DATABASE pharma_db;

CREATE SCHEMA inventory;

CREATE TABLE IF NOT EXISTS inventory.medicine_infor(
medicine_id SERIAL PRIMARY KEY,
name VARCHAR (50),
category VARCHAR (50),
price FLOAT,
stock_quantity FLOAT);

CREATE TABLE IF NOT EXISTS inventory.suppliers_info(
supplier_id SERIAL PRIMARY KEY,
name VARCHAR (50),
contact_number VARCHAR (10),
address VARCHAR (100));


CREATE SCHEMA sales;

CREATE TABLE IF NOT EXISTS sales.customers_info(
customer_id SERIAL PRIMARY KEY,
first_name VARCHAR (50),
last_name VARCHAR (50),
address VARCHAR (100));

CREATE TABLE IF NOT EXISTS sales.orders(
order_id SERIAL PRIMARY KEY,
customer_id SERIAL REFERENCES sales.customers_info(customer_id),
order_date DATE);

CREATE TABLE IF NOT EXISTS sales.order_items(
order_item_id SERIAL PRIMARY KEY,
order_id SERIAL REFERENCES sales.orders(order_id),
medicine_id SERIAL REFERENCES inventory.medicine_infor(medicine_id),
quantity FLOAT,
total_price FLOAT);

INSERT INTO inventory.medicine_infor(name, category, price, stock_quantity)
VALUES 
('Oxycontin', 'Opioid analgesic', 10.00, 30),
('Pantoprazole', 'PPI', 5.10, 15),
('Prednisone','Corticosteroid', 50, 60),
('Plavix', 'Antiplatelet', 50.10, 30),
('Simvastatin', 'Statin', 4.99, 12),
('Tramadol', 'Opioid', 50, 25),
('Wellbutrin', 'Antidepressant', 20.50, 20),
('Lyrica', 'Anticonvulsant', 200, 30),
('Victoza', 'GLP-1', 100, 25),
('Zolpidem', 'Sedative', 10.99, 30);
SELECT * FROM inventory.medicine_infor;


INSERT INTO inventory.suppliers_info (name, contact_number, address)
VALUES
('Moderna', 921456789, '350 Nairobi KE'),
('BMS', 254725004, '15 kiln lowell'),
('Norvatis', 235631246, '27 alps Boston');
SELECT * FROM inventory.suppliers_info;


INSERT INTO sales.customers_info(first_name, last_name, address)
VALUES
('Collins', 'Njagi', '38 highland street'),
('Ednah', 'Mwango', '23 Ruiru St'),
('Sharon', 'Jeb', '25 main St'),
('Brian', 'King', '250 parkers Rd'),
('Sisko', 'Ben', '01 Old Trafford'),
('Sylvia', 'Rentas', '12 Juja Rd'),
('Black', 'Smart', '02 Joseph St');
SELECT * FROM sales.customers_info;


INSERT INTO sales.orders(customer_id, order_date)
VALUES
(1, '11 FEB 25'),
(2, '11 FEB 25'),
(3, '13 MAR 25'),
(4, '14 MAY 25'),
(5, '19 MAY 25'),
(6, '26 JUN 25'),
(7, '17 JUL 25');
SELECT * FROM sales.orders;

INSERT INTO sales.order_items(order_id, medicine_id, quantity, total_price)
VALUES
(1, 1, 30, 300),
(2, 3, 60, 3000),
(3, 4, 30, 1503),
(4, 2, 15, 76.50),
(5, 10, 30, 329.7),
(6, 7, 20, 410),
(7, 9, 25, 2500),
(5, 8, 30, 6000);
SELECT * FROM sales.order_items;
