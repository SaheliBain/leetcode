# Write your MySQL query statement below
SELECT r.contest_id,
 round((count(r.user_id)/(Select count(user_id) from Users)*100),2) AS percentage FROM Register r GROUP BY r.contest_id
order by percentage desc, r.contest_id;