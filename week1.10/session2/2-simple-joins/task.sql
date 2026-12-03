-- How many loyalty account holders are there in each tier? Show the tier and the count.
select tier,count(tier) as count from loyalty_accounts 
group by tier;

-- Show each order's ID next to the name of the restaurant it came from.
select r.name as restaurant_id, o.order_id
from orders o join restaurants r
on o.restaurant_id = r.restaurant_id
limit 50;

-- Show each menu item's name next to its restaurant's name.
select mi.name as menu_item_name, r.name as restaurant_name
from menu_items mi join restaurants r  
on mi.restaurant_id = r.restaurant_id
limit 50;

-- Show each loyalty account's tier next to the customer's name.
select la.tier, c.name 
from loyalty_accounts la join customers c  
on la.customer_id = c.customer_id
limit 50;

-- List all orders from Italian restaurants, newest first.

-- Show every reward transaction with the reward's name instead of its ID.

-- How many menu items does each restaurant offer? Show the restaurant's name.

-- How many orders has each driver delivered? Show the driver's name, busiest first.
select d.name, count(*) as orders_delivered
from drivers d join orders o     
on d.driver_id = o.driver_id
group by d.name
order by orders_delivered desc;

-- Which reward has been used the most? Show its name.
select r.name as reward_used, count(*) as quantity
from rewards r join reward_transactions rt  
on r.reward_id = rt.reward_id
group by r.name
order by quantity desc;

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
--select rst.name, round(avg(rv.rating),2)
