create database project_7;
use project_7;

-- Retail Management System 

create table customers
(
customer_key int,
customer_id int,
customer_number varchar(30),
first_name varchar(30),
last_name varchar(30),
country varchar(30),
marital_status varchar(25),
gender enum('Male','Female'),
birthdate date,
create_date date
);

create table products 
(
product_key int,
product_id int,
product_number varchar(30),
product_name varchar(50),
category_id varchar(50),
category varchar(50),
subcategory varchar(50),
maintenance varchar(30),
cost int,
product_line varchar(50),
start_date date
);

create table sales
(
order_number varchar(30),
product_key int,
customer_key int,
order_date date,
shipping_date date,
due_date date,
sales_amount int,
quantity int,
price int
);

-- 1. Customers: Set customer_key as Primary Key
ALTER TABLE customers 
ADD PRIMARY KEY (customer_key);

-- 2. Products: Set product_key as Primary Key
ALTER TABLE products 
ADD PRIMARY KEY (product_key);

-- 3. Sales: Link them all together

-- This makes customer_key and product_key Foreign Keys automatically
ALTER TABLE sales 
ADD CONSTRAINT fk_sales_customer FOREIGN KEY (customer_key) REFERENCES customers(customer_key),
ADD CONSTRAINT fk_sales_product FOREIGN KEY (product_key) REFERENCES products(product_key);
