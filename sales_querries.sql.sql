--create database
create database sale;

drop table customer;
drop table product;

--table create
create table customer(
customer_id varchar(50),
customer_zip_code_prefix int,
customer_city varchar(50),
customer_state varchar(50)
)


--orderitem table
create table orderitem(
order_id varchar(50) primary key,
product_id varchar (50),
seller_id varchar(50),
price int,
shipping_charges int
)

alter table orderitem
alter column price type float;

alter table orderitem
alter column shipping_charges  type float;

alter table customer 
add primary key (customer_id);

select * from orderitem;

--order table
create table orders(
order_id varchar (50),
customer_id varchar(50),
order_purchase_date date,
order_approved_at date

)

select * from orders


--payment table
create table payment(
order_id varchar(50),
payment_sequential int,
payment_type varchar(50),
payment_installments int,
payment_value float
)

--product table
create table product(
product_id	varchar(50) primary key,
product_category_name varchar(50),
product_weight_g float,
product_length_cm int,
product_height_cm int,
product_width_cm int
)

--foreign key
alter table orderitem
add constraint fk_product
foreign key(product_id)
references product(product_id);


alter table orders
add constraint fk_orderid
foreign key(order_id)
references orderitem(order_id)


alter table orders
add constraint fk_orders
foreign key(customer_id)
references customer(customer_id)


alter table payment
add constraint fk_payment
foreign key(order_id)
references orderitem(order_id)



--duplicate records check from customer table
select * from customer;
select customer_id,count(*) from customer
group by customer_id
having count(*)>1;


--check blank values from product
select * from product;

select * from product where product_category_name=' ';


--check negative values check from order
select * from orderitem where price<0;


--max,min,sum,avg price
select max(price) as max_price,
 min(price) as min_price,
 sum(price) as total_price,
 avg(price) as avg_price
 from orderitem;



--orderitem whose product is not in product table
 select oi.product_id
 from orderitem oi
 left join product p
 on oi.product_id=p.product_id
 where p.product_id is null



--running total
select *,sum(price)  over (order by order_id) as running_total from orderitem



--top 5 highest price product
select product_id,price from orderitem order by price desc
limit 5;



--customer who have not ordered
select c.customer_id
from customer c
left join orders o
on c.customer_id=o.customer_id
where o.order_id is null

--price ranked on the basis of price
select product_id,price,
dense_rank() over(order by price desc) as rnk
from orderitem;

--condition
select *,
case
when price>4000 then 'high price'
when price between 2000 and 3000 then 'medium price'
else 'low price'
end as price_detail
from orderitem

--payment mode group
select * from payment;
select p.payment_type ,sum(oi.price) as total_price
from payment p
join orderitem oi
on p.order_id=oi.order_id
group by p.payment_type;

--days taken to approve product
select order_purchase_date,
order_approved_at,
order_approved_at-order_purchase_date as approved_days
from orders


select * from orders
