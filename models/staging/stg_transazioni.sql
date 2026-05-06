select
    id as id_vendita,
    id_utente,
    id_piano,
    id_metodo,
    id_coupon,
    cast(data_transazione as timestamp) as data_transazione,
    importo as importo_effettivo
from {{ source("backend_app", "transazioni") }}

