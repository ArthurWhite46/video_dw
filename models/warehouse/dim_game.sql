select game_id, game_name
from {{ ref('stg_games') }}
