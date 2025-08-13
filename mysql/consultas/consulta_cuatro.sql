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