# Write your MySQL query statement below
select person_name from (select person_name,sum(weight) over(order by turn) as rnk from queue) t where rnk<=1000 order by rnk desc limit 1