--1
select cuisine,count(cuisine) as quantity from restaurants 
group by cuisine;

--2
select restaurant_id,count(distinct name) as distinct_items from menu_items 
group by restaurant_id;

--3
select restaurant_id,round(avg(price),2) as avg_price from menu_items 
group by  restaurant_id;

--4
select restaurants.name,count(*) as num_menu_items from menu_items,restaurants
where menu_items.restaurant_id = restaurants.restaurant_id
group by menu_items.restaurant_id 
order by num_menu_items desc;

--5
select status,count(status) from orders 
group by status;

--6
select distinct(driver_id), count(driver_id), status from orders
where status = 'delivered'
group by driver_id;

-- 7
select restaurant_id, count(*), count(driver_id) from orders group by restaurant_id; 
-- this counts the number of unique restaurants and the number of unique drivers per restaurant

-- 8
select name, cuisine, count(*) from restaurants group by name;
-- change to group by name


