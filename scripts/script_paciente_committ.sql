START TRANSACTION;

INSERT INTO paciente (nombre, edad, sexo, infoContacto, seguro_id)
VALUES
('Paciente TX 1', 30, 'M', 5510001001, 1),
('Paciente TX 2', 31, 'F', 5510001002, 1),
('Paciente TX 3', 32, 'M', 5510001003, 1),
('Paciente TX 4', 33, 'F', 5510001004, 1),
('Paciente TX 5', 34, 'M', 5510001005, 1),
('Paciente TX 6', 35, 'F', 5510001006, 1),
('Paciente TX 7', 36, 'M', 5510001007, 1),
('Paciente TX 8', 37, 'F', 5510001008, 1),
('Paciente TX 9', 38, 'M', 5510001009, 1),
('Paciente TX 10',39, 'F', 5510001010, 1);

SET @p_start := LAST_INSERT_ID();

INSERT INTO paciente_doctor (doctor_id, paciente_id)
VALUES
(1, @p_start - 9),
(2, @p_start - 8),
(3, @p_start - 7),
(4, @p_start - 6),
(5, @p_start - 5),
(6, @p_start - 4),
(7, @p_start - 3),
(8, @p_start - 2),
(9, @p_start - 1),
(10, @p_start);

COMMIT;
