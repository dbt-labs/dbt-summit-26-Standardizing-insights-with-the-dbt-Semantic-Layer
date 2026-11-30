select
    region_id,
    name as region_name,
    comment as region_comment
from {{ ref('stg_tpch__regions') }}
