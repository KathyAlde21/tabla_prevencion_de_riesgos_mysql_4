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