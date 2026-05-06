select
    piano_id,
    nome,
    prezzo,
    durata
from {{ ref("stg_piani") }}