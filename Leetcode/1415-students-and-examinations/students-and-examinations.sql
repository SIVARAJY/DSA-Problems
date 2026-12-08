# Write your MySQL query statement below
select 
sub.student_id,
sub.student_name, 
sub.subject_name, 
 COALESCE(cnte.attended_exams, 0) AS attended_exams 
 from (
    select s.student_id, s.student_name,  su.subject_name from Students s ,Subjects su
    ) AS sub 
left join
    (
    select e.student_id,e.subject_name, count(*) as attended_exams from Examinations e group by student_id,subject_name
    ) as cnte
on sub.student_id = cnte.student_id 
and 
sub.subject_name=cnte.subject_name
order by student_id,subject_name


