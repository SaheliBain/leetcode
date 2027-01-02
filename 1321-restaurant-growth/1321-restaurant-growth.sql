# Write your MySQL query statement below
Select visited_on,

(Select sum(amount) from Customer where visited_on between date_sub(c1.visited_on, interval 6 day) and c1.visited_on) amount,
 round((Select sum(amount) from Customer where visited_on between date_sub(c1.visited_on, interval 6 day) and c1.visited_on)/7,2) as average_amount

 from Customer c1 where visited_on>=
(Select date_add(min(visited_on), interval 6 day) from Customer) group by visited_on;