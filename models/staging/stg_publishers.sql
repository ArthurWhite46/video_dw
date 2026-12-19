select
    publisher_id,
    trim(publisher_name) as publisher_name
from {{ source('raw', 'publishers') }}
