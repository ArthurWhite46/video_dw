select
    developer_id,
    trim(developer_name) as developer_name
from {{ source('raw', 'developers') }}
