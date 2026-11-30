select cuisine,count(cuisine) as quantity from restaurants group by cuisine;

select restaurant_id,count(distinct name) as distinc_items from menu_items group by restaurant_id;

select restaurant_id,round(avg(price),2) as avg_price from menu_items group by  restaurant_id;

select status,count(status) from orders group by status;

 