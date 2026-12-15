with raw_listings as (
    select * from  {{source ('airbnb','listings')}}

)

SELECT 
    ID AS LISTING_ID,
    NAME AS LISTING_NAME,
    LISTING_URL,
    ROOM_TYPE,
    MINIMUM_NIGHTS,
    HOST_ID,
    price as price_str,
    created_at,
    updated_at
FROM RAW_LISTINGS