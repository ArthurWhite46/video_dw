select
    release_id,
    na_sales as na_sales_million,
    eu_sales as eu_sales_million,
    jp_sales as jp_sales_million,
    other_sales as other_sales_million,
    global_sales as global_sales_million
from {{ source('raw', 'sales') }}
