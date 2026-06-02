WITH ventas AS (SELECT * FROM {{ ref('stg_ventas') }}),
     productos AS (SELECT * FROM {{ ref('stg_productos') }})

SELECT
    v.venta_id,
    v.cliente_id,
    v.producto_id,
    v.venta_fecha,
    v.cantidad_vendida,
    p.producto_precio,
    (v.cantidad_vendida * p.producto_precio) AS total_venta
FROM ventas v
LEFT JOIN productos p ON v.producto_id = p.producto_id