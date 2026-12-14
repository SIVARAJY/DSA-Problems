# Write your MySQL query statement below
SELECT 
    id,
    count(*) as num
from 
    (select accepter_id as id from RequestAccepted
    UNION ALL
    select requester_id as id from RequestAccepted) as frd
group by 
    id
Order by
    num DESC
limit 1    