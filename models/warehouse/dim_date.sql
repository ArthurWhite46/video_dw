select distinct
    year_of_release,
    (year_of_release // 10) * 10 as decade
from {{ ref('stg_releases') }}
where year_of_release is not null
