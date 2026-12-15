select 
    Department,
    Employee,
    salary 
from (
    select 
        d.name as Department,
        e.name as Employee,
        e.salary,
        DENSE_RANK() OVER(
            PARTITION BY e.departmentId 
            order by salary DESC) as rnk
    from 
        Employee e 
        Join 
        Department d 
    on 
        e.departmentId = d.id) as sub1
where rnk=1