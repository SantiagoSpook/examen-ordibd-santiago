DROP TABLE IF EXISTS paciente_medicina;
CREATE TABLE paciente_medicina (
  paciente_id INTEGER,
  medicina_id INTEGER,
  FOREIGN KEY (paciente_id) REFERENCES paciente(id),
  FOREIGN KEY (medicina_id) REFERENCES medicina(id)
);
