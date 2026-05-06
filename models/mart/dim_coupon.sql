select
    coupon_id,
    codice,
    sconto
from {{ ref("stg_coupon") }}