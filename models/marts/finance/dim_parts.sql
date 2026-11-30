with parts as (

    select * from {{ ref('stg_tpch__parts') }}

)

select
    part_id,
    name as part_name,
    manufacturer,
    brand,
    type as part_type,
    size as part_size,
    container,
    retail_price,
    comment as part_comment
from parts
