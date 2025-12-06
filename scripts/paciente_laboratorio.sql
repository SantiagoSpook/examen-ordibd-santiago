DROP TABLE IF EXISTS paciente_doctor;
CREATE TABLE paciente_doctor (
  doctor_id INTEGER,
  paciente_id INTEGER,
  FOREIGN KEY (doctor_id) REFERENCES doctor(id),
  FOREIGN KEY (paciente_id) REFERENCES paciente(id)
);
