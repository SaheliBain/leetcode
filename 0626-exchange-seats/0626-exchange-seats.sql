# Write your MySQL query statement below
Select
if(id<(select max(id) from seat),if(id%2=0, id-1, id+1), if(id%2=0,id-1,id)) as id, student from Seat order by id ;
