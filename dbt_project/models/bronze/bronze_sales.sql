{{ config(materialized='view') }}      -- block level config 


SELECT
    *
FROM 
    {{source('source','fact_sales')}}