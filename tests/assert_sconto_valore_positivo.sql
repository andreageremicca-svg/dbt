-- I test di dbt falliscono se la query restituisce almeno una riga.
-- Quindi scriviamo una query che cerca gli ERRORI.
select
    id_vendita,
    sconto_valore
from {{ ref('fact_vendite') }}
where sconto_valore < 0