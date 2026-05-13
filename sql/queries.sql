INSERT INTO clientes VALUES
(1, 'Juan Perez', 'Puebla'),
(2, 'Maria Lopez', 'CDMX'),
(3, 'Carlos Ruiz', 'Monterrey');

INSERT INTO productos VALUES
(1, 'Laptop', 15000),
(2, 'Mouse', 300),
(3, 'Teclado', 800);

INSERT INTO ventas VALUES
(1, 1, 1, 1, '2026-04-01'),
(2, 2, 2, 2, '2026-04-02'),
(3, 3, 3, 1, '2026-04-03');

SELECT 
    c.nombre,
    p.nombre_producto,
    v.cantidad,
    v.fecha
FROM ventas v
JOIN clientes c
ON v.id_cliente = c.id_cliente
JOIN productos p
ON v.id_producto = p.id_producto;

INSERT INTO ventas_clean (
    id_venta,
    cliente,
    producto,
    precio,
    cantidad,
    fecha
)
SELECT
    id_venta,

    UPPER(LTRIM(RTRIM(cliente))) AS cliente,

    producto,

    TRY_CAST(REPLACE(precio, '$', '') AS DECIMAL(10,2)) AS precio,

    TRY_CAST(cantidad AS INT) AS cantidad,

    TRY_CAST(fecha AS DATE) AS fecha

FROM ventas_raw
WHERE precio IS NOT NULL;