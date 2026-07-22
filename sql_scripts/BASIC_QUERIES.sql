
--TABLES OVERVIEW--
select * from customers limit 10;
select * from riders limit 10;
select * from restaurants limit 10;
select * from items limit 10;
select * from  orders order by customer_id limit 10;
select * from order_items limit 10;
select * from payments limit 10;



--Q1 EACH CUSTOMER NAME,TOTAL ORDERS AND SPENDINGS

with order_price as 
( select 
	order_id,
	SUM(price_at_purchase*quantity) as price
  from order_items
  group by order_id)
select 
	c.id,
	c.name,
	SUM(op.price)
from orders o
join customers c
on
o.customer_id =c.id
join order_price op
on 
o.id = op.order_id 
where o.status != 'cancelled'
group by 
c.id,
c.name
order by c.id ;

--Q2 RESTAURANT NAME AND NUMBER OF UNIQUE CUSTOMERS
select 
	r.id,
	r.name,
	count (distinct  o.customer_id) as unique_customers
  from items i 
  join restaurants r 
  on 
  i.restaurant_id = r.id
  join order_items oi
  on 
  i.id=oi.item_id 
  join orders o 
  on 
  oi.order_id =o.id
  group by 
  r.id,
  r.name
  order by r.id
;


--Q3 RIDER NAME,DELIVERED ORDERS AND AVG DELIVERY TIME
select 
	r.id,
	r.name,
	count(o.id),
	AVG(o.delivery_time - o.order_time)
from orders o
join riders r
on r.id=o.rider_id 
where o.delivery_time  is not null 
group by 
	r.id,
	r.name
order by r.id;

;

--Q4 CATEGORY WISE TOTAL REVENUE AND TOTAL QUANTITY SOLD

select
	i.category,
	sum(oi.quantity * oi.price_at_purchase) as revenue,
	sum(oi.quantity) as total_quantity
from items i
join order_items oi
on
	i.id = oi.item_id
group by
	i.category
order by revenue desc;


--Q5 CITY WISE TOTAL REVENUE AND TOTAL ORDERS

select
	o.delivery_city,
	count(distinct o.id) as total_orders,
	sum(oi.quantity * oi.price_at_purchase) as revenue
from orders o
join order_items oi
on
	o.id = oi.order_id
where o.status = 'delivered'
group by
	o.delivery_city
order by revenue desc;



--Q6 TOP 5 CUSTOMERS BY SPENDING

select
	c.id,
	c.name,
	sum(oi.quantity * oi.price_at_purchase) as spending
from customers c
join orders o
on
	c.id = o.customer_id
join order_items oi
on
	o.id = oi.order_id
where o.status = 'delivered'
group by
	c.id,
	c.name
order by spending desc
limit 5;



--Q7 TOP 5 RESTAURANTS BY REVENUE

select
	r.id,
	r.name,
	sum(oi.quantity * oi.price_at_purchase) as revenue
from restaurants r
join items i
on
	r.id = i.restaurant_id
join order_items oi
on
	i.id = oi.item_id
join orders o
on
	oi.order_id = o.id
where o.status = 'delivered'
group by
	r.id,
	r.name
order by revenue desc
limit 5;


--Q8 RESTAURANT AVERAGE MAXIMUM MINIMUM ITEM PRICE

select
	r.id,
	r.name,
	avg(i.price) as average_price,
	max(i.price) as maximum_price,
	min(i.price) as minimum_price
from restaurants r
join items i
on
	r.id = i.restaurant_id
group by
	r.id,
	r.name
order by r.id;


--Q9 PAYMENT METHOD WISE TOTAL TRANSACTIONS AND REVENUE

select
	method,
	count(*) as total_transactions,
	sum(amount) as revenue
from payments
where status = 'paid'
group by
	method
order by revenue desc;


--Q10 CUSTOMER'S MOST ORDERED RESTAURANT

select 
	id,
	name,
	restaurant_name
from (select
	 	c.id,
		c.name,
		r.name as restaurant_name,
		count(*) as total_orders,
		row_number() OVER(partition by c.id,c.name order by count(*) ) as ranking
	 from customers c
	 join orders o
	 on
		c.id = o.customer_id
	join order_items oi
	on
		o.id = oi.order_id
	join items i
	on
		oi.item_id = i.id
	join restaurants r
	on
		i.restaurant_id = r.id
	group by
		c.id,
		c.name,
		r.name) where ranking=1;
	
--Q11 MOST EXPENSIVE ITEM OF EACH RESTAURANT

select
	r.id,
	r.name,
	i.name,
	i.price
from restaurants r
join items i
on
	r.id = i.restaurant_id
where i.price =
(
	select
		max(price)
	from items
	where restaurant_id = r.id
)
order by r.id;



--Q12 cancelled order percent

select 
	(count(*) * 100.0) / (select 
							count(*) as c
						from orders)
	as cancelled_percent
from orders o
where o.status = 'cancelled';



--Q13 RIDERS WITH AVG RATING > 4.5 AND AT LEAST 10 DELIVERIES

select
	r.id,
	r.name,
	avg(o.rider_rating) as average_rating,
	count(o.id) as total_deliveries
from riders r
join orders o
on
	r.id = o.rider_id
where
	o.status = 'delivered'
group by
	r.id,
	r.name
having
	avg(o.rider_rating) > 4.5
	and count(o.id) >= 10
order by average_rating desc;


--Q14 CITY WISE AVERAGE ORDER VALUE

select
	o.delivery_city,
	avg(p.amount) as average_order_value
from orders o
join payments p
on
	o.id = p.order_id
where
	p.status = 'paid'
group by
	o.delivery_city
order by average_order_value desc;








