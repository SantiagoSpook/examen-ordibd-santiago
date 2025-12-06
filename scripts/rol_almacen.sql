CREATE ROLE IF NOT EXISTS 'aux_almacen_role';
GRANT SELECT, INSERT, UPDATE, DELETE ON castellanos_yanez_santiago.* TO 'aux_almacen_role';

CREATE USER IF NOT EXISTS 'aux_almacen_user'@'%' IDENTIFIED BY 'aux123';
GRANT 'aux_almacen_role' TO 'aux_almacen_user'@'%';
SET DEFAULT ROLE 'aux_almacen_role' FOR 'aux_almacen_user'@'%';

FLUSH PRIVILEGES;
