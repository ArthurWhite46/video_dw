select
    game_id,
    trim(game_name) as game_name
from {{ source('raw', 'games') }}
