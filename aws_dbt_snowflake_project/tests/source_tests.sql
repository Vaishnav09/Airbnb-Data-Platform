{{
  config(
    severity="warn",
    )
}}

Select 
    * 
from 
    {{ source('staging', 'bookings') }}
Where
    BOOKING_AMOUNT < 0