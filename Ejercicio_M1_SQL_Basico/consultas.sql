-- Consultas del ejercicio M1 · Sintaxis SQL fundamental (SQLite / DuckDB)
-- Ejecutar primero ventas_tecnologia.sql para crear y cargar la tabla.

-- 1. Selección simple
-- Pregunta de negocio: ¿qué productos vendemos y a qué precio? (catálogo ordenado alfabéticamente)
SELECT producto, precio_unitario
FROM ventas_tecnologia
ORDER BY LOWER(producto) ASC;  -- LOWER(): orden alfabético sin distinguir mayúsculas

-- 2. Filtrado crítico
-- Pregunta de negocio: ¿qué ventas de alto valor (precio unitario > 500) se hicieron en Colombia?
SELECT *
FROM ventas_tecnologia
WHERE pais = 'Colombia'
  AND precio_unitario > 500;

-- 3. Búsqueda de nulos
-- Pregunta de negocio: ¿hay ventas cargadas sin categoría? (control de calidad del dato)
SELECT *
FROM ventas_tecnologia
WHERE categoria IS NULL;

-- 3b. Cuántos registros sin categoría hay
SELECT COUNT(*) AS ventas_sin_categoria
FROM ventas_tecnologia
WHERE categoria IS NULL;

-- 4. Análisis de rendimiento (agregación)
-- Pregunta de negocio: ¿cuánto ingreso genera cada categoría?
SELECT categoria,
       SUM(cantidad * precio_unitario) AS ingresos_totales
FROM ventas_tecnologia
GROUP BY categoria
ORDER BY ingresos_totales DESC;

-- 5. Filtro de élite (HAVING)
-- Pregunta de negocio: ¿qué categorías superan los $10,000 de ingresos totales?
-- Se usa HAVING (no WHERE) porque el filtro es sobre un valor agregado.
SELECT categoria,
       SUM(cantidad * precio_unitario) AS ingresos_totales
FROM ventas_tecnologia
GROUP BY categoria
HAVING SUM(cantidad * precio_unitario) > 10000
ORDER BY ingresos_totales DESC;
