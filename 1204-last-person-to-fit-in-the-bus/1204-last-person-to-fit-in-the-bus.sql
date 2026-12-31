# Write your MySQL query statement below
Select person_name from(
Select person_id , person_name , weight , turn,
sum(weight) over(order by turn) as cf
 from queue)q1 where q1.cf<=1000
 order by q1.cf desc limit 1;