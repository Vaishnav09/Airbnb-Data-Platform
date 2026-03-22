{{
  config(
    materialized = 'incremental'
    )
}}


SELECT * from {{ source('staging', 'bookings') }}
{% if is_incremental() %}
  where CREATED_AT > coalesce((select max(CREATED_AT) from {{ this }}), '1900-01-01')
{% endif %}
