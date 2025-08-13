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