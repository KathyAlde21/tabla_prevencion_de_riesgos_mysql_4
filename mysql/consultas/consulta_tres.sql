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
