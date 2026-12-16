# M1 · Sintaxis SQL fundamental para consultar tablas

Ejercicio del curso Data Science II (Coderhouse) · **Valeria Cardozo**

## Objetivo
Practicar la extracción y manipulación de datos en una sola tabla con SQL, simulando la exploración inicial que se hace antes de modelar.

## Escenario
Tabla `ventas_tecnologia` con 18 ventas de ejemplo y las columnas `id_venta`, `producto`, `categoria`, `precio_unitario`, `cantidad`, `fecha` y `pais`. Algunas ventas tienen la categoría en NULL a propósito, para el control de calidad.

## Archivos

| Archivo | Contenido |
|---|---|
| `ejercicio_sql.ipynb` | Notebook de análisis: valida la carga, ejecuta las consultas y compara los resultados con Pandas |
| `sql_utils.py` | Funciones de conexión, consulta y validación de calidad, importadas desde el notebook |
| `ventas_tecnologia.sql` | Script de creación y carga de la tabla, dentro de una transacción |
| `consultas.sql` | Las consultas del ejercicio, cada una con la pregunta de negocio que responde |

## Consultas

| # | Tarea | Cláusulas | Resultado |
|---|---|---|---|
| 1 | Selección simple: productos y precio en orden alfabético | `SELECT`, `ORDER BY` | 18 productos |
| 2 | Filtrado crítico: ventas en Colombia con precio > 500 | `WHERE ... AND` | 4 ventas |
| 3 | Búsqueda de nulos en `categoria` | `IS NULL`, `COUNT` | 3 ventas sin categoría |
| 4 | Ingresos por categoría (`ingresos_totales`) | `SUM`, `GROUP BY`, alias | Computadoras lidera con $15,775 |
| 5 | Categorías con ingresos > $10,000 | `HAVING` | Computadoras y Celulares |

## Buenas prácticas incorporadas
- **Modularización:** la lógica técnica está en `sql_utils.py` y el notebook la importa, así que se concentra en el análisis.
- **Validación de la carga:** antes de consultar se controla el esquema, las filas, los ids duplicados, los valores imposibles y los nulos.
- **Transacciones (ACID):** la carga es atómica (`BEGIN ... COMMIT`) y el notebook muestra cómo una transacción que falla se revierte completa.
- **Idempotencia:** el script de carga empieza con `DROP TABLE IF EXISTS`, así que se puede volver a correr sin duplicar datos.
- **Validación cruzada SQL vs Pandas:** las agregaciones se recalculan con `groupby` para confirmar que los resultados coinciden.
- **Reflexión sobre el modelo:** la tabla está desnormalizada y se propone un esquema normalizado (categorías, productos, ventas).

## Cómo ejecutarlo
- **Notebook:** abrir `ejercicio_sql.ipynb` en Jupyter, VS Code o Google Colab (con `ventas_tecnologia.sql` y `sql_utils.py` en la misma carpeta) y ejecutar todas las celdas. Solo requiere Python 3 y Pandas.
- **Solo SQL:** en SQLite o DuckDB, ejecutar `ventas_tecnologia.sql` y luego `consultas.sql`.
