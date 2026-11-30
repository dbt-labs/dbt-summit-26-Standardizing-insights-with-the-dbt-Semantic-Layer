with regions as (

    select * from {{ ref('stg_tpch__regions') }}

)

select
    region_id,
    name as region_name,
    comment as region_comment
from regions
