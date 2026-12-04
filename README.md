# Gestion Hotelera, Reservas y Consumos en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** desarrollado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a un sistema de gestion hotelera que administra hoteles, habitaciones, huespedes, reservas, detalle de reservas, estancias, servicios adicionales y consumos.

## En Que Consiste el Trabajo

El trabajo consiste en transformar el modelo de datos desnormalizado en un esquema relacional en **Tercera Forma Normal (3FN)** e implementarlo en SQL para definir la estructura y manipular los registros del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `hoteleriayreservas_3fn` y de sus 8 tablas (`Hoteles`, `Habitaciones`, `Huespedes`, `Reservas`, `Detalle_Reservas`, `Estancias`, `Servicios_Adicionales` y `Consumo`), estableciendo claves primarias simples y compuestas, claves foraneas (`FK`), restricciones `NOT NULL` y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre hoteles, habitaciones, huespedes, reservas, estancias, servicios adicionales y consumos registrados.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones logicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NOT NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada del estado de reservas y tarifas de habitaciones, y eliminacion puntual de registros en `Consumo` manteniendo la coherencia del modelo.


<img width="297" height="77" alt="7" src="https://github.com/user-attachments/assets/4f0909f6-300f-4a0b-808f-258afac24c18" />
