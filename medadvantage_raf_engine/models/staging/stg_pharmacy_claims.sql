{{ config(materialized='view') }}

select
    rx_id,
    member_id,
    to_date(fill_date, 'MM/DD/YYYY') as fill_date,
    regexp_replace(ndc_code, '[^0-9-]', '', 'g') as ndc_code,
    days_supply::int as days_supply,
    quantity::numeric as quantity,
    amount::numeric as amount
from {{ source('raw', 'raw_pharmacy_claims') }}