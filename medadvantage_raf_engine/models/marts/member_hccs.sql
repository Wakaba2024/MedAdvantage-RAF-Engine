{{ config(materialized='table') }}

with dx_expanded as (
    select
        c.member_id,
        date_part('year', c.service_date)::int as service_year,
        unnest(array[c.dx1, c.dx2]) as icd10_code
    from {{ ref('core_medical_claims') }} c
),

dx_clean as (
    select
        member_id,
        service_year,
        upper(trim(icd10_code)) as icd10_code
    from dx_expanded
    where icd10_code is not null
),

joined as (
    select
        d.member_id,
        d.service_year,
        h.hcc_code,
        h.hcc_desc,
        h.weight
    from dx_clean d
    left join {{ source('ref_data', 'icd_to_hcc') }} h
        on d.icd10_code = upper(trim(h.icd10_code))
    where h.hcc_code is not null
)

select
    member_id,
    service_year,
    hcc_code,
    hcc_desc,
    weight
from joined
