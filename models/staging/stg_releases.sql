select
    release_id, game_id, platform_id, genre_id,
    publisher_id, developer_id, rating_id,
    cast(year_of_release as integer) as year_of_release
from {{ source('raw', 'releases') }}
