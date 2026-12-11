(select u.name as results from MovieRating m join Users u on u.user_id=m.user_id group by m.user_id order by count(*) DESC,name ASC limit 1)
UNION ALL
(select n.title as results from MovieRating y join Movies n on y.movie_id=n.movie_id where month(created_at)=2 && year(created_at)=2020 group by y.movie_id 
order by avg(rating) DESC, title ASC limit 1)