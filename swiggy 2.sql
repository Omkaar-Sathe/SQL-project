create database swiggy;
use swiggy;

select * from swiggy;

-- greater than
select * from swiggy where price >1000 ;
select * from swiggy where delivery_time > 70;

-- less than 
select * from swiggy where total_ratings < 50;
select * from swiggy where avg_ratings < 4;

-- between
select * from swiggy where price between 500 and 1000;
select * from swiggy where price between 1000 and 1500 order by city desc ;

-- count avg sum
select count(price) as total_price from swiggy;
select avg(price) as avg_price from swiggy;
select sum(price) as sum_price from swiggy;

-- group by
select sum(price),city from swiggy group by city order by city desc;
select count(id),restaurant from swiggy group by restaurant;

-- ratings
select avg_ratings,restaurant from swiggy order by avg_ratings desc;

-- restaurants from pune
select restaurant,city from swiggy where city='pune';

-- delivery time in area 
select area ,avg(delivery_time) as delivery_time from swiggy group by area;
select area,max(delivery_time) from swiggy group by area;

-- count restaurant in each city
select city,count(*) from swiggy group by city;
select food_type ,count(restaurant)as food from swiggy group by food_type;

-- reataurant with perticular food
select restaurant , food_type from swiggy where food_type like '%chinese%';
select restaurant,food_type from swiggy where food_type like "%north indian%";

-- address
select count(*),address from swiggy group by address;

-- perticular city
select id, city from swiggy where city='mumbai' order by id desc;

-- min and max
select min(avg_ratings) from swiggy;
select max(avg_ratings) from swiggy;
 
-- in clause
select * from swiggy where city in ('bangalore','ahemdabad');
select * from  swiggy where delivery_time in (30,20);



