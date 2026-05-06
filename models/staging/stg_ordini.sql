select
    id as ordine_id,
    id_utente as utente_id,
    id_piano as piano_id,
    id_coupon as coupon_id,
    id_metodo as metodo_id,
    cast(data_ordine as timestamp) as data_ordine
from {{ source("backend_app", "ordini") }}