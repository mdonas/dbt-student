{{
    config(
        materialized='table'
    )
}}

with src_hosts as (
    select * from {{ref('src_hosts')}}
)

SELECT 
    HOST_ID,
    COALESCE(HOST_NAME, 'Anonymous') as host_name,
    IS_SUPERHOST,
    CREATED_AT,
    UPDATED_AT
    FROM src_hosts
