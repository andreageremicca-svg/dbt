select id as coupon_id, codice, sconto
from {{ source("backend_app", "coupon") }}