select
    platform_id,
    trim(platform_name) as platform_name
from {{ source('raw', 'platforms') }}
