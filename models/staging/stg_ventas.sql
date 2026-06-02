SELECT
    id_venta::INTEGER AS venta_id,
    id_cliente::INTEGER AS cliente_id,
    id_producto::INTEGER AS producto_id,
    fecha::DATE AS venta_fecha,
    cantidad::INTEGER AS cantidad_vendida
FROM {{ source('raw', 'ventas_raw') }}
WHERE id_venta IS NOT NULL