# Write your MySQL query statement below
(Select q1.name as results from(
Select u.user_id,u.name,count(mr.movie_id) total from Users u join MovieRating mr 
on u.user_id=mr.user_id group by u.user_id) q1
order by q1.total desc, q1.name  limit 1)
union all
(Select q2.title as results from(
Select mr.movie_id,m.title, avg(mr.rating) as average from MovieRating mr join Movies m on mr.movie_id=m.movie_id where 
date_format(mr.created_at,'%Y-%m')="2020-02" group by mr.movie_id) q2 order by q2.average desc, q2.title limit 1 );