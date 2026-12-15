with raw_reviews as (
    select * from  {{source ('airbnb','reviews')}}

)

SELECT 
    LISTING_ID,
    date  AS review_date,
    reviewer_name,
    comments as review_text,
    sentiment as review_sentiment
    FROM raw_reviews