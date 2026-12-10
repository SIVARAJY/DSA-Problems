# Write your MySQL query statement below

select * from (select 
    e1.employee_id,
    case
    when e2.cnt>1 and e1.primary_flag='Y' then department_id
    when e2.cnt=1 then department_id
    end as department_id
from Employee e1 join (select employee_id,
count(*) as cnt
from
Employee
group by employee_id
) as e2
on e1.employee_id=e2.employee_id) as sub where department_id IS NOT NULL