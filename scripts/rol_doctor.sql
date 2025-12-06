CREATE ROLE IF NOT EXISTS 'doctor_role';
GRANT SELECT, INSERT, UPDATE ON castellanos_yanez_santiago.* TO 'doctor_role';

CREATE USER IF NOT EXISTS 'doctor_user'@'%' IDENTIFIED BY 'doctor123';
GRANT 'doctor_role' TO 'doctor_user'@'%';
SET DEFAULT ROLE 'doctor_role' FOR 'doctor_user'@'%';

FLUSH PRIVILEGES;