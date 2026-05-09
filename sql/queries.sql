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