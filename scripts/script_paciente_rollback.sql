START TRANSACTION;

INSERT INTO paciente (id, nombre, edad, sexo, infoContacto, seguro_id)
VALUES
(1, 'Paciente ERROR', 99, 'M', 5599990000, 1); 
-- ERROR INTENCIONAL: ID = 1 ya existe → PRIMARY KEY VIOLATION

INSERT INTO paciente (nombre, edad, sexo, infoContacto, seguro_id)
VALUES
('Paciente RB 1', 30, 'M', 5510002001, 1),
('Paciente RB 2', 31, 'F', 5510002002, 1),
('Paciente RB 3', 32, 'M', 5510002003, 1),
('Paciente RB 4', 33, 'F', 5510002004, 1),
('Paciente RB 5', 34, 'M', 5510002005, 1),
('Paciente RB 6', 35, 'F', 5510002006, 1),
('Paciente RB 7', 36, 'M', 5510002007, 1),
('Paciente RB 8', 37, 'F', 5510002008, 1),
('Paciente RB 9', 38, 'M', 5510002009, 1),
('Paciente RB 10',39, 'F', 5510002010, 1);

-- Este bloque nunca será ejecutado por el error anterior:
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

ROLLBACK;
