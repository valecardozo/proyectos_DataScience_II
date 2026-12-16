# Proyectos · Data Science II – Coderhouse

**Valeria Cardozo**

Repositorio con las entregas del curso Data Science II (Machine Learning para la Ciencia de Datos) de Coderhouse, desarrolladas en Python y SQL. Continúa el trabajo de [Proyectos · Data Science I](https://github.com/valecardozo/proyectos_DataScience_I).

## Contenidos del curso

Bases de datos relacionales y modelado, adquisición de datos (archivos y APIs), pipelines de ingesta y limpieza, SQL analítico con DuckDB, Polars, preprocesamiento y modelado con Scikit-Learn, visualización y storytelling, datos espaciales y análisis de correlación.

## Entregas

| Carpeta | Entrega | Contenido |
|---|---|---|
| [`Ejercicio_M1_Repaso_Python`](Ejercicio_M1_Repaso_Python/) | M1 · Repaso de Python para análisis de datos | Tipos básicos, bucles y condicionales, diccionarios y la función `resumen_estadistico`, más los extras de modularización con `.py` y comparación con Pandas |
| [`Ejercicio_M1_SQL_Basico`](Ejercicio_M1_SQL_Basico/) | M1 · Sintaxis SQL fundamental para consultar tablas | `SELECT`, `WHERE`, `IS NULL`, `GROUP BY` y `HAVING` en SQLite, con validación de la carga, transacciones y comparación con Pandas |

## Estructura

```
proyectos_DataScience_II/
├── data/                          # Datasets compartidos por las entregas (cuando correspondan)
├── Ejercicio_M1_Repaso_Python/    # Una carpeta por entrega, con su notebook y su README
├── Ejercicio_M1_SQL_Basico/
├── requirements.txt
└── README.md
```

Para agregar una entrega nueva: crear una carpeta con su nombre (`Ejercicio_M<n>_...` o `PreEntrega_M<n>_...`), poner adentro el notebook (que lee los datos desde `../data/`) y sumar una fila a la tabla de entregas.

## Requisitos

```bash
pip install -r requirements.txt
```
