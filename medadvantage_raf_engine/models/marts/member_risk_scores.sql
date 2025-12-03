{{ config(materialized='table') }}

with base_members as (
    select
        member_id,
        birth_date,
        gender,
        plan
    from {{ ref('core_members') }}
),

-- HCC weights from medical diagnoses
hcc_agg as (
    select
        member_id,
        service_year,
        sum(weight) as total_hcc_weight
    from {{ ref('member_hccs') }}
    group by member_id, service_year
),

-- RxHCC weights from pharmacy claims
rx_base as (
    select
        p.member_id,
        date_part('year', p.fill_date)::int as service_year,
        upper(trim(p.ndc_code)) as ndc_code
    from {{ ref('core_pharmacy_claims') }} p
),

rx_joined as (
    select
        r.member_id,
        r.service_year,
        n.weight
    from rx_base r
    left join {{ source('ref_data', 'ndc_to_rxhcc') }} n
        on r.ndc_code = upper(trim(n.ndc_code))
    where n.weight is not null
),

rx_agg as (
    select
        member_id,
        service_year,
        sum(weight) as total_rxhcc_weight
    from rx_joined
    group by member_id, service_year
),

-- All member-year combos that have either HCC or RxHCC
all_years as (
    select member_id, service_year from hcc_agg
    union
    select member_id, service_year from rx_agg
)

select
    ay.member_id,
    ay.service_year,
    bm.gender,
    bm.plan,
    coalesce(h.total_hcc_weight, 0)  as total_hcc_weight,
    coalesce(r.total_rxhcc_weight, 0) as total_rxhcc_weight,
    1.0
      + coalesce(h.total_hcc_weight, 0)
      + coalesce(r.total_rxhcc_weight, 0) as risk_score
from all_years ay
left join base_members bm
    on bm.member_id = ay.member_id
left join hcc_agg h
    on h.member_id = ay.member_id
   and h.service_year = ay.service_year
left join rx_agg r
    on r.member_id = ay.member_id
   and r.service_year = ay.service_year