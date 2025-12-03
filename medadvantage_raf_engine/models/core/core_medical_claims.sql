{{ config(materialized='view') }}

select
    claim_id,
    member_id,
    service_date,
    provider_id,
    facility_type,
    dx1,
    dx2,
    amount
from {{ ref('stg_medical_claims') }}