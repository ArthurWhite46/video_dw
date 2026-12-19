select
    r.*,
    s.* exclude (release_id),
    v.* exclude (release_id)
from {{ ref('stg_releases') }} r
join {{ ref('stg_sales') }} s on s.release_id = r.release_id
left join {{ ref('stg_reviews') }} v on v.release_id = r.release_id
