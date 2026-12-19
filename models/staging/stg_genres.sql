select
    genre_id,
    trim(genre_name) as genre_name
from {{ source('raw', 'genres') }}
