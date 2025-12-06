-- Inserciones para la base de datos evaluacion_m5

-- Empresas (12 registros)
INSERT INTO empresas (nombre, telefono, direccion, email) VALUES
('Tecnologías Innovadoras S.A.', '555-1234', 'Av. Reforma 123, CDMX', 'contacto@tecnologias.com'),
('Soluciones Empresariales MX', '555-5678', 'Insurgentes Sur 456, CDMX', 'info@solucionesmx.com'),
('Distribuidora Central', '555-8765', 'Av. Juárez 789, Guadalajara', 'ventas@distribuidoracentral.com'),
('Comercializadora del Norte', '555-4321', 'Calle Hidalgo 321, Monterrey', 'contacto@comercialnorte.com'),
('Servicios Digitales LATAM', '555-2468', 'Av. Las Américas 246, Mérida', 'soporte@servicioslatam.com'),
('Redes y Sistemas S.A.', '555-1357', 'Blvd. Díaz Ordaz 135, Tijuana', 'admin@redesysistemas.com'),
('Electrónica Global', '555-9753', 'Calle Morelos 975, Puebla', 'info@electronicaglobal.com'),
('Ofimática Integral', '555-8642', 'Av. Universidad 864, Toluca', 'ventas@ofimaticaintegral.com'),
('Proveedora Empresarial', '555-7531', 'Calle Independencia 753, León', 'contacto@proveedoraempresarial.com'),
('Suministros Modernos', '555-6420', 'Av. Colón 642, Querétaro', 'info@suministrosmodernos.com'),
('Corporativo Digital', '555-5319', 'Calle Zaragoza 531, Cancún', 'soporte@corporativodigital.com'),
('Innovación y Tecnología', '555-4208', 'Av. Madero 420, San Luis Potosí', 'admin@innovatec.com');

-- Productos (30 registros)
INSERT INTO productos (nombre, descripcion, precio, stock) VALUES
('Dell XPS 15', 'Laptop de alto rendimiento', 25000.00, 15),                    -- ID: 1
('Apple Magic Mouse', 'Mouse inalámbrico de Apple', 1500.00, 50),               -- ID: 2
('Microsoft Surface Pro 7', 'Tablet híbrida con teclado', 18000.00, 20),        -- ID: 3
('Logitech MX Master 3', 'Mouse ergonómico avanzado', 2000.00, 30),             -- ID: 4
('HP Envy 13', 'Ultrabook ligero y potente', 22000.00, 10),                     -- ID: 5
('Logitech M185', 'Mouse óptico inalámbrico', 350.00, 40),                      -- ID: 6
('Corsair K70', 'Teclado con switches azules', 1200.00, 25),                    -- ID: 7
('Samsung S24F350', 'Monitor LED Full HD', 3200.00, 18),                        -- ID: 8
('Herman Miller Sayl', 'Silla de oficina ergonómica', 4500.00, 10),             -- ID: 9
('Ikea Bekant', 'Escritorio de madera', 3800.00, 12),                           -- ID: 10
('HP DeskJet 2720', 'Impresora multifuncional', 2100.00, 20),                   -- ID: 11
('TP-Link Archer C6', 'Router inalámbrico de alta velocidad', 1800.00, 22),     -- ID: 12
('Kingston A2000 1TB', 'Disco sólido de 1TB', 2500.00, 30),                     -- ID: 13
('Crucial Ballistix 16GB', 'Memoria DDR4 16GB', 1800.00, 28),                   -- ID: 14
('Logitech C920', 'Cámara HD para videollamadas', 900.00, 35),                  -- ID: 15
('Epson PowerLite X39', 'Proyector portátil', 5200.00, 8),                      -- ID: 16
('Samsung Galaxy Tab A7', 'Tablet 10" Android', 4200.00, 16),                   -- ID: 17
('iPhone 13', 'Teléfono inteligente', 8500.00, 14),                             -- ID: 18
('Sony WH-CH510', 'Auriculares Bluetooth', 1200.00, 32),                        -- ID: 19
('JBL GO 3', 'Altavoz portátil', 950.00, 27),                                   -- ID: 20
('Anker PowerPort III', 'Cargador rápido', 400.00, 50),                         -- ID: 21
('Xiaomi Mi Power Bank 3', 'Batería externa 10000mAh', 700.00, 45),             -- ID: 22
('SteelSeries QcK', 'Alfombrilla para mouse', 150.00, 60),                      -- ID: 23
('Philips Hue Go', 'Lámpara de escritorio', 600.00, 24),                        -- ID: 24
('UGREEN 40234', 'Conmutador HDMI 3 puertos', 350.00, 19),                      -- ID: 25
('Belkin USB-C Cable', 'Cable de datos USB-C', 120.00, 55),                     -- ID: 26
('Seagate Expansion 2TB', 'Disco duro externo', 2100.00, 13),                   -- ID: 27
('LG 27UL500', 'Monitor LED 27 pulgadas', 4800.00, 9),                          -- ID: 28
('Logitech K380', 'Teclado Bluetooth', 1300.00, 21),                            -- ID: 29
('Razer DeathAdder V2', 'Mouse gaming ergonómico', 1500.00, 17);                -- ID: 30

-- Prueba de la función de nueva transacción
SELECT * FROM nueva_transaccion(1, 'compra'::tipo_tx, NOW() ,ARRAY[
    ROW(1, 10)::producto_cantidad, -- Dell XPS 15
    ROW(30, 3)::producto_cantidad  -- Razer DeathAdder V2
]);


SELECT * FROM nueva_transaccion(1, 'compra'::tipo_tx, '2025-07-04 18:03:25', ARRAY[
    ROW(5, 10)::producto_cantidad,   -- HP Envy 13
    ROW(12, 5)::producto_cantidad    -- TP-Link Archer C6
]);

SELECT * FROM nueva_transaccion(1, 'compra'::tipo_tx, '2025-06-03 03:07:41', ARRAY[
    ROW(1, 8)::producto_cantidad,    -- Dell XPS 15
    ROW(3, 4)::producto_cantidad     -- Microsoft Surface Pro 7
]);

SELECT * FROM nueva_transaccion(1, 'venta'::tipo_tx, '2025-06-30 22:58:22', ARRAY[
    ROW(1, 2)::producto_cantidad,   -- Dell XPS 15
    ROW(7, 1)::producto_cantidad,   -- Corsair K70
    ROW(15, 2)::producto_cantidad   -- Logitech C920
]);

SELECT * FROM nueva_transaccion(7, 'compra'::tipo_tx, '2025-03-28 19:25:21', ARRAY[
    ROW(10, 6)::producto_cantidad   -- Ikea Bekant
]);

SELECT * FROM nueva_transaccion(11, 'compra'::tipo_tx, '2025-05-15 21:18:39', ARRAY[
    ROW(15, 3)::producto_cantidad,  -- Logitech C920
    ROW(20, 7)::producto_cantidad   -- JBL GO 3
]);

SELECT * FROM nueva_transaccion(10, 'venta'::tipo_tx, '2025-08-17 08:21:24', ARRAY[
    ROW(15, 2)::producto_cantidad,  -- Logitech C920
    ROW(22, 4)::producto_cantidad   -- Xiaomi Mi Power Bank 3
]);

SELECT * FROM nueva_transaccion(3, 'venta'::tipo_tx, '2025-04-16 19:51:54', ARRAY[
    ROW(4, 1)::producto_cantidad,   -- Logitech MX Master 3
    ROW(9, 2)::producto_cantidad    -- Herman Miller Sayl
]);

SELECT * FROM nueva_transaccion(4, 'compra'::tipo_tx, '2025-04-01 16:00:05', ARRAY[
    ROW(8, 10)::producto_cantidad,  -- Samsung S24F350
    ROW(14, 2)::producto_cantidad,  -- Crucial Ballistix 16GB
    ROW(18, 5)::producto_cantidad,  -- iPhone 13
    ROW(25, 3)::producto_cantidad   -- UGREEN 40234
]);

SELECT * FROM nueva_transaccion(9, 'venta'::tipo_tx, '2025-08-07 21:47:39', ARRAY[
    ROW(9, 2)::producto_cantidad,   -- Herman Miller Sayl
    ROW(11, 1)::producto_cantidad   -- HP DeskJet 2720       
]);

SELECT * FROM nueva_transaccion(2, 'compra'::tipo_tx, '2025-05-14 11:27:21', ARRAY[
    ROW(2, 5)::producto_cantidad,   -- Apple Magic Mouse
    ROW(6, 3)::producto_cantidad    -- Logitech M185
]);

SELECT * FROM nueva_transaccion(9, 'venta'::tipo_tx, '2025-05-02 04:35:58', ARRAY[
    ROW(3, 4)::producto_cantidad,   -- Microsoft Surface Pro 7
    ROW(7, 2)::producto_cantidad,   -- Corsair K70
    ROW(6, 3)::producto_cantidad    -- Logitech M185
]);

SELECT * FROM nueva_transaccion(4, 'venta'::tipo_tx, '2025-07-13 11:19:20', ARRAY[
    ROW(4, 1)::producto_cantidad,   -- Logitech MX Master 3
    ROW(9, 2)::producto_cantidad,   -- Herman Miller Sayl
    ROW(11, 4)::producto_cantidad   -- HP DeskJet 2720
]);

SELECT * FROM nueva_transaccion(7, 'venta'::tipo_tx, '2025-07-08 03:00:03', ARRAY[
    ROW(14, 1)::producto_cantidad   -- Crucial Ballistix 16GB
]);

SELECT * FROM nueva_transaccion(5, 'venta'::tipo_tx, '2025-08-25 15:59:10', ARRAY[
    ROW(18, 6)::producto_cantidad,  -- iPhone 13
    ROW(21, 2)::producto_cantidad,  -- Anker PowerPort III
    ROW(23, 3)::producto_cantidad,  -- SteelSeries QcK
    ROW(25, 1)::producto_cantidad   -- UGREEN 40234
]);

SELECT * FROM nueva_transaccion(4, 'venta'::tipo_tx, '2025-05-26 00:20:04', ARRAY[
    ROW(5, 4)::producto_cantidad,   -- HP Envy 13
    ROW(12, 2)::producto_cantidad,  -- TP-Link Archer C6
    ROW(10, 3)::producto_cantidad,  -- Ikea Bekant
    ROW(21, 2)::producto_cantidad   -- Anker PowerPort III
]);

SELECT * FROM nueva_transaccion(12, 'compra'::tipo_tx, '2025-08-21 21:34:32', ARRAY[
    ROW(25, 8)::producto_cantidad,  -- UGREEN 40234
    ROW(20, 5)::producto_cantidad,  -- JBL GO 3
    ROW(15, 2)::producto_cantidad   -- Logitech C920
]);

SELECT * FROM nueva_transaccion(11, 'compra'::tipo_tx, '2025-08-10 23:14:25', ARRAY[
    ROW(19, 5)::producto_cantidad,  -- Sony WH-CH510
    ROW(22, 3)::producto_cantidad,  -- Xiaomi Mi Power Bank 3
    ROW(24, 1)::producto_cantidad   -- Philips Hue Go
]);

SELECT * FROM nueva_transaccion(7, 'compra'::tipo_tx, '2025-05-12 01:52:54', ARRAY[
    ROW(13, 7)::producto_cantidad,  -- Kingston A2000 1TB
    ROW(17, 2)::producto_cantidad,  -- Samsung Galaxy Tab A7
    ROW(20, 4)::producto_cantidad,  -- JBL GO 3
    ROW(23, 3)::producto_cantidad   -- SteelSeries QcK
]);

SELECT * FROM nueva_transaccion(5, 'venta'::tipo_tx, '2025-08-04 06:07:36', ARRAY[
    ROW(17, 3)::producto_cantidad,  -- Samsung Galaxy Tab A7
    ROW(19, 2)::producto_cantidad,  -- Sony WH-CH510
    ROW(22, 1)::producto_cantidad   -- Xiaomi Mi Power Bank 3
]);

SELECT * FROM nueva_transaccion(4, 'compra'::tipo_tx, '2025-04-11 05:21:29', ARRAY[
    ROW(23, 4)::producto_cantidad,  -- SteelSeries QcK
    ROW(25, 1)::producto_cantidad   -- UGREEN 40234
]);

SELECT * FROM nueva_transaccion(8, 'venta'::tipo_tx, '2025-07-24 20:34:52', ARRAY[
    ROW(24, 2)::producto_cantidad,  -- Philips Hue Go
    ROW(26, 5)::producto_cantidad,   -- Belkin USB-C Cable
    ROW(2, 3)::producto_cantidad,   -- Apple Magic Mouse
    ROW(5, 1)::producto_cantidad    -- HP Envy 13
]);

SELECT * FROM nueva_transaccion(2, 'compra'::tipo_tx, '2025-07-31 03:57:58', ARRAY[
    ROW(16, 5)::producto_cantidad,  -- Epson PowerLite X39
    ROW(3, 6)::producto_cantidad    -- Microsoft Surface Pro 7
]);

SELECT * FROM nueva_transaccion(1, 'venta'::tipo_tx, '2025-06-11 04:31:47', ARRAY[
    ROW(1, 1)::producto_cantidad,   -- Dell XPS 15
    ROW(2, 1)::producto_cantidad,   -- Apple Magic Mouse
    ROW(3, 1)::producto_cantidad,   -- Microsoft Surface Pro 7
    ROW(4, 1)::producto_cantidad,   -- Logitech MX Master 3
    ROW(5, 1)::producto_cantidad    -- HP Envy 13
]);

SELECT * FROM nueva_transaccion(10, 'compra'::tipo_tx, '2025-06-16 16:34:11', ARRAY[
    ROW(12, 5)::producto_cantidad,  -- TP-Link Archer C6
    ROW(14, 2)::producto_cantidad,  -- Crucial Ballistix 16GB
    ROW(16, 3)::producto_cantidad,  -- Epson PowerLite X39
    ROW(27, 8)::producto_cantidad   -- Seagate Expansion 2TB
]);

SELECT * FROM nueva_transaccion(7, 'venta'::tipo_tx, '2025-04-17 16:28:23', ARRAY[
    ROW(14, 2)::producto_cantidad,  -- Crucial Ballistix 16GB
    ROW(16, 4)::producto_cantidad,  -- Epson PowerLite X39
    ROW(19, 1)::producto_cantidad,  -- Sony WH-CH510
    ROW(22, 3)::producto_cantidad   -- Xiaomi Mi Power Bank 3
]);

SELECT * FROM nueva_transaccion(8, 'venta'::tipo_tx, '2025-07-08 18:23:14', ARRAY[
    ROW(16, 4)::producto_cantidad,  -- Epson PowerLite X39
    ROW(20, 3)::producto_cantidad   -- JBL GO 3
]);

SELECT * FROM nueva_transaccion(12, 'venta'::tipo_tx, '2025-07-14 04:48:20', ARRAY[
    ROW(20, 3)::producto_cantidad,  -- Jajaja, ya me aburrí de hacer esto.
    ROW(22, 7)::producto_cantidad   -- Las inserciones funcionan.
]);

SELECT * FROM nueva_transaccion(4, 'compra'::tipo_tx, '2025-08-04 16:24:33', ARRAY[
    ROW(22, 7)::producto_cantidad,
    ROW(24, 2)::producto_cantidad,
    ROW(25, 1)::producto_cantidad
]);

SELECT * FROM nueva_transaccion(8, 'venta'::tipo_tx, '2025-08-23 20:12:53', ARRAY[
    ROW(9, 1)::producto_cantidad,
    ROW(11, 6)::producto_cantidad
]);

SELECT * FROM nueva_transaccion(8, 'venta'::tipo_tx, '2025-06-07 04:58:52', ARRAY[
    ROW(11, 6)::producto_cantidad,
    ROW(15, 2)::producto_cantidad
]);

SELECT * FROM nueva_transaccion(12, 'venta'::tipo_tx, '2025-04-30 20:49:10', ARRAY[
    ROW(15, 2)::producto_cantidad,
    ROW(18, 4)::producto_cantidad,
    ROW(20, 1)::producto_cantidad,
    ROW(22, 3)::producto_cantidad,
    ROW(24, 2)::producto_cantidad
]);

SELECT * FROM nueva_transaccion(6, 'venta'::tipo_tx, '2025-03-28 17:55:22', ARRAY[
    ROW(18, 5)::producto_cantidad
]);

SELECT * FROM nueva_transaccion(4, 'compra'::tipo_tx, '2025-03-29 12:34:31', ARRAY[
    ROW(4, 3)::producto_cantidad,
    ROW(6, 2)::producto_cantidad
]);

SELECT * FROM nueva_transaccion(2, 'venta'::tipo_tx, '2025-09-02 22:25:47', ARRAY[
    ROW(7, 8)::producto_cantidad,
    ROW(9, 1)::producto_cantidad,
    ROW(11, 2)::producto_cantidad,
    ROW(13, 4)::producto_cantidad
]);

SELECT * FROM nueva_transaccion(5, 'compra'::tipo_tx, '2025-04-28 03:28:10', ARRAY[
    ROW(10, 5)::producto_cantidad,
    ROW(12, 3)::producto_cantidad
]);

SELECT * FROM nueva_transaccion(12, 'venta'::tipo_tx, '2025-05-21 17:09:16', ARRAY[
    ROW(13, 2)::producto_cantidad,
    ROW(15, 4)::producto_cantidad,
    ROW(17, 1)::producto_cantidad
]);

SELECT * FROM nueva_transaccion(4, 'compra'::tipo_tx, '2025-07-28 14:38:46', ARRAY[
    ROW(17, 4)::producto_cantidad,
    ROW(19, 5)::producto_cantidad,
    ROW(22, 3)::producto_cantidad,
    ROW(24, 1)::producto_cantidad
]);

SELECT * FROM nueva_transaccion(7, 'compra'::tipo_tx, '2025-05-23 07:55:24', ARRAY[
    ROW(21, 1)::producto_cantidad,
    ROW(23, 2)::producto_cantidad,
    ROW(25, 3)::producto_cantidad,
    ROW(2, 4)::producto_cantidad,
    ROW(16, 2)::producto_cantidad
]);

SELECT * FROM nueva_transaccion(1, 'compra'::tipo_tx, '2025-06-06 06:22:25', ARRAY[
    ROW(24, 3)::producto_cantidad,
    ROW(2, 4)::producto_cantidad,
    ROW(6, 1)::producto_cantidad
]);

SELECT * FROM nueva_transaccion(12, 'venta'::tipo_tx, '2025-08-08 17:44:39', ARRAY[
    ROW(2, 6)::producto_cantidad,
    ROW(4, 2)::producto_cantidad,
    ROW(8, 1)::producto_cantidad
]);