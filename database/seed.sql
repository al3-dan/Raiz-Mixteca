PRAGMA foreign_keys = ON;

-- Datos de demostración usados por la aplicación para mostrar la trazabilidad.
INSERT INTO productores (
    nombre,
    apellidos,
    comunidad,
    municipio,
    telefono,
    correo,
    descripcion,
    mostrar_nombre,
    mostrar_comunidad,
    mostrar_contacto,
    fecha_registro
)
VALUES (
    'Felix',
    'García',
    'Tlaxiaco',
    'Tlaxiaco',
    '5551234567',
    'felix@example.com',
    'Productor regional de la Mixteca.',
    1,
    1,
    1,
    '2026-09-26'
);

INSERT INTO productos (productor_id, nombre, tipo, descripcion)
VALUES (
    1,
    'Mezcal artesanal de agave',
    'Mezcal',
    'Mezcal elaborado artesanalmente a partir de agave de la región siguiendo técnicas tradicionales.'
);

INSERT INTO productos (productor_id, nombre, tipo, descripcion)
VALUES (
    1,
    'Miel de abeja',
    'Miel',
    'Miel artesanal producida por familia de la mixteca mediante prácticas tradicionales.'
);

INSERT INTO lotes (producto_id, codigo_lote, fecha_produccion, descripcion)
VALUES (1, 'LOT-000001', '2026-09-20', 'lote de mezcal');

INSERT INTO lotes (producto_id, codigo_lote, fecha_produccion, descripcion)
VALUES (2, 'LOT-000002', '2026-09-22', 'lote de miel');

INSERT INTO procesos (lote_id, descripcion, etapas, observaciones)
VALUES (1, 'Proceso de mezcal', 'Cosecha, cocción y destilación', 'Ninguna');

INSERT INTO procesos (lote_id, descripcion, etapas, observaciones)
VALUES (2, 'Proceso de miel', 'Origen, cosecha y envasado', 'Ninguna');
