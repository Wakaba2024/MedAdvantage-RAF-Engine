{{ config(materialized='view') }}

select
    rx_id,
    member_id,
    fill_date,
    ndc_code,
    days_supply,
    quantity,
    amount
from {{ ref('stg_pharmacy_claims') }}