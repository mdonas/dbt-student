with RAW_HOSTS as (
    select * from {{source ('airbnb','hosts')}}
)

SELECT 
    id as HOST_ID,
    name  AS HOST_NAME,
    IS_SUPERHOST,
    CREATED_AT,
    UPDATED_AT
    FROM RAW_HOSTS