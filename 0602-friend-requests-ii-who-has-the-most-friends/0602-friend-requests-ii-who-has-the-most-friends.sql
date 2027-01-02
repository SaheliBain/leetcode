# Write your MySQL query statement below

Select q1.id, count(q1.id) as num from (
Select requester_id as id from RequestAccepted
union all 
select accepter_id as id from RequestAccepted ) q1 group by q1.id order by count(q1.id) desc limit 1;