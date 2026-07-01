SELECT

    id,
    name,
    category,
    updateDate

FROM (

        SELECT 
            *,
            ROW_NUMBER() OVER(PARTITION BY id ORDER BY updateDate DESC) AS deduplication_id
        FROM  
            {{ source('source', 'items') }}

) A

WHERE deduplication_id = 1