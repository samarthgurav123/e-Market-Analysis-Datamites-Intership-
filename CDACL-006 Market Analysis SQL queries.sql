Select a.aisle,count(p.product_name) as product_count from project_orders.products as p
join project_orders.aisles as a 
on a.aisle_id = p.aisle_id
group by a.aisle
order by product_count desc;

select count(department_id) from project_orders.departments;

select d.department, count(p.product_id) as product_count 
from project_orders.products as p
join project_orders.departments as d
on d.department_id = p.department_id
group by d.department
order by product_count desc;

select p.product_name, count(o.reordered) as reorder_count
from project_orders.order_products_train as o 
join project_orders.products as p 
on o.product_id=p.product_id
group by p.product_name
order by reorder_count desc
limit 10;

select distinct count(User_id) from project_orders.orders;

select avg(days_since_prior_order) from project_orders.orders;

select order_hour_of_day,count(order_hour_of_day) as peak_hour from project_orders.orders
group by order_hour_of_day
order by peak_hour desc;

select order_dow,count(order_id) as no_of_orders from project_orders.orders
group by order_dow
order by no_of_orders desc
limit 1;

select p.product_name,count(o.order_id) order_count
from project_orders.order_products_train as o 
join project_orders.products as p
on p.product_id=o.product_id
group by product_name 
order by order_count desc
limit 10;

select d.department, count(o.user_id) as users_count 
from project_orders.departments as d
join project_orders.products as p 
on d.department_id=p.department_id
join project_orders.order_products_train as op
on op.product_id=p.product_id
join project_orders.orders as o
on o.order_id = op.order_id
group by d.department
order by users_count desc;

select avg(add_to_cart_order) from project_orders.order_products_train;

select avg(product_count) as avg_product_count
from( 
select order_id, count(product_id) as product_count from project_orders.order_products_train
group by order_id 
) t;

select sum(op.reordered) as reorder,p.product_name,d.department
from project_orders.order_products_train as op
join project_orders.products as p 
on p.product_id=op.product_id
join project_orders.departments as d 
on d.department_id=p.department_id
group by p.product_name,d.department
order by reorder desc;

select count(reorder) 
from (select sum(op.reordered) as reorder,p.product_name,d.department
from project_orders.order_products_train as op
join project_orders.products as p 
on p.product_id=op.product_id
join project_orders.departments as d 
on d.department_id=p.department_id
group by p.product_name,d.department ) t 
where reorder > 1 ;

select order_id,avg(add_to_cart_order) as avg_add,count(product_id) as product
from project_orders.order_products_train
group by order_id
order by product desc;

select order_hour_of_day, avg(order_id) as total_order from project_orders.orders
group by order_hour_of_day
order by order_hour_of_day asc;

select count(order_id) as order_count,total_product
from 
(select o.order_id,count(p.product_id) as total_product from project_orders.order_products_train as o
join project_orders.products as p
on o.product_id=p.product_id
group by o.order_id)t
order by total_product desc;

select a.aisle, avg(o.reordered) as avg_reorder from project_orders.order_products_train as o
join project_orders.products as p
on o.product_id=p.product_id
join project_orders.aisles as a 
on a.aisle_id = p.aisle_id
group by a.aisle
order by avg_reorder desc ;

select avg(order_id) as total_orders,order_dow from project_orders.orders
group by order_dow 
order by total_orders;

select count(order_id) total_orders,user_id from project_orders.orders
group by user_id 
order by total_orders desc
limit 10;

select a.aisle,d.department,count(p.product_id) as total_products 
from project_orders.products as p
join project_orders.aisles as a
on a.aisle_id=p.aisle_id
join project_orders.departments as d
on d.department_id=p.department_id 
group by a.aisle, d.department
order by total_products desc;



