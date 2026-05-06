select id as utente_id, nome, cognome,
cast(data_nascita as timestamp) as data_nascita,
cast(data_registrazione as timestamp) as data_registrazione
from {{ source("backend_app", "utenti") }}