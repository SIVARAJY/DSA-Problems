SELECT 
    day, 
    COUNT(day) AS active_users
FROM (
    SELECT activity_date AS day 
    FROM Activity 
    GROUP BY user_id, activity_date
) AS sub
where day>'2019-06-27' and day<'2019-07-28'
GROUP BY day ;
