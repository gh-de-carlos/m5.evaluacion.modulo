# Evaluación del módulo

Por Carlos Pizarro Morales

> NOTA: Si estás evaluando la parte 2 de este proyecto, en la que se solicitó un detalle de los motivos tras la implementación, eso está en el archivo [`DOCS.md`](./DOCS.md)

## Diagrama ER:

<img src="erd.svg" style="display: block; width: 90%; margin: 0 auto" alt="diagrama-ER"/>

## Objetivo

El objetivo de esta actividad es que puedas diseñar y desarrollar un sistema de gestión de inventario para una empresa que utiliza una base de datos relacional para almacenar y consultar información sobre productos, proveedores y transacciones. Además, aprenderás cómo manejar transacciones, restricciones de integridad referencial, y consultas complejas utilizando SQL.

## Contexto

En una empresa de ventas, es necesario gestionar un inventario de productos que se van almacenando en diferentes proveedores, y a su vez, realizar transacciones de compra y venta. Para esto, se utiliza una base de datos relacional (RDBMS) para organizar toda la información de manera estructurada. El sistema debe permitir agregar productos, actualizar el inventario, registrar compras y ventas, y consultar los datos de manera eficiente.

## Requisitos del Proyecto

### 1. Diseño del Modelo Relacional

- Crea un modelo de datos para representar la siguiente información:
  - Productos: nombre, descripción, precio, cantidad en inventario.
  - Proveedores: nombre, dirección, teléfono, email.
  - Transacciones: tipo (compra o venta), fecha, cantidad, id de producto, id de proveedor.
- Utiliza el modelo Entidad-Relación (ER) para abstraer las entidades y sus relaciones, y luego tradúcelas al modelo relacional.
- Asegúrate de identificar claves primarias y foráneas para establecer la integridad referencial entre las tablas.

### 2. Creación de la Base de Datos y Tablas

- Utiliza SQL para crear las tablas productos, proveedores y transacciones en la base de datos.
- Define las restricciones de nulidad, llaves primarias y llaves foráneas para garantizar la integridad de los datos.
- Establece el tipo de dato adecuado para cada atributo (por ejemplo, VARCHAR, INT, DECIMAL).

### 3. Consultas Básicas

- Realiza consultas básicas utilizando el lenguaje SQL:
  - Recupera todos los productos disponibles en el inventario.
  - Recupera todos los proveedores que suministran productos específicos.
  - Consulta las transacciones realizadas en una fecha específica.
  - Realiza consultas de selección con funciones de agrupación, como COUNT() y SUM(), para calcular el número total de productos vendidos o el valor total de las compras.

### 4. Manipulación de Datos (DML)

- Inserta datos en las tablas productos, proveedores y transacciones.
- Actualiza la cantidad de inventario de un producto después de una venta o compra.
- Elimina un producto de la base de datos si ya no está disponible.
- Asegúrate de aplicar integridad referencial al actualizar o eliminar registros relacionados.

### 5. Transacciones SQL

- Realiza una transacción para registrar una compra de productos. Utiliza el comando BEGIN TRANSACTION, COMMIT y ROLLBACK para asegurar que los cambios se apliquen correctamente.
- Asegúrate de que los cambios en la cantidad de inventario y las transacciones se realicen de forma atómica.
- Utiliza el modo AUTOCOMMIT para manejar operaciones individuales si es necesario.

### 6. Consultas Complejas

- Realiza una consulta que recupere el total de ventas de un producto durante el mes anterior.
- Utiliza JOINs (INNER, LEFT) para obtener información relacionada entre las tablas productos, proveedores y transacciones.
- Implementa una consulta con subconsultas (subqueries) para obtener productos que no se han vendido durante un período determinado.

### 7. Normalización y Desnormalización

- Asegúrate de que las tablas estén normalizadas hasta la tercera forma normal (3NF) para evitar redundancias y asegurar la integridad de los datos.
- Si es necesario, discute en tu informe los casos en los que la desnormalización podría ser útil para mejorar el rendimiento de las consultas.

### 8. Manejo de Excepciones y Restricciones

- Implementa restricciones en los campos de las tablas para garantizar que los datos ingresados sean válidos (por ejemplo, asegurando que la cantidad de inventario no sea negativa o que los precios sean mayores que cero).
- Utiliza el comando TRY/CATCH para manejar excepciones en caso de errores durante las transacciones.

### 9. Documentación

- Documenta el proceso de creación del modelo de datos y las decisiones tomadas al diseñar las tablas, restricciones y relaciones entre entidades.
- Incluye una breve explicación de la normalización aplicada en el modelo de datos y su impacto en la estructura de la base de datos.
- Presenta ejemplos de las consultas SQL utilizadas y explica cómo funcionan.

## Cómo leer y ejecutar.

Primero, puedes comenzar por la revisión del diagrama ER junto a una justificación inicial de las decisiones tomadas en este mismo archivo, en la sección [Modelado ER](#modelado-er).

Luego, el código SQL se entrega en 3 archivos separados para separar por intereses:

1.  **`01-crea-objetos.sql`**: Define la estructura de la base de datos, tablas, funciones y triggers.
2.  **`02-inserciones.sql`**: Contiene los datos de prueba para poblar las tablas.
3.  **`03-consultas.sql`**: Incluye las consultas para probar la funcionalidad y obtener información.

Puedes ejecutar estos archivos en orden (`01`, `02`, `03`) en `psql` o en un cliente de base de datos como pgAdmin.

Finalmente, puedes leer el archivo `DOCS.md` que alberga la segunda evaluación, que es un detalle exhaustivo de las decisiones que se tomaron para crear este código.
