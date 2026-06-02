SELECT
    id_cliente::INTEGER AS cliente_id,
    TRIM(nombre) AS cliente_nombre,
    LOWER(email) AS cliente_email,
    TRIM(pais) AS cliente_pais
FROM {{ source('raw', 'clientes_raw') }}
WHERE id_cliente IS NOT NULL