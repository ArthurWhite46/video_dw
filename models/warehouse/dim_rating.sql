select rating_id, rating_code
from {{ ref('stg_ratings') }}
