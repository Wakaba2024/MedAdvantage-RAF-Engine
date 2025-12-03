{{ config(materialized='view') }}

with base as (
    select
        member_id,
        birth_date,
        gender,
        plan
    from {{ ref('stg_members') }}
),

deduped as (
    select
        member_id,
        birth_date,
        gender,
        plan,
        row_number() over (
            partition by member_id
            order by birth_date desc
        ) as rn
    from base
)

select
    member_id,
    birth_date,
    gender,
    plan
from deduped
where rn = 1
