-- Analysis 

-- 1) Total number of customers 

select 
	count(*) as Total_Customers
from customers;

-- 2) Total numbers of product 

select 
	count(product_id) as TotalProduct 
from products;

-- 3) Count Total no of orders

select 
	count(*) as TotalOrders
from sales; 

-- 4) Find distinct countries of customers

select distinct
	country
from customers;

-- 5) Find distinct product categories

select distinct
	category
from products;

-- 6) Show first 10 rows from each table

select * from customers limit 10;
select * from products limit 10;
select * from sales limit 10;

-- 7) Count male vs female customers

select 
	gender,
    count(*) as TotalCount 
from customers
where gender in ('Male','Female')
group by gender;

-- 8) Find earliest and latest order date

select 
	'Earliest Date' as Types_,
    min(order_date) as Date_
from sales 
union 
select 
	'Latest Date' as Types_,
    max(order_date) as Date_
from sales;

-- 9) Find products with cost > 1000

select 
	product_name,
    category,
    cost
from products 
where cost > 1000;

-- 10) Count customers by marital status

with maritial_status as 
( 
select 
	marital_status,
    count(*) as Total_Count
from customers
group by marital_status
)

select 
	*,
    concat(round((Total_Count/sum(Total_Count) over())*100,2),'','%') as percentage
from maritial_status;

-- 11) Total sales amount

select 
	sum(sales_amount) as Total_Amount
from sales;

-- 12) Total quantity sold

select 
	sum(quantity) as Total_Quantity
from sales;

-- 13) Average sales per order

select 
	round(avg(sales_amount),2) as Avg_Sales
from sales;

-- 14) Total revenue per product

select 
	p.product_name,
    sum(s.sales_amount) as Amount
from products as p 
left join sales as s 
on p.product_key = s.product_key
group by p.product_name;

-- 15) Total revenue per customer

select 
	c.customer_id,
    c.first_name,
    c.last_name,
    sum(s.sales_amount) as Amount
from customers as c 
left join sales as s 
on c.customer_key = s.customer_key 
group by c.customer_id,first_name,last_name;

-- 16) Total sales by country

select 
	c.country,
    sum(s.sales_amount) as Amount
from customers as c 
left join sales as s 
on c.customer_key = s.customer_key 
group by c.country;

-- 17) Total sales by category

select 
	p.category,
    sum(s.sales_amount) as Amount
from products as p 
inner join sales as s 
on p.product_key = s.product_key
group by p.category;

-- 18) Average product cost per category

select 
	p.category,
    round(avg(p.cost),2) as Amount
from products as p 
group by p.category;

-- 19) Monthly total sales

select * from 
(
select 
	coalesce(monthname(order_date),'NaN') as Months,
    sum(sales_amount) as Amount
from sales
group by Months
)as t
order by FIELD(Months,
               'January','February','March','April','May','June',
               'July','August','September','October','November','December','NaN');

-- 20) Yearly total sales

select * from
(
select 
	year(order_date) as years,
    sum(sales_amount) as Amount 
from sales
group by years
) as t
order by years;

-- 21) Show customer full name with their orders

select distinct  
	concat(first_name,'',last_name) as FullName,
    s.order_number
from customers as c 
inner join sales as s 
on c.customer_key = s.customer_key;

-- 22) Show product name with sales details

select 
	p.product_name,
	s.order_date,
    s.shipping_date,
    s.sales_amount,
    s.quantity,
    s.price
from products as p
inner join sales as s 
on p.product_key = s.product_key;

-- 23) Total orders per customer

select 
	c.first_name,
    c.last_name,
    count(*) as Orders
from sales as s
left join customers as c
on c.customer_key = s.customer_key
group by c.customer_id,c.first_name,c.last_name;

-- 24) Total sales per product name

select 
	p.product_name,
    sum(s.sales_amount) as Amount
from products as p
left join sales as s
on p.product_key = s.product_key
group by p.product_name;

-- 25) List customers who never ordered anything

select 
	c.first_name,
    c.last_name
from customers as c 
left join sales as s 
on c.customer_key = s.customer_key
where s.customer_key is null;

-- 26) Find top 5 customers by sales

select 
	c.customer_id,
    c.first_name,
    c.last_name,
    sum(s.sales_amount) as Amount
from customers as c 
left join sales as s 
on c.customer_key = s.customer_key
group by c.customer_id,
    c.first_name,
    c.last_name
order by Amount desc 
limit 5;

-- 27) Find top 5 products by revenue

select 
	p.product_name,
    p.category,
    sum(sales_amount) as Amount
from products as p 
left join sales as s 
on p.product_key = s.product_key
group by p.product_name,p.category
order by Amount desc
limit 5;

-- 28) Show category-wise sales

select 
	p.category,
    sum(sales_amount) as Sales
from sales as s 
inner join products as p 
on s.product_key = p.product_key
group by p.category;

-- 29) Show subcategory-wise sales

select 
	p.category,
    p.subcategory,
    sum(sales_amount) as Sales
from sales as s 
inner join products as p 
on s.product_key = p.product_key
group by p.category,p.subcategory
order by p.category,p.subcategory;

-- 30) Find most popular product (by quantity)

select * 
from 
(
select 
	p.product_name,
    p.category,
    p.subcategory,
    sum(s.quantity) as Quantity
from sales as s 
inner join products as p 
on s.product_key = p.product_key
group by p.product_name,p.category,p.subcategory
)as t
order by Quantity desc 
limit 1;

-- 31) Find repeat customers (more than 1 order)

select 
	concat(c.first_name,' ',c.last_name) as FullName,
    count(*) as Total_Orders
from customers as c
inner join sales as s
on c.customer_key = s.customer_key
group by customer_id,first_name,last_name
having Total_Orders > 1;

-- 32) Calculate customer lifetime value (CLV)

select 
	c.customer_id,
    c.first_name,
    c.last_name,
    sum(s.sales_amount) as Amount,
    row_number() over(order by sum(s.sales_amount) desc) as Ranking
from customers as c 
left join sales as s 
on c.customer_key = s.customer_key 
group by c.customer_id,first_name,last_name;

-- 33) Find average order value (AOV)

select 
	c.customer_id,
    c.first_name,
    c.last_name,
    sum(s.sales_amount)/count(*) as Amount,
    row_number() over(order by sum(s.sales_amount)/count(*)  desc) as Ranking
from customers as c 
left join sales as s 
on c.customer_key = s.customer_key 
group by c.customer_id,first_name,last_name;
 
-- 34) Identify slow-moving products (low quantity)

select 
	p.product_name,
    p.category,
    sum(s.quantity) as Quantity
from products as p 
left join sales as s 
on p.product_key = s.product_key
group by p.product_name,p.category
having Quantity > 0
order by Quantity asc;

-- 35) Find high revenue but low quantity products

select 
	p.product_name,
    p.category,
    sum(s.sales_amount) as Revenue,
    sum(s.quantity) as Quantity
from products as p 
inner join sales as s 
on p.product_key = s.product_key
group by p.product_name,p.category
order by Revenue desc,Quantity asc;

-- 36) Find top country by revenue

select 
	c.country,
    sum(s.sales_amount) as Revenue
from customers as c 
inner join sales as s 
on c.customer_key = s.customer_key
group by c.country 
order by Revenue desc
limit 1;

-- 37) Find customers who purchased multiple product categories

select 
	c.customer_id,
    c.first_name,
    c.last_name,
    count(distinct p.category) as CategoryCount
from sales as s 
inner join customers as c 
on s.customer_key = c.customer_key
inner join products as p 
on s.product_key = p.product_key
group by c.customer_id , c.first_name , c.last_name
having CategoryCount > 1;

-- 38) Calculate revenue contribution % per category

with revenue_contribution as 
(
select 
	p.category,
    sum(s.sales_amount) as Revenue
from products as p 
inner join sales as s 
on p.product_key = s.product_key
group by p.category
)

select
	category,
    Revenue,
    concat(round((Revenue/sum(Revenue) over()) * 100,2),'','%') as Percentage
from revenue_contribution;

-- 39) Use window function to rank customers by sales

select 
	c.customer_id,
    c.first_name,
    c.last_name,
    sum(s.sales_amount) as Spending,
    dense_rank() over(order by sum(s.sales_amount) desc) as Ranking
from customers as c 
inner join sales as s 
on c.customer_key = s.customer_key
group by c.customer_id,c.first_name,c.last_name;

-- 40) Rank products within each category

select 
	p.product_name,
    p.category,
    sum(s.sales_amount) as Revenue,
    dense_rank() over(partition by p.category order by sum(s.sales_amount) desc) as Ranking
from products as p 
inner join sales as s 
on p.product_key = s.product_key
group by p.product_name,p.category;

-- 41) Running total of sales over time

select 
	month(order_date) as Months,
    sum(sales_amount) as Amount,
    sum(sum(sales_amount)) over(order by month(order_date)) as Running_Total
from sales
where month(order_date) > 0
group by month(order_date);

-- 42) Find top 3 products per category

select * 
from 
(
select 
	p.product_name,
	p.category,
    sum(s.sales_amount) as Spending,
    dense_rank() over(partition by p.category order by sum(s.sales_amount) desc) as Ranking
from products as p 
inner join sales as s 
on p.product_key = s.product_key
group by p.product_name,p.category
)as t
where Ranking <= 3;

-- 43) Segment customers (High / Medium / Low spenders)

select 
	customer_id,
    first_name,
    last_name,
    Amount,
    case 
    when Amount >= 8000 then 'High'
    when Amount >= 5000 and Amount < 8000 then 'Medium'
    when Amount > 1000 and Amount < 5000 then 'Low'
    else 'Poor'
    end as SpendingPower
from 
(
select 
	c.customer_id,
    c.first_name,
    c.last_name,
    sum(s.sales_amount) as Amount
from customers as c 
inner join sales as s 
on c.customer_key = s.customer_key
group by c.customer_id,c.first_name,c.last_name
)as t;

-- 44) Which category drives most revenue?

select 
	p.category,
    sum(s.sales_amount) as Revenue
from sales as s 
inner join products as p 
on s.product_key = p.product_key
group by p.category
order by Revenue desc
limit 1;

-- 45) What is peak sales season?

select 
	month(order_date) as Months,
    sum(sales_amount) as Amount
from sales
where month(order_date) > 0
group by month(order_date)
order by Amount desc
limit 1;

-- 46) Are male or female customers spending more?

select
	c.gender,
	sum(s.sales_amount) as Total_Spending
from customers as c 
inner join sales as s 
on c.customer_key = s.customer_key
group by c.gender
order by Total_Spending desc;
 
-- 47) Does marital status affect spending behavior?

select 
	c.marital_status,
    sum(s.sales_amount) as Spendings
from customers as c 
inner join sales as s 
on c.customer_key = s.customer_key
group by c.marital_status;

-- 48) What is average delivery time (shipping_date - order_date)?

select 
	concat(avg(datediff(shipping_date,order_date)),' ','Days') as AvgTime
from sales;
