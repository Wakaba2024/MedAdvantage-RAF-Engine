{{ config(materialized='view') }}

select
  member_id,
  to_date(birth_date, 'MM/DD/YYYY') as birth_date,
  gender,
  plan,
  to_date(enrollment_start, 'MM/DD/YYYY') as enrollment_start,
  case
      when enrollment_end is null or enrollment_end = '' then null
      else to_date(enrollment_end, 'MM/DD/YYYY')
  end as enrollment_end
from {{ source('raw', 'raw_members') }}
