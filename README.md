**_<h1 align="center">:vulcan_salute: Base de Datos Asesorias Prevencion Versión 4 :computer:</h1>_**


**<h3>:blue_book: Contexto de la Actividad:</h3>**

<p>Una empresa de asesorías en prevención de riesgos necesita contar con un sistema de información que le permita administrar los principales procesos que se llevan a cabo en ella día a día.</p>
<p>En la unidad anterior, una de las clases más reconocidas fue la clase “Capacitacion”, la que se podía estar asociada a uno o varios asistentes a la instancia. Un modelo de datos que representa esta realidad es el siguiente:</p>

<img src="./img/wireframes/wireframe_bbdd.jpg" alt="Wireframe Base de Datos" style="width: 80%;">

**<h3>:orange_book: Requerimientos:</h3>**

<p>Realice las siguientes consultas sobre la tabla:</p>
<ul>
    <li>Genere una consulta que permita insertar un registro en la tabla de capacitaciones, indicando solo los campos que son obligatorios a la consulta.</li>
    <li>Incluya una sentencia que confirme los cambios incorporados en la sentencia anterior.</li>
    <li>Agregue una consulta o instrucción que habilite el auto guardado de instrucciones para un total de dos sentencias.</li>
    <li>Agregue dos consultas para insertar un registro en la tabla de asistentes en cada una. Incluya en la consulta todos los campos de la tabla en orden descendente respecto de como aparece en la definición de la tabla. Asocie estos registros a la capacitación creada en el ítem 1 de este ejercicio.</li>
    <li>Genere una consulta de actualización del registro insertado en la tabla de capacitaciones, que permita darles valores a los campos que no fueron considerados en la consulta original.</li>
    <li>Genere una consulta que permita eliminar los asistentes anteriormente ingresados, pero en una sola consulta.</li>
    <li>Agregue una consulta para deshacer los cambios realizados.</li>
</ul>

**<h3>:green_book: Construcción de la Base de Datos:</h3>**

<p>Creando la base de datos con las tablas ventas y clientes:</p>

```SQL
CREATE TABLE capacitacion (
	idcapacitacion INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
  rutcliente VARCHAR(15) NOT NULL CHECK (rutcliente REGEXP '^[0-9]{7,8}-[1-9kK]{1}$'),
  dia VARCHAR(10) NOT NULL,
  hora CHAR(5) NOT NULL CHECK (hora REGEXP '^[0-2][0-9]:[0-5][0-9]'),
  lugar VARCHAR(50) NOT NULL,
  duracion INT NOT NULL,
  cantidadasistentes INT NOT NULL
);

CREATE TABLE asistentes (
	idasistentes INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
  nombres VARCHAR(100) NOT NULL,
  edad INT NOT NULL,
  capacitacion_idcapacitacion INT NOT NULL
);

ALTER TABLE asistentes
ADD CONSTRAINT asistentes_nombres_uk UNIQUE (nombres);

ALTER TABLE asistentes
ADD CONSTRAINT asistentes_capacitacion_fk 
FOREIGN KEY ( capacitacion_idcapacitacion )
REFERENCES capacitacion ( idcapacitacion );
```

<p>Alimentando tabla capacitacion:</p>

```SQL
INSERT INTO capacitacion (idcapacitacion, rutcliente, dia, hora, lugar, duracion, cantidadasistentes) 
VALUES
	(1,'12345678-9','Lunes','09:00','Santiago Centro',60,25),
	(2,'98765432-K','Martes','10:30','Providencia',45,15),
	(3,'11223344-5','Miércoles','14:00','Las Condes',90,40),
	(4,'55667788-2','Jueves','16:15','La Florida',30,12),
	(5,'33445566-K','Viernes','08:45','Ñuñoa',120,60),
	(6,'77889900-1','Sábado','11:00','Vitacura',50,20),
	(7,'44556677-3','Domingo','15:30','Maipú',75,18),
	(8,'22334455-4','Lunes','13:00','Peñalolén',40,8),
	(9,'99887766-K','Miércoles','09:45','San Bernardo',110,35),
	(10,'66778899-7','Viernes','17:00','Puente Alto',55,22),
	(11,'11111111-1','Lunes','12:30','Quilicura',50,14),
	(12,'22222222-2','Martes','18:00','Independencia',75,28),
	(13,'33333333-3','Jueves','07:45','La Reina',40,9);
```

<p>Alimentando tabla asistentes:</p>

```SQL
INSERT INTO asistentes (idasistentes, nombres, edad, capacitacion_idcapacitacion) 
VALUES
	(1, 'Carlos Muñoz', 28, 1),
	(2, 'Fernanda Soto', 35, 1),
	(3, 'Luis Herrera', 42, 2),
	(4, 'Valentina Rojas', 31, 2),
	(5, 'Jorge Martínez', 27, 3),
	(6, 'Camila González', 24, 3),
	(7, 'Rodrigo Pérez', 39, 4),
	(8, 'Paula Contreras', 33, 5),
	(9, 'Andrés Silva', 29, 5),
	(10, 'Daniela Torres', 26, 6),
	(11, 'Matías Fuentes', 37, 7),
	(12, 'María López', 41, 8),
	(13, 'Sebastián Vega', 30, 9),
	(14, 'Claudia Pizarro', 34, 10),
	(15, 'Ignacio Fernández', 32, 10),
	(16,'Tomás Núñez',25,1),
	(17,'Francisca Araya',36,3),
	(18,'Pablo Cáceres',29,5),
	(19,'Josefa Medina',33,7),
	(20,'Felipe Garrido',27,10);
```

**<h3>📁 Estructura del Proyecto:</h3>**

```
📁asesorias_prevencion_riesgos_2
├── README.md
└── 📁img
│    ├── 📁wireframes
│    │   └── wireframe_bbdd.jpg
│    ├── consulta_uno.sql
│    ├── consulta_dos.sql
│    ├── consulta_tres.sql
│    ├── consulta_tres_ejecutada.sql
│    ├── consulta_cuatro_ejecutada.sql
│    ├── consulta_cinco_ejecutada.sql
│    ├── consulta_seis_ejecutada.sql
│    ├── consulta_siete_ejecutada.sql
│    └── eer_diagram.jpg
└── 📁mysql
    ├── eer_diagram.mwb
    ├── 📁consultas
    │   ├── consulta_uno.sql
    │   ├── consulta_uno_con_registros.sql
    │   ├── consulta_dos.sql
    │   ├── consulta_tres.sql
    │   ├── consulta_cuatro.sql
    │   ├── consulta_cuatro_con_registros.sql
    │   ├── consulta_cinco.sql
    │   ├── consulta_cinco_con_registros.sql
    │   ├── consulta_seis.sql    
    │   └── consulta_siete.sql
    ├── 📁tabla_capacitaciones
    │   ├── tabla_capacitaciones.sql
    │   └── alimentando_tabla_capacitaciones.sql
    └── 📁tabla_asistentes
        ├── tabla_asistentes.sql
        └── alimentando_tabla_asistentes.sql
```

**<h3>:blue_book: Consultas ejecutadas:</h3>**

1. Insertar una capacitación SOLO con campos obligatorios:

```SQL
SET autocommit = 0;
START TRANSACTION;

INSERT INTO capacitacion (rutcliente, dia, hora, lugar, duracion, cantidadasistentes)
VALUES ('11111111-1', 'Lunes', '09:00', 'La Cisterna', 60, 20);
```
<img src="./img/consulta_uno.jpg" alt="consulta uno" style="width: 80%;">

2. Confirmar los cambios del punto 1:

```SQL
COMMIT;
```
<img src="./img/consulta_dos.jpg" alt="consulta dos" style="width: 80%;">

3. Habilitar auto-guardado (autocommit) para "dos sentencias":

```SQL
SET autocommit = 1;
```
<img src="./img/consulta_tres.jpg" alt="consulta tres" style="width: 80%;">

4. Dos INSERT en asistentes con TODOS los campos, en orden DESC respecto a (capacitacion_idcapacitacion, edad, nombres, idasistentes):

```SQL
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
```
<img src="./img/consulta_cuatro.jpg" alt="consulta cuatro" style="width: 80%;">

5. Actualizar la capacitación insertada para completar/ajustar campos

```SQL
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
```
<img src="./img/consulta_cinco.jpg" alt="consulta cinco" style="width: 80%;">

6. Eliminar, en UNA sola consulta, los asistentes recién ingresados, lo hago dentro de transacción para poder deshacerlo después.

```SQL
SET autocommit = 0;
START TRANSACTION;

DELETE FROM asistentes
WHERE capacitacion_idcapacitacion = (
  SELECT idcapacitacion FROM capacitacion ORDER BY idcapacitacion DESC LIMIT 1
);
```
<img src="./img/consulta_seis.jpg" alt="consulta seis" style="width: 80%;">

7. Deshacer los cambios realizados en el punto 6 (REVERSA el DELETE)

```SQL
ROLLBACK;
```
<img src="./img/consulta_siete.jpg" alt="consulta siete" style="width: 80%;">

**<h3>:book: EER Diagram:</h3>**

<img src="./img/eer_diagram.jpg" alt="EER Diagram" style="width: 40%;">
