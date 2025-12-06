CREATE ROLE IF NOT EXISTS 'enfermero_role';
GRANT SELECT ON castellanos_yanez_santiago.* TO 'enfermero_role';

CREATE USER IF NOT EXISTS 'enfermero_user'@'%' IDENTIFIED BY 'enfermero123';
GRANT 'enfermero_role' TO 'enfermero_user'@'%';
SET DEFAULT ROLE 'enfermero_role' FOR 'enfermero_user'@'%';

FLUSH PRIVILEGES;
