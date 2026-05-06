{{ config(materialized='table') }}

with transazioni as (
    select * from {{ ref('stg_transazioni') }}
),


coupon as (
    select * from {{ ref('stg_coupon') }}
)

select
    t.id_vendita,
    t.id_utente,
    t.id_piano,
    t.id_metodo,
    
    -- Gestione integrità referenziale per i coupon nulli
    coalesce(t.id_coupon, 0) as id_coupon,
    
    -- Creazione chiave temporale coerente con dim_tempo (es. 20231025)
    cast(format_date('%Y%m%d', cast(t.data_transazione as date)) as int64) as id_tempo,
    
    t.importo_effettivo,
    
    -- Calcolo dello sconto (usando i dati puliti dallo staging coupon)
    round(
        t.importo_effettivo * (coalesce(c.sconto_percentuale, 0) / 100), 
        2
    ) as sconto_valore,
    
    -- Calcolo del lordo (utile per analisi)
    t.importo_effettivo + round(t.importo_effettivo * (coalesce(c.sconto_percentuale, 0) / 100), 2) as importo_lordo,
    
    1 as quantita

from transazioni t
left join coupon c on t.id_coupon = c.id