"""Funciones auxiliares para el ejercicio M1 · Sintaxis SQL fundamental.

Separan la lógica técnica (conexión, carga, validación) del análisis del notebook.
"""
import sqlite3
import pandas as pd

COLUMNAS_ESPERADAS = ["id_venta", "producto", "categoria", "precio_unitario",
                      "cantidad", "fecha", "pais"]


def crear_conexion(ruta_script):
    """Crea una base SQLite en memoria y ejecuta el script SQL de creación y carga.

    La base se arma de cero en cada llamada, así el proceso es reproducible.
    """
    conn = sqlite3.connect(":memory:")
    with open(ruta_script, encoding="utf-8") as f:
        conn.executescript(f.read())
    return conn


def consulta(conn, sql):
    """Ejecuta una consulta SQL y devuelve el resultado como DataFrame."""
    return pd.read_sql_query(sql, conn)


def validar_carga(conn, tabla="ventas_tecnologia"):
    """Controles de calidad de la tabla antes de analizarla.

    Devuelve un diccionario con el resultado de cada control.
    """
    columnas = [fila[1] for fila in conn.execute(f"PRAGMA table_info({tabla})")]
    total, ids_unicos = conn.execute(
        f"SELECT COUNT(*), COUNT(DISTINCT id_venta) FROM {tabla}").fetchone()
    valores_invalidos = conn.execute(
        f"SELECT COUNT(*) FROM {tabla} WHERE precio_unitario <= 0 OR cantidad <= 0").fetchone()[0]
    nulos = {col: conn.execute(
        f"SELECT COUNT(*) FROM {tabla} WHERE {col} IS NULL").fetchone()[0] for col in columnas}
    return {
        "esquema_correcto": columnas == COLUMNAS_ESPERADAS,
        "filas": total,
        "ids_sin_duplicar": total == ids_unicos,
        "valores_invalidos": valores_invalidos,
        "nulos_por_columna": {col: n for col, n in nulos.items() if n > 0},
    }
