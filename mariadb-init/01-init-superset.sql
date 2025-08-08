-- Configuración inicial de MariaDB para Superset
-- Este script se ejecuta automáticamente al crear el contenedor de MariaDB

-- Configurar charset y collation para la base de datos superset
ALTER DATABASE superset CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Otorgar privilegios completos al usuario superset
GRANT ALL PRIVILEGES ON superset.* TO 'superset'@'%';
FLUSH PRIVILEGES;

-- Configuraciones de rendimiento para MariaDB
SET GLOBAL innodb_buffer_pool_size = 268435456;  -- 256MB
SET GLOBAL max_connections = 200;
SET GLOBAL query_cache_size = 67108864;  -- 64MB
SET GLOBAL query_cache_type = 1;

-- Mostrar información de la configuración
SELECT 
    'Database superset configured successfully' as status,
    @@character_set_database as charset,
    @@collation_database as collation;
