-- email 1
select r.restaurant_id, m.name
from restaurants r 
join menu_items m on r.restaurant_id  = m.restaurant_id
left join order_items o on o.item_id = m.item_id
where o.order_id is null;

-- email 2
select o.order_id, o.customer_id
from orders o 
left join reviews rv on rv.order_id = o.order_id
where rv.order_id is null
group by o.order_id;

-- email 3