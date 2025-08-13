-- 1) Insertar una capacitación SOLO con campos obligatorios
SET autocommit = 0;
START TRANSACTION;

INSERT INTO capacitacion (rutcliente, dia, hora, lugar, duracion, cantidadasistentes)
VALUES ('11111111-1', 'Lunes', '09:00', 'La Cisterna', 60, 20);

SELECT * FROM capacitacion;

