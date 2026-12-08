# Write your MySQL query statement below


SELECT a.reports_to as employee_id, b.name , count(*) as reports_count,
round(avg(a.age),0) as average_age
FROM Employees AS a
JOIN Employees AS b
  ON a.reports_to = b.employee_id
group by employee_id 
order by employee_id ;
