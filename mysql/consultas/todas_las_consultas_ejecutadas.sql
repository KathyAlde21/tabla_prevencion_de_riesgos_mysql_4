/* -----------------------------------------------------
            TODAS LAS CONSULTAS EJECUTADAS
------------------------------------------------------- */
-- 1) Insertar una capacitación SOLO con campos obligatorios
SET autocommit = 0;
START TRANSACTION;

INSERT INTO capacitacion (rutcliente, dia, hora, lugar, duracion, cantidadasistentes)
VALUES ('11111111-1', 'Lunes', '09:00', 'La Cisterna', 60, 20);

SELECT * FROM capacitacion;

/* ------------------------------------------------------------------ */
/* ------------------------------------------------------------------ */

-- 2) Confirmar los cambios del punto 1
COMMIT;

/* ------------------------------------------------------------------ */
/* ------------------------------------------------------------------ */

-- 3) Habilitar auto-guardado (autocommit) para "dos sentencias"
-- Activa autocommit: cada sentencia que ejecutes se confirma sola (COMMIT implícito)
SET autocommit = 1;

-- Insertar un asistente (nombre nuevo para no chocar con UNIQUE(nombres))
INSERT INTO asistentes (capacitacion_idcapacitacion, edad, nombres)
VALUES (11, 27, 'Gabriel Rivas');

-- Actualizar el RUT del cliente en la capacitación id=11
UPDATE capacitacion
SET rutcliente = '22222222-2'
WHERE idcapacitacion = 11;

/* ------------------------------------------------------------------ */
/* ------------------------------------------------------------------ */

-- 4) Dos INSERT en asistentes con TODOS los campos, en orden DESC respecto a
-- (capacitacion_idcapacitacion, edad, nombres, idasistentes):
INSERT INTO asistentes (capacitacion_idcapacitacion, edad, nombres, idasistentes)
VALUES (
  (SELECT idcapacitacion FROM capacitacion ORDER BY idcapacitacion DESC LIMIT 1),
  26, 'Bruno Salinas', DEFAULT
);

INSERT INTO asistentes (capacitacion_idcapacitacion, edad, nombres, idasistentes)
VALUES (
  (SELECT idcapacitacion FROM capacitacion ORDER BY idcapacitacion DESC LIMIT 1),
  31, 'Ximena Valdes', DEFAULT
);

-- vuelvo a dejar autocommit en 1
SET autocommit = 1;

SELECT * FROM asistentes;

/* ------------------------------------------------------------------ */
/* ------------------------------------------------------------------ */

-- 5) Actualizar la capacitación insertada para completar/ajustar campos
UPDATE capacitacion AS c
JOIN (SELECT MAX(idcapacitacion) AS id FROM capacitacion) AS t
  ON c.idcapacitacion = t.id
SET c.dia = 'Martes',
    c.hora = '10:30',
    c.lugar = 'Providencia',
    c.duracion = 90,
    c.cantidadasistentes = 25
WHERE c.idcapacitacion = t.id;

SET autocommit = 1;

SELECT * FROM capacitacion;

/* ------------------------------------------------------------------ */
/* ------------------------------------------------------------------ */

-- 6) Eliminar, en UNA sola consulta, los asistentes recién ingresados
--    Lo hago dentro de transacción para poder deshacerlo después.
SET autocommit = 0;
START TRANSACTION;

DELETE FROM asistentes
WHERE capacitacion_idcapacitacion = (
  SELECT idcapacitacion FROM capacitacion ORDER BY idcapacitacion DESC LIMIT 1
);


/* ------------------------------------------------------------------ */
/* ------------------------------------------------------------------ */

-- 7) Deshacer los cambios realizados en el punto 6 (REVERSA el DELETE)
ROLLBACK;