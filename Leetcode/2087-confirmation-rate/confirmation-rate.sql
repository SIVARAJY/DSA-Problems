select 
    s.user_id,
    COALESCE(m.confirmation_rate, 0) AS confirmation_rate
from
    Signups s left join (select c1.user_id, round(c2.cnt/count(c1.user_id),2) as confirmation_rate from Confirmations c1 join (select user_id, count(*) as cnt from Confirmations where action = 'confirmed' group by user_id) as c2 on c1.user_id = c2.user_id group by c1.user_id) as m
on
    s.user_id=m.user_id