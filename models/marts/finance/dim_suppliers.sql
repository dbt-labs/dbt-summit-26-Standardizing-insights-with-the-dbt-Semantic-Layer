with suppliers as (

    select * from {{ ref('stg_tpch__suppliers') }}

),

nations as (

    select * from {{ ref('stg_tpch__nations') }}

),

regions as (

    select * from {{ ref('dim_regions') }}

)

select
    suppliers.supplier_id,
    suppliers.supplier_name,
    suppliers.supplier_address,
    suppliers.phone_number,
    suppliers.account_balance,
    suppliers.nation_id,
    nations.name as nation_name,
    nations.region_id,
    regions.region_name,
    suppliers.comment as supplier_comment
from suppliers
left join nations
    on suppliers.nation_id = nations.nation_id
left join regions
    on nations.region_id = regions.region_id
