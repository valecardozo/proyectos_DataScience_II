-- Creación y carga de la tabla de ejemplo ventas_tecnologia (SQLite / DuckDB)
-- La carga va dentro de una transacción (BEGIN ... COMMIT): o se cargan todas las filas o ninguna (atomicidad, ACID).
-- DROP TABLE IF EXISTS hace que el script sea idempotente: correrlo de nuevo no duplica registros.
BEGIN TRANSACTION;

DROP TABLE IF EXISTS ventas_tecnologia;

CREATE TABLE ventas_tecnologia (
    id_venta        INTEGER PRIMARY KEY,
    producto        TEXT    NOT NULL,
    categoria       TEXT,              -- puede venir NULL (error de carga)
    precio_unitario REAL    NOT NULL CHECK (precio_unitario > 0),
    cantidad        INTEGER NOT NULL CHECK (cantidad > 0),
    fecha           DATE    NOT NULL,
    pais            TEXT    NOT NULL
);

INSERT INTO ventas_tecnologia (id_venta, producto, categoria, precio_unitario, cantidad, fecha, pais) VALUES
(1,  'Notebook Lenovo IdeaPad', 'Computadoras', 750.00, 4,  '2026-01-05', 'Colombia'),
(2,  'Mouse Logitech M170',     'Accesorios',    15.00, 40, '2026-01-06', 'México'),
(3,  'Monitor Samsung 24"',     'Monitores',    180.00, 10, '2026-01-08', 'Argentina'),
(4,  'iPhone 15',               'Celulares',    999.00, 3,  '2026-01-10', 'Colombia'),
(5,  'Teclado Redragon K552',   'Accesorios',    45.00, 25, '2026-01-12', 'Chile'),
(6,  'MacBook Air M3',          'Computadoras', 1199.00, 5, '2026-01-15', 'México'),
(7,  'Auriculares Sony WH-1000XM5', NULL,       350.00, 6,  '2026-01-18', 'Colombia'),
(8,  'Samsung Galaxy S24',      'Celulares',    850.00, 5,  '2026-01-20', 'Uruguay'),
(9,  'Monitor LG UltraWide 34"','Monitores',    520.00, 3,  '2026-01-22', 'Colombia'),
(10, 'Webcam Logitech C920',    'Accesorios',    70.00, 15, '2026-01-25', 'Argentina'),
(11, 'Tablet iPad 10',          NULL,           499.00, 2,  '2026-01-27', 'Chile'),
(12, 'Notebook HP Pavilion',    'Computadoras', 680.00, 6,  '2026-02-02', 'Uruguay'),
(13, 'Motorola Edge 40',        'Celulares',    450.00, 8,  '2026-02-04', 'Colombia'),
(14, 'Pendrive Kingston 64GB',  'Accesorios',     9.50, 60, '2026-02-07', 'México'),
(15, 'Monitor Dell 27"',        'Monitores',    310.00, 7,  '2026-02-10', 'Chile'),
(16, 'Smartwatch Garmin Venu',  NULL,           420.00, 3,  '2026-02-12', 'Argentina'),
(17, 'Notebook Dell XPS 13',    'Computadoras', 1350.00, 2, '2026-02-15', 'Colombia'),
(18, 'Disco SSD Samsung 1TB',   'Accesorios',    95.00, 20, '2026-02-18', 'Uruguay');

COMMIT;
