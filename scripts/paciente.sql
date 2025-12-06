DROP TABLE IF EXISTS paciente;
CREATE TABLE paciente (
  id INTEGER PRIMARY KEY,
  nombre VARCHAR,
  edad INTEGER,
  sexo VARCHAR,
  infoContacto INTEGER,
  seguro_id INTEGER,
  FOREIGN KEY (seguro_id) REFERENCES seguro(id)
);
