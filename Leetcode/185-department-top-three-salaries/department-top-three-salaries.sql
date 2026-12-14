select 
    d.name as Department,
    e.name as Employee,
    e.Salary
    from 
    (select departmentId, name,Salary, DENSE_RANK() OVER (PARTITION BY departmentId ORDER BY salary DESC) as rnk from Employee) as e 
    join
    Department d
    on
    e.departmentId=d.id
    where e.rnk<=3;
