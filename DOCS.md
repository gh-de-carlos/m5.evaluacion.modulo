# Documentación del Proyecto: Sistema de Gestión de Inventario

## 1. Introducción

Este documento detalla las decisiones de diseño e implementación para el sistema de gestión de inventario, construido sobre una base de datos PostgreSQL. El objetivo es proporcionar una visión clara de la arquitectura, la lógica de negocio y las justificaciones técnicas detrás de cada componente del proyecto, en línea con los requisitos establecidos en `README.md`.

## 2. Estructura del Proyecto

Para mejorar la modularidad, el mantenimiento y la claridad del código, el proyecto se ha organizado en tres archivos SQL principales:

-   **`01-crea-objetos.sql`**: Es el núcleo del sistema. Define la estructura completa de la base de datos, incluyendo tablas, tipos de datos personalizados (`ENUM`), funciones transaccionales y triggers para la automatización de tareas. Centralizar la definición de objetos en un solo lugar asegura que la base de datos se pueda recrear de manera consistente.
-   **`02-inserciones.sql`**: Contiene un conjunto de datos de prueba para poblar la base de datos. Separar los datos de la estructura permite modificar o recargar los datos de prueba sin alterar el esquema de la base de datos.
-   **`03-consultas.sql`**: Sirve como un catálogo de consultas SQL para interactuar con los datos. Incluye desde consultas básicas para la recuperación de información hasta análisis complejos, demostrando cómo explotar los datos almacenados.

Esta separación de responsabilidades es una buena práctica que facilita la revisión y el desarrollo iterativo del sistema.

## 3. Diseño del Modelo de Datos y Normalización

El modelo relacional se diseñó para garantizar la integridad de los datos y evitar la redundancia, siguiendo los principios de la normalización.

-   **Entidades Principales**: Se identificaron tres entidades principales: `empresas`, `productos` y `transacciones`.
-   **Tabla de Enlace (`transacciones_productos`)**: Para resolver la relación de muchos a muchos (N:M) entre `transacciones` y `productos` (una transacción puede incluir múltiples productos y un producto puede estar en múltiples transacciones), se creó la tabla de enlace `transacciones_productos`.
-   **Normalización (3NF)**: El esquema cumple con la Tercera Forma Normal (3NF):
    1.  **1NF**: Todos los valores de las columnas son atómicos.
    2.  **2NF**: No hay dependencias parciales. Por ejemplo, en `transacciones_productos`, la cantidad depende de la clave primaria completa (`transaccion_id`, `producto_id`), no de una parte de ella.
    3.  **3NF**: No hay dependencias transitivas. Por ejemplo, el nombre de la empresa está en la tabla `empresas` y no se repite en `transacciones`, que solo almacena el `empresa_id`. Esto evita anomalías de actualización.

Esta estructura normalizada es fundamental para mantener la consistencia de los datos a largo plazo.

## 4. Implementación y Decisiones de Diseño

A continuación, se detallan las decisiones clave tomadas durante la implementación.

### Atomicidad con la Función `nueva_transaccion`

Para manejar las operaciones de compra y venta, se creó la función `nueva_transaccion`. Esta decisión se tomó por varias razones:
-   **Atomicidad**: La función completa se ejecuta como una única transacción. Si cualquier paso falla (por ejemplo, si el stock se vuelve negativo), todos los cambios anteriores se revierten (`ROLLBACK`) automáticamente. Esto garantiza que la base de datos nunca quede en un estado inconsistente.
-   **Encapsulación**: La lógica de negocio (insertar la transacción, actualizar el stock) está encapsulada en un solo lugar, en lugar de estar dispersa en la aplicación. Esto facilita el mantenimiento y reduce la probabilidad de errores.
-   **Reusabilidad**: La función puede ser llamada desde cualquier cliente o aplicación sin necesidad de reescribir la lógica transaccional.

### Integridad de Datos

Se implementaron varias restricciones para asegurar la calidad de los datos:
-   **`ENUM` para `tipo_tx`**: Se creó un tipo `ENUM` (`'compra'`, `'venta'`) para la columna `transacciones.tipo`. Esto es más robusto y eficiente que usar un `CHECK` con cadenas de texto, ya que garantiza que solo los valores definidos puedan ser insertados a nivel de tipo de dato.
-   **Restricciones `CHECK`**: Se utilizaron para validar reglas de negocio, como `precio > 0` y `stock >= 0` en la tabla `productos`. Esto previene la inserción de datos ilógicos.
-   **Claves Foráneas (`FOREIGN KEY`)**: Definen las relaciones entre tablas y aseguran la integridad referencial. El uso de `ON DELETE CASCADE` propaga la eliminación de una empresa o transacción a sus registros dependientes, manteniendo la consistencia.

### Automatización con Triggers

Se utilizaron triggers para automatizar tareas repetitivas y mantener la consistencia de los datos sin intervención manual.
-   **`set_updated_at()`**: Este trigger actualiza automáticamente el campo `updated_at` cada vez que se modifica una fila. Es una práctica estándar para auditoría y seguimiento de cambios.
-   **`eliminar_producto_sin_stock()`**: Este trigger se dispara después de una actualización en `productos`. Si el stock de un producto llega a cero, la fila se elimina automáticamente. Esto automatiza la limpieza del inventario, cumpliendo con un requisito clave del proyecto.

### Manejo de Excepciones

La función `nueva_transaccion` incluye un bloque `EXCEPTION` para manejar errores de forma controlada. Específicamente, si una actualización de stock viola la restricción `CHECK` (stock negativo), se captura la excepción `check_violation`. En lugar de un error genérico de la base de datos, se emite un aviso claro (`RAISE NOTICE`) y la transacción se revierte limpiamente.

### Documentación en la Base de Datos

Se hizo un uso extensivo del comando `COMMENT ON` para documentar tablas, columnas y funciones directamente en la base de datos. Esta práctica es invaluable, ya que permite a cualquier desarrollador (o a uno mismo en el futuro) entender el propósito de cada objeto de la base de datos simplemente inspeccionando su metadata.
