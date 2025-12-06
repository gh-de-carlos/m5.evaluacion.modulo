/* TODO : corregir la fecha de entrega */
/*
    ---------------------  EVALUACIÓN MÓDULO 5 ----------------------
    - Nombre: Carlos Pizarro Morales
    - Fecha: 2025/09/09
    - Descripción: Esta carpeta contiene todos los archivos relacionados
    con las evaluaciones de "módulo" y de "portafolio" para el módulo 5.
    Lee el README.md para más detalles.
    - Archivos:
        - 01-crea-objectos.sql (this): creación de db, tablas y otros objetos.
        - 02-inserta-datos.sql: inserción de datos en las tablas.
        - 03-consultas.sql: consultas SQL para recuperar y analizar datos.

    ----------------  REQUERIMIENTO NORMALIZADO ----------------
    Diseñar y desarrollar un sistema de gestión de inventario para 
    una empresa que almacene y gestione información de productos,
    transacciones y proveedores. El sistema debe permitir:

    - Agregar productos
    - Actualizar inventario
    - Registrar compras y ventas
    - Consultar los datos de forma eficiente.


    ---------------------- PUNTOS NORMALIZADOS ---------------------------
    OBS.: se han normalizado los puntos para mejor lectura y organización.
    OBS.: los números (n) referencian al punto 'n' del requerimiento original.

    - DISEÑO DEL MODELO RELACIONAL (1)
        
        - Crea un modelo de datos para representar:
        - Productos: nombre, descripcion, precio, cantidad en stock.
        - Empresas: nombre, dirección, teléfono, email.
        - Transacciones: tipo, fecha, cantidad, id_producto, id_empresa.
        - Implementa diagramas Chen y Martin en base al negocio.
        - Asegúrate de normalizar hasta 3NF. (7)
        - Si es necesario, desnormaliza justificando cada caso.  
        - Documenta todo el proceso y decisiones tomadas. (9)

    - CREACIÓN DE LA BASE DE DATOS (2)
        
        - Crea la base de datos y las tablas necesarias en SQL
        utilizando el modelo relacional diseñado.
        - Utiliza tipos de datos adecuados para cada campo.
        - Define restricciones NOT NULL, PK y FK para asegurar
        integridad referencial.
        - Implementa CHECK constraints para validar campos como
        precio mayor que 0 y stock no negativo. (8)

    - INSERCIÓN DE DATOS y DML (4)

        - Inserta datos en las tablas creadas.
        - Elimina un producto del inventario si tiene stock 0.
        - Asegúrate de aplicar integridad referencial en las operaciones.

    - REALIZA CONSULTAS SQL PARA:
        - (3) Recupera todos los productos disponibles en el inventario.
        - (3) Recupera todos los proveedores que suministran un producto específico.
        - (3) Consulta las transacciones realizadas en una fecha específica.
        - (3) Utiliza COUNT() y SUM() para obtener estadísticas de ventas y compras.
        - (6) Realiza una consulta que recupere el total de ventas de un producto el mes anterior.
        - (6) Implementa una query con subquery para obtener productos sin venta en un periodo determinado.
        - (6) Utiliza JOINs para las consultas anteriores (y otras).

    - TRANSACCIONES (5)
        - En una tx, registra la compra/venta de productos. Utiliza BEGIN, COMMIT y ROLLBACK.
        - El inventario debe ser actualizado tras una compra o venta. (4)
        - Los cambios en el inventario y las tx deben ser atómicos.
        - Utiliza modo AUTOCOMMIT para operaciones individuales si es necesario.
        - Maneja excepciones (RAISE EXCEPTION) para errores en la tx. (8)
 */

-- Comenta estas dos líneas si no quieres crear una base de datos
-- y/o no estás usando psql como cliente.

-- 1. Creamos la base de datos
CREATE DATABASE evaluacion_m5;
-- Se hará uso extenso de "database object comments":
COMMENT ON DATABASE evaluacion_m5 IS 'Base de datos para la evaluación del módulo 5';
-- 1.1. y conectamos a la BD utilizando el metacomando \c de psql
\c evaluacion_m5

-- Vamos a crear un nuevo tipo custom usando ENUM para asegurar
-- la integridad de los valores insertados  en Transacciones.tipo:
-- de esta manera no será necesario hacer higiene ni validaciones
-- de datos: solo 'compra' o 'venta' son valores válidos.
CREATE TYPE tipo_tx AS ENUM ('compra', 'venta');
COMMENT ON TYPE tipo_tx IS 'ENUM para tipo de transacción: compra o venta';

-- Función que retorna un trigger para actualizar
-- el campo updated_at en cualquier tabla cada
-- vez que se inserta o actualiza un registro.
CREATE OR REPLACE FUNCTION set_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
 
-- Tabla: Empresas
CREATE TABLE IF NOT EXISTS empresas (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
COMMENT ON TABLE empresas IS 'Empresas registradas en el sistema';
COMMENT ON COLUMN empresas.id IS 'Identificador único de la empresa';
COMMENT ON COLUMN empresas.nombre IS 'Nombre de la empresa';
COMMENT ON COLUMN empresas.telefono IS 'Teléfono de contacto de la empresa';
COMMENT ON COLUMN empresas.direccion IS 'Dirección física de la empresa';
COMMENT ON COLUMN empresas.email IS 'Email de contacto de la empresa. Debe ser único.';
COMMENT ON COLUMN empresas.created_at IS 'Fecha de creación del registro';
COMMENT ON COLUMN empresas.updated_at IS 'Fecha de última actualización del registro';

CREATE TRIGGER empresas_set_updated_at
BEFORE UPDATE ON empresas
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();

-- Tabla: Productos
CREATE TABLE IF NOT EXISTS productos (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    precio NUMERIC(7,2) NOT NULL CHECK (precio > 0),
    stock INT NOT NULL CHECK (stock >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
COMMENT ON TABLE productos IS 'Productos ofrecidos por las empresas';
COMMENT ON COLUMN productos.id IS 'Identificador único del producto';
COMMENT ON COLUMN productos.nombre IS 'Nombre del producto';
COMMENT ON COLUMN productos.descripcion IS 'Descripción del producto';
COMMENT ON COLUMN productos.precio IS 'Precio unitario del producto. Hasta 2 decimales.';
COMMENT ON COLUMN productos.stock IS 'Cantidad disponible en stock del producto.';
COMMENT ON COLUMN productos.created_at IS 'Fecha de creación del registro';
COMMENT ON COLUMN productos.updated_at IS 'Fecha de última actualización del registro';

CREATE TRIGGER productos_set_updated_at
BEFORE UPDATE ON productos
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();

-- Tabla: Transacciones
CREATE TABLE IF NOT EXISTS transacciones (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tipo tipo_tx NOT NULL,
    fecha TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    empresa_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_empresas_id FOREIGN KEY (empresa_id) REFERENCES empresas(id) ON DELETE CASCADE
);
COMMENT ON TABLE transacciones IS 'Transacciones realizadas por las empresas';
COMMENT ON COLUMN transacciones.id IS 'Identificador único de la transacción';
COMMENT ON COLUMN transacciones.empresa_id IS 'Empresa que realiza la transacción';
COMMENT ON COLUMN transacciones.tipo IS 'Tipo de transacción: compra o venta. (ENUM)';
COMMENT ON COLUMN transacciones.fecha IS 'Fecha de la transacción';
COMMENT ON COLUMN transacciones.created_at IS 'Fecha de creación del registro';
COMMENT ON COLUMN transacciones.updated_at IS 'Fecha de última actualización del registro';

CREATE TRIGGER transacciones_set_updated_at
BEFORE UPDATE ON transacciones
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();

-- Tabla: Transacciones_Productos
CREATE TABLE IF NOT EXISTS transacciones_productos (
    transaccion_id BIGINT NOT NULL REFERENCES transacciones(id) ON DELETE CASCADE,
    producto_id BIGINT NOT NULL REFERENCES productos(id) ON DELETE CASCADE,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (transaccion_id, producto_id)
);

COMMENT ON TABLE transacciones_productos IS 'Detalle de productos en cada transacción';
COMMENT ON COLUMN transacciones_productos.transaccion_id IS 'Transacción asociada';
COMMENT ON COLUMN transacciones_productos.producto_id IS 'Producto asociado a la transacción';
COMMENT ON COLUMN transacciones_productos.cantidad IS 'Cantidad de producto en la transacción';
COMMENT ON COLUMN transacciones_productos.created_at IS 'Fecha de creación del registro';
COMMENT ON COLUMN transacciones_productos.updated_at IS 'Fecha de última actualización del registro';

CREATE TRIGGER transacciones_productos_set_updated_at
BEFORE UPDATE ON transacciones_productos
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();

-- Función que maneja las transacciones de compra/venta en una sola
-- transacción SQL. Se ha decidido por esta implementación para asegurar
-- la atomicidad de las operaciones, facilitar el manejo de errores y
-- por unificar en un solo lugar la lógica de negocio para facilitar 
-- su mantenimiento y futuras modificaciones.
-- PRIMERO creamos un tipo compuesto para pasar el listado de productos/cant.
CREATE TYPE producto_cantidad AS (
    producto_id BIGINT,
    cantidad INTEGER
);
-- Ahora si, la transacción:
CREATE OR REPLACE FUNCTION nueva_transaccion(
    p_id_empresa BIGINT,
    p_tipo_orden tipo_tx,
    p_fecha TIMESTAMPTZ,
    p_listado_productos producto_cantidad[] -- arreglo de producto_cantidad
)
RETURNS SETOF "transacciones" AS $$
DECLARE
    v_tx_id BIGINT;                         -- variable para capturar transaccion.id
    p_item producto_cantidad;               -- variable para recorrer p_listado_productos
BEGIN
    -- Comienza nuestra transacción.

    -- 1. Insertamos la nueva transacción y capturamos su ID.
    INSERT INTO "transacciones" (tipo, fecha, empresa_id)
    VALUES (p_tipo_orden, p_fecha, p_id_empresa)
    RETURNING id INTO v_tx_id;

    -- 2. Insertamos los productos de la transacción en transacciones_productos. 
    -- Luego actualizamos productos.stock para cada registro afectado.
    FOREACH p_item IN ARRAY p_listado_productos LOOP
        INSERT INTO "transacciones_productos" (transaccion_id, producto_id, cantidad)
        VALUES (v_tx_id, p_item.producto_id, p_item.cantidad);

        -- Actualizamos la base de datos acorde al tipo de transacción.
        -- Esta parte de la implementación puede resultar ambigua, así 
        -- que se ha decidido que desde el punto de vista del dueño del 
        -- sistema (una empresa), las 'compra's aumentan su inventario,
        -- mientras que las 'venta's lo disminuyen.
        UPDATE "productos"
        SET stock = CASE
            WHEN p_tipo_orden = 'venta' THEN stock - p_item.cantidad
            WHEN p_tipo_orden = 'compra' THEN stock + p_item.cantidad
            ELSE stock
        END
        WHERE id = p_item.producto_id;
    END LOOP;

    -- Si todo va bien, retornamos la transacción completa.
    RETURN QUERY SELECT * FROM "transacciones" WHERE id = v_tx_id;

EXCEPTION
    -- Si ocurre una violación de la restricción CHECK (ej: stock < 0)
    WHEN check_violation THEN
        -- Lanzamos un aviso y la transacción se revierte automáticamente.
        RAISE NOTICE 'Error: La operación resultaría en stock negativo. La transacción ha sido revertida.';
        -- Retornamos un conjunto vacío para indicar que la operación falló.
        RETURN;
END;
$$ LANGUAGE plpgsql;
COMMENT ON FUNCTION nueva_transaccion(BIGINT, tipo_tx, TIMESTAMPTZ, producto_cantidad[])
IS 'Registra una nueva transacción (compra o venta) y actualiza el inventario de productos.';

-- Función y trigger para eliminar productos con stock cero.
-- Se ejecuta después de una actualización en la tabla de productos.
CREATE OR REPLACE FUNCTION eliminar_producto_sin_stock()
RETURNS TRIGGER AS $$
BEGIN
    -- Si el stock del producto actualizado es 0, se elimina.
    IF NEW.stock = 0 THEN
        DELETE FROM productos WHERE id = NEW.id;
    END IF;
    -- Para triggers AFTER, el valor de retorno es ignorado, pero se retorna NEW por convención.
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_eliminar_producto_sin_stock
AFTER UPDATE ON productos
FOR EACH ROW
EXECUTE FUNCTION eliminar_producto_sin_stock();

COMMENT ON FUNCTION eliminar_producto_sin_stock()
IS 'Elimina automáticamente un producto si su stock llega a cero después de una actualización.';