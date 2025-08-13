-- 6) Eliminar, en UNA sola consulta, los asistentes recién ingresados
--    Lo hago dentro de transacción para poder deshacerlo después.
SET autocommit = 0;
START TRANSACTION;

DELETE FROM asistentes
WHERE capacitacion_idcapacitacion = (
  SELECT idcapacitacion FROM capacitacion ORDER BY idcapacitacion DESC LIMIT 1
);
