-- email 2
select order_id, customer_id 
from orders
where order_id not in (
    select order_id from reviews
);

-- email 3
select customer_id
from customers
where customer_id not in(
    select customer_id from loyalty_accounts
);

-- email 4
--select restaurant_id, count(restaurant_id) from orders
--group by restaurant_id
--order by count(restaurant_id) desc;

