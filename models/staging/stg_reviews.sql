select
    release_id,
    cast(critic_score as integer) as critic_score,
    cast(critic_count as integer) as critic_count,
    cast(user_score as double) as user_score,
    cast(user_count as integer) as user_count
from {{ source('raw', 'reviews') }}
