{{
  config(
    materialized = 'incremental',
    unique_key = 'HOST_ID',
    )
}}

SELECT HOST_ID,
    REPLACE(HOST_NAME, ' ','-') AS HOST_NAME,
    HOST_SINCE AS HOST_SINCE,
    IS_SUPERHOST AS IS_SUPERHOST,
    RESPONSE_RATE AS RESPONSE_RATE,
    CREATED_AT,
    CASE
        WHEN RESPONSE_RATE>95 THEN 'VERY GOOD'
        WHEN RESPONSE_RATE>80 THEN 'GOOD'
        WHEN RESPONSE_RATE>60 THEN 'FAIR'
        ELSE 'POOR'
    END AS RESPONSE_RATE_QUALITY
from
{{ ref('bronze_hosts') }}


