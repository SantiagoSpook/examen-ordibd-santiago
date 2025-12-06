DROP TABLE IF EXISTS doctor;
CREATE TABLE doctor (
  id INTEGER PRIMARY KEY,
  nombre VARCHAR,
  especialidades VARCHAR,
  sede sede_enum
);
