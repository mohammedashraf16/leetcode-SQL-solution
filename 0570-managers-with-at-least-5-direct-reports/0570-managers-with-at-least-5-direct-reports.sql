/* Write your T-SQL query statement below */
select e.name
from Employee e
join Employee es on e.id = es.managerId
group by e.name,e.id
having count(es.id) >= 5