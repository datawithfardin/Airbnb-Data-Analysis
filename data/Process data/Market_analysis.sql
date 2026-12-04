-- Neighbourhood-wise-listing
select neighbourhood_cleansed as neighbourhood,
count(*) as total_listings
from listings_clean
group by neighbourhood_cleansed
order by total_listings desc;

-- Room type distribution 
select room_type count(*) as total_listings
from 
