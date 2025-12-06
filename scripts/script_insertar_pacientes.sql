INSERT INTO paciente (nombre, edad, sexo, infoContacto, seguro_id)
VALUES
('Paciente 1', 30, 'M', 5510000001, 1),
('Paciente 2', 31, 'F', 5510000002, 1),
('Paciente 3', 32, 'M', 5510000003, 1),
('Paciente 4', 33, 'F', 5510000004, 1),
('Paciente 5', 34, 'M', 5510000005, 1),
('Paciente 6', 35, 'F', 5510000006, 1),
('Paciente 7', 36, 'M', 5510000007, 1),
('Paciente 8', 37, 'F', 5510000008, 1),
('Paciente 9', 38, 'M', 5510000009, 1),
('Paciente 10',39, 'F', 5510000010, 1);

INSERT INTO paciente_doctor (doctor_id, paciente_id)
VALUES
(1, LAST_INSERT_ID() - 9),
(2, LAST_INSERT_ID() - 8),
(3, LAST_INSERT_ID() - 7),
(4, LAST_INSERT_ID() - 6),
(5, LAST_INSERT_ID() - 5),
(6, LAST_INSERT_ID() - 4),
(7, LAST_INSERT_ID() - 3),
(8, LAST_INSERT_ID() - 2),
(9, LAST_INSERT_ID() - 1),
(10, LAST_INSERT_ID());
