-- Loading the Data 
SET sql_mode = '';

LOAD DATA INFILE 'C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\flat-files\\dim_customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(customer_key,customer_id,customer_number,first_name,last_name,country,marital_status,gender,birthdate,create_date);

LOAD DATA INFILE 'C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\flat-files\\dim_products.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(product_key,product_id,product_number,product_name,category_id,category,subcategory,maintenance,cost,product_line,start_date);

LOAD DATA INFILE 'C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\flat-files\\fact_sales.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(order_number,product_key,customer_key,order_date,shipping_date,due_date,sales_amount,quantity,price);

select * from products;
select * from customers;
select * from sales;

-- Data Cleaning 

-- A) Null Values Check 

select * from customers
where (customer_id is null);
# No customer id is null 

select * from products
where product_id is null or product_name is null;
# No Null values 

-- B) Duplicate value's Check 

select product_key,count(*) as Count from products
group by product_key
having count(*) > 1;

select customer_key,count(*) as Count from customers
group by customer_key
having count(*) > 1;

# No Duplicate Values 

-- C) Checking inconsistent values 

select distinct gender from customers;

select * from customers
where gender = '';

SET SQL_SAFE_UPDATES = 0;

ALTER TABLE customers 
MODIFY COLUMN gender ENUM('Male', 'Female', 'NA');

update customers 
set gender = 'NA'
where gender = '';

-- D) check invalid dates 

select order_date,shipping_date from sales 
where order_date > shipping_date;
# No Invalid dates 

-- E) Checking negative values 

select * from sales where sales_amount < 0;
select * from sales where quantity <= 0;

# No Negative values 

