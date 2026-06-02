SELECT
    id_producto::INTEGER AS producto_id,
    TRIM(nombre_producto) AS producto_nombre,
    TRIM(categoria) AS producto_categoria,
    precio_unitario::DECIMAL(10,2) AS producto_precio
FROM {{ source('raw', 'productos_raw') }}