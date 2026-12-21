/* Write your T-SQL query statement below */
select unique_id , name
from EmployeeUNI Eu
right join Employees E on Eu.id = E.id