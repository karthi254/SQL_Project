#select * From ecommerce_orders;
select customer_name,product,price from ecommerce_orders;
select * from ecommerce_orders
where region = 'south' and price > 500;
# find the Number of orders
select count(*) from ecommerce_orders;
select sum(price * quantity) as total_price from ecommerce_orders;
select avg(price) as avg_price from ecommerce_orders;
#find region wise sales revenue which region best sales
select region, sum(price * quantity) as total_revenue
from ecommerce_orders
group by region;
# find top 5 first 5 row price amoun desc its used to find the highest value
select order_id, customer_name, price
from ecommerce_orders
order by price desc
limit 5;

create table customers(
customer_name text,
email text,
city text
);

select ecommerce_orders.order_id, ecommerce_orders.customer_name, ecommerce_customers.email,ecommerce_orders.price
from ecommerce_orders
join ecommerce_customers
on ecommerce_orders.customer_name = ecommerce_customers.customer_name;

select order_id, price,
case 
    when price > 500 then 'premium'
    when price between 500 and 1000 then 'mid_range'
    else 'budget'
end as price_category
from ecommerce_orders;
#sub quarry means quarry inside quarry
select * from ecommerce_orders
where price > (
      select avg(price) from ecommerce_orders
);
#find out revenue by region how many product sold
select region, sum(quantity) as total_itemsold
from ecommerce_orders
group by region
order by total_itemsold desc;

#find month wise total revnue and revenue trend

select 
	 date_format(order_date, '%y-%m') as month,
	 sum(quantity * price) as total_revenue
from ecommerce_orders
group by month
order by month;
# get total quantity using product column
select product, sum(quantity) as total_quantity
from ecommerce_orders
group by product
order by total_quantity desc
limit 5;
# get category wise revenue
select category,
       sum(quantity * price) as revenue
from ecommerce_orders
group by category;
# revenue by city & city wise revenue
select ecommerce_customers.city,
       sum(ecommerce_orders.quantity * ecommerce_orders.price) as revenue_city
from ecommerce_orders
join ecommerce_customers
on ecommerce_orders.customer_name=ecommerce_customers.customer_name
group by city
order by revenue_city desc;






