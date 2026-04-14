


select Brand , avg(price) as Avg_price 

from car_price_dataset 
group by Brand 
order by Avg_price  desc ;

select Brand , Model_year , Horsepower
from car_price_dataset 
order by Horsepower  desc limit 5 ;


select Brand ,Model_year , price 
from car_price_dataset 
where Price > ( select avg(Price)  from car_price_dataset ) 
order by  Price desc ;

select (count(*) / (select count(*) from car_price_dataset ) ) as precentage 
from car_price_dataset
where 
Price > ( select avg(Price)  from car_price_dataset ) ;

