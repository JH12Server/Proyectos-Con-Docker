-- Script de inicialización para crear bases de datos adicionales
-- Esta base de datos será creada automáticamente para instipp_project

-- Las siguientes bases de datos y usuarios se crearán:
-- - instipp_db (usuario: django_user)
-- - majosport_db (usuario: django_user)

CREATE DATABASE IF NOT EXISTS majosport_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Dar permisos al usuario django_user en ambas bases de datos
GRANT ALL PRIVILEGES ON instipp_db.* TO 'django_user'@'%';
GRANT ALL PRIVILEGES ON majosport_db.* TO 'django_user'@'%';

FLUSH PRIVILEGES;
