{{ config(materialized='view') }}

select
  claim_id,
  member_id,
  to_date(service_date, 'MM/DD/YYYY') as service_date,
  provider_id,
  facility_type,
  upper(trim(dx1)) as dx1,
  upper(trim(dx2)) as dx2,
  amount::numeric as amount
from {{ source('raw', 'raw_medical_claims') }}   -- ⬅ IMPORTANT
