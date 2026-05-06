with source as (
    select * from {{ source('backend_app', 'metodi') }}
)

select
    cast(id as int64) as id,
    cast(nome as string) as nome
from source