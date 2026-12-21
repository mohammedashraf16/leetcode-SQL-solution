/* Write your T-SQL query statement below */
select p.product_id,round(isnull(cast(sum(p.price * u.units)as float)/nullif(sum(u.units),0),0),2)as average_price
from Prices p
left join UnitsSold u on p.product_id=u.product_id and u.purchase_date between p.start_date and p.end_date
group by p.product_id