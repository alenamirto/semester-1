select driver_id, count(*) as amount_of_orders from orders 
where status = 'delivered'
group by driver_id
order by count(*) desc;
-- driver id 17 has  delivered the most orders