select 
    p.product_id,
    COALESCE(round(sum(u.Units*p.price)/sum(u.units),2), 0) AS  average_price 
from 
    Prices p 
    left join 
    UnitsSold u 
on 
    p.product_id=u.product_id 
    and 
    u.purchase_date>=p.start_date 
    and 
    u.purchase_date<=p.end_date 
group by product_id