-- Duplicate Listing
select id, count(*) as duplicate_count
from listings_clean
group by id 
having count(*) > 1;

-- Invailid Price?
select*from listings_clean
where price < 0;

-- Missing Neighbourhood
select count(*) as missing_neighbourhood
from listings_clean
where neighbourhood_cleansed is null 
or neighbourhood_cleansed = '';

-- Missing Room type
select count(*) as missing_room_type
from listings_clean
where room_type is null 
or room_type='';

-- Invailid Availability 
select * from listings_clean
where availability_365 < 0
or availability_365 >365;

