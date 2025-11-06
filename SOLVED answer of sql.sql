create database ecommerce

E-COMMERCE SQL PRACTICE
========================
use ecommerce
--- BASICS ---
1. List all customers from India.

select * from customers
where country in ('India')

2. Show all products with price greater than 100.
select * from products
where price > 100 
3. Get all orders placed after '2023-02-01'.
select * from orders
where date(order_date)> "2023-02-01"
4. Display all distinct payment methods used.
select distinct method 
 from payments ;
5. Find the total number of customers.
select count(customer_id) as total_num_customer from customers
--- AGGREGATIONS ---
6. Count total number of orders per customer.
select  customer_id ,count(customer_id) from orders
group by customer_id

7. Find the average product price per category.

select name, avg(price) as avg_price  from products
group by name
 
8. Calculate total sales amount per country.
select  c.country , o.total_amount from customers c
left join orders o 
on c.customer_id = o.customer_id
group 
(doubt how to group this )

9. Find the maximum order amount placed.

select  max(total_amount) from orders

10. Get the number of successful vs failed payments.
select status from payments
select status , count(status) as failed from payments
group by status

--- JOINS ---
11. List all orders with customer names.


12. Show product details for each order item.

select oi.order_item_id ,  p.product_id , p.name , p.category , p.price , p.stock  from order_items oi
left join products p
on oi.product_id = p.product_id

13. Get all payments with order and customer info.

select p.payment_id , p.status , o.order_id, c.customer_id , c.name as customer_name 
from payments p 
right join orders o 
on p.order_id = o.order_id 
right join customers c 
on o.customer_id = c.customer_id

select * 
from payments p 
right join orders o 
on p.order_id = o.order_id 
right join customers c 
on o.customer_id = c.customer_id

14. Find customers who bought 'Laptop'.

select c.name , p.name as products_name   from customers c 
left join orders o 
on o.customer_id = c.customer_id 
left join  order_items oi
on o.order_id = oi.order_id
left join  products p 
on p.product_id = oi.product_id
having products_name in("Laptop")

15. List customers and the products they purchased.

select c.name , p.name as products_name   from customers c 
left join orders o 
on o.customer_id = c.customer_id 
left join  order_items oi
on o.order_id = oi.order_id
left join  products p 
on p.product_id = oi.product_id

select c.name ,p.name ,p.category, p.price  from customers c
left join orders o 
on o.customer_id = c.customer_id
left join order_items oi
on oi.order_id = o.order_id
left join products p 
on p.product_id = oi.product_id

p.name
--- SUBQUERIES ---
16. Find customers who have never placed an order.
-----check----
select * from orders
where customer_id not in ( select customer_id from customers)

17. List products more expensive than the average product price.

select * from products
where price > (select avg(price) from products)

18. Get customers who spent more than the average spending of all customers.

select c.name , total_amount from customers  c 
left join orders o 
on c.customer_id = o.customer_id
where total_amount > (select avg(total_amount) from orders)

19. Find the order(s) with the highest total amount.

select * from orders 
where total_amount in (select max(total_amount) from orders)

20. List products that were never ordered.--------------(check)------ (correct)
 
select * from order_items
where product_id not in ( select product_id from products)

--- SET OPERATIONS ---
21. Get all unique IDs of people who appear as customer_id in Orders or as payment order_id in Payments.
22. Find customers who placed orders but don’t have successful payments.

--- WINDOW FUNCTIONS ---
23. Rank customers by their total spending (highest first). 
 SELECT  
    c.customer_id,
    c.name,
    SUM(o.total_amount) AS total_spent,
    RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS rank_total
FROM orders o
JOIN customers c 
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY rank_total;
 
24. Show running total of sales amount ordered by date.

SELECT order_date , sum(total_amount) as total_sales FROM ORDERS
GROUP BY order_date
order by order_date asc

25. Find the top 2 most expensive products in each category.-----------------------half

select * from products
having price in ( select max(price) from products)

select * from products
order by price desc

select  category , name ,price from products
where (category, price) in (select category, max(price) from products)
order by price desc


 select distinct category , name , max(price) as max_price from products
 group by 2
 order by max_price desc
  
  
select cateo


  SELECT
    *,
    DENSE_RANK() OVER ( ORDER BY price DESC) as rank_price
  FROM
    products


26. Show dense rank of orders by amount.
select * ,
DEnse_rank() over (order by total_amount desc) as rank_amount
from orders

--- ADVANCED ---
27. Create a view that shows customer_id, name, and total amount spent.

create view view_table_ as
SELECT c.customer_id , c.name , o.total_amount from customers c 
left join orders o 
on c.customer_id = o.customer_id
select * from view_table_

28. Write a stored procedure to insert a new order with order items.



29. Use a CTE to find customers who bought more than 3 different product categories.


30. Simulate a transaction: deduct stock when an order is placed.

