select count(*) as cardinality from restaurants;
-- there r 30 restaurants

select max(price) as most_expensive from menu_items;
-- most expensive is 15.95

select min(price) as cheapest from menu_items;
-- cheapest is 3.5

select round(avg(rating),2) as avg_rating from reviews;
-- avg is 3.81

select count(*) as cardinality from menu_items where is_vegetarian = 1;
-- 144 vegetarian items

select round(sum(delivery_fee),2) as total_delivery_fees from orders;
-- total delivery fees is 3083.24

select count(*) as cardinality from orders where order_time like '2026-11%';
-- 125 orders placed in november

-- t1 q7 count(*) counts total num of rows, count(phone) counts num of rows 
-- where phone is a non-null value

select count(distinct cuisine) as distinct_cuisines from restaurants;
-- 13 distinct cuisines

