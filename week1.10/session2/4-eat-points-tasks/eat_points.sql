--1
select name, points_cost from rewards
where points_cost <=300
order by points_cost desc;

--2
select count(*) as created_on_nov_2026 from loyalty_accounts
where date_created like '2026-11%';