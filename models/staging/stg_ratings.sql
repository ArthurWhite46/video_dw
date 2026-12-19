select
    rating_id,
    trim(rating_code) as rating_code
from {{ source('raw', 'ratings') }}
