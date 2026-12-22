create database blinkit_analysis ;
use blinkit_analysis ;

select * from customer_feedback ;
select * from customers ;
select * from marketing_performance ;
select * from order_items;
select * from orders ;
select * from products ;


-- Which orders did not finish with a delivery status of 'On Time', and what are their order IDs,
-- customer IDs, store IDs and order totals, ordered from most recent to oldest?

select order_id , delivery_status , customer_id , store_id , order_total , order_date
from orders 
where delivery_status != "On Time"
order by order_date desc;

-- How many customers are in each customer_segment, 
-- and what is the average avg_order_value per segment, sorted from largest segment to smallest?

select count(*) , customer_segment , round(avg(avg_order_value),2)
from customers 
group by customer_segment 
order by round(avg(avg_order_value),2) desc;

-- For each payment_method, what is the total number of orders and total order_total revenue,
--  ordered from highest revenue to lowest?

select payment_method , count(*) , sum(order_total) 
from orders 
group by payment_method 
order by sum(order_total) desc ;

/* list each order's order_id, order_date, delivery_status, and order_total 
alongside the matching customer_name, customer_segment, 
and area, ordered by most recent order?*/

select o.order_id , o.order_date , o.delivery_status , o.order_total,
c.customer_name , c.customer_segment
from orders o
inner join customers c
on o.customer_id = c.customer_id ;

/*What is the feedback count and average rating for each 
combination of feedback_category and sentiment, ordered from lowest average rating to highest? */

select count(*) , avg(rating) , feedback_category , sentiment
from customer_feedback
group by feedback_category , sentiment 
order by avg(rating);


/*Which customers have a total order_total across all their orders 
that is strictly greater than the overall average order value across all orders, 
and how many orders and how much total spend do they have? */


select c.customer_id , c.customer_name , c.customer_segment , sum(o.order_total) ,
o.order_id 
from customers c 
inner join orders o 
on c.customer_id = o.customer_id 
group by c.customer_id , c.customer_name ,c.customer_segment, o.order_id 
having sum(o.order_total) > (select avg(order_total) from orders)
order by sum(o.order_total) desc ;



select avg(order_total) from orders;

/*Which products have been ordered across at least 5 distinct orders, 
and what are their product_id, product_name, category, total order_count, 
and total units sold, ordered from most units sold to fewest? */


select p.product_id , p.product_name , p.category ,
sum(oi.quantity) , count(distinct(oi.order_id)) 
from products p 
inner join order_items oi 
on p.product_id = oi.product_id 
group by p.product_id , p.product_name , p.category 
having count(distinct(oi.order_id)) >= 5 
order by sum(oi.quantity) desc ;

/*For each product category, what is the total item revenue , total units sold,
 and its percentage share of total catalog revenue, ordered from highest revenue to lowest? */


select p.category , sum(oi.quantity), 
round(sum(oi.quantity* oi.unit_price),2) as category_revenue,
       round(
           100.0 * SUM(oi.quantity * oi.unit_price)
           / SUM(SUM(oi.quantity * oi.unit_price)) over (),
           2
       ) as revenue_share_pct
from order_items oi
inner join products p
    on oi.product_id = p.product_id
group by p.category 
order by category_revenue desc;   
       
       
 




















