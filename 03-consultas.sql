-- =================================================================
-- 3. CONSULTAS BÁSICAS
-- =================================================================

-- 1. Recupera todos los productos disponibles en el inventario (stock > 0).
SELECT id, nombre, descripcion, precio, stock
FROM productos
WHERE stock > 0
ORDER BY nombre;

-- 2. Recupera la empresa que suministra un producto específico (ej: producto con id = 1).
-- Nota: En el esquema actual, cada producto es de una sola empresa.
SELECT
    p.nombre AS producto,
    e.nombre AS empresa,
    e.telefono,
    e.email
FROM productos p
JOIN empresas e ON p.empresa_id = e.id
WHERE p.id = 1;

-- 3. Consulta las transacciones realizadas en una fecha específica (ej: '2025-08-21').
SELECT
    t.id AS transaccion_id,
    t.tipo,
    t.fecha,
    e.nombre AS empresa
FROM transacciones t
JOIN empresas e ON t.empresa_id = e.id
WHERE t.fecha::date = '2025-08-21';

-- 4. Calcula el número total de productos vendidos y el valor total de las ventas.
SELECT
    SUM(tp.cantidad) AS total_productos_vendidos,
    SUM(tp.cantidad * p.precio) AS valor_total_ventas
FROM transacciones t
JOIN transacciones_productos tp ON t.id = tp.transaccion_id
JOIN productos p ON tp.producto_id = p.id
WHERE t.tipo = 'venta';

-- 5. Calcula el número total de productos comprados y el valor total de las compras.
SELECT
    SUM(tp.cantidad) AS total_productos_comprados,
    SUM(tp.cantidad * p.precio) AS valor_total_compras
FROM transacciones t
JOIN transacciones_productos tp ON t.id = tp.transaccion_id
JOIN productos p ON tp.producto_id = p.id
WHERE t.tipo = 'compra';

-- =================================================================
-- 6. CONSULTAS COMPLEJAS
-- =================================================================

-- 1. Recupera el total de ventas de un producto específico (ej: producto con id = 1) durante el mes anterior.
SELECT
    p.nombre AS producto,
    SUM(tp.cantidad) AS total_vendido_mes_anterior,
    SUM(tp.cantidad * p.precio) AS valor_total_ventas
FROM transacciones t
JOIN transacciones_productos tp ON t.id = tp.transaccion_id
JOIN productos p ON tp.producto_id = p.id
WHERE
    t.tipo = 'venta'
    AND p.id = 1 -- Filtrando por un producto específico
    AND t.fecha >= date_trunc('month', NOW() - interval '1 month')
    AND t.fecha < date_trunc('month', NOW())
GROUP BY p.nombre;

-- 2. Implementa una consulta con subconsultas para obtener productos que no se han vendido en un período determinado (ej: últimos 6 meses).
SELECT
    id,
    nombre,
    stock
FROM productos
WHERE id NOT IN (
    SELECT DISTINCT tp.producto_id
    FROM transacciones t
    JOIN transacciones_productos tp ON t.id = tp.transaccion_id
    WHERE
        t.tipo = 'venta'
        AND t.fecha >= NOW() - interval '6 months'
)
ORDER BY nombre;

-- 3. Ejemplo de JOIN para obtener un reporte detallado de todas las transacciones de venta.
SELECT
    t.id AS transaccion_id,
    t.fecha,
    e.nombre AS empresa,
    p.nombre AS producto,
    tp.cantidad,
    p.precio AS precio_unitario,
    (tp.cantidad * p.precio) AS subtotal
FROM transacciones t
INNER JOIN empresas e ON t.empresa_id = e.id
INNER JOIN transacciones_productos tp ON t.id = tp.transaccion_id
INNER JOIN productos p ON tp.producto_id = p.id
WHERE t.tipo = 'venta'
ORDER BY t.fecha DESC, t.id, p.nombre;
