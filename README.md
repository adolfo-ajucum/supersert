# Apache Superset con MariaDB

Este proyecto contiene la configuración Docker para ejecutar Apache Superset con drivers de MariaDB.

## Requisitos

- Docker Engine 20.10+ 
- Docker Compose v2 (integrado en Docker Desktop o Docker Engine)
- Sistema operativo: Linux, macOS, o Windows con WSL2

**Nota**: Este proyecto usa `docker compose` (v2) en lugar del obsoleto `docker-compose` (v1).

## Archivos incluidos

- `Dockerfile`: Imagen personalizada de Superset con drivers de MariaDB
- `docker-compose.yml`: Configuración para ejecutar Superset y MariaDB
- `superset_config.py`: Configuración de Superset para conectarse a MariaDB
- `init_superset.sh`: Script de inicialización automática
- `troubleshoot.sh`: Script de diagnóstico y solución de problemas
- `quick-commands.sh`: Comandos rápidos para gestión del proyecto

## Drivers de MariaDB incluidos

El Dockerfile instala los siguientes drivers y dependencias:

- `mysqlclient`: Driver nativo de MySQL/MariaDB para Python
- `PyMySQL`: Driver puro de Python para MySQL/MariaDB
- `mariadb`: Driver oficial de MariaDB para Python
- Librerías del sistema necesarias para compilar los drivers

## Cómo usar

### Opción 1: Comandos rápidos (Recomendado)

```bash
# Hacer ejecutable el script
chmod +x quick-commands.sh

# Ver ayuda
./quick-commands.sh

# Iniciar servicios
./quick-commands.sh start

# Inicializar Superset (primera vez)
./quick-commands.sh init

# Ver logs
./quick-commands.sh logs
```

### Opción 2: Docker Compose manual

### 1. Construir y ejecutar con docker compose

```bash
# Construir las imágenes
docker compose build

# Ejecutar los servicios
docker compose up -d

# Ver los logs
docker compose logs -f superset
```

### 2. Inicializar Superset (primera vez)

```bash
# Ejecutar el script de inicialización dentro del contenedor
docker compose exec superset /app/init_superset.sh
```

### 3. Acceder a Superset

- URL: http://localhost:8088
- Usuario: admin
- Contraseña: admin

## Configuración de conexión a MariaDB

Para conectar Superset a una base de datos MariaDB externa:

1. Ve a Sources → Databases
2. Añade una nueva base de datos
3. Usa la URI de conexión: `mysql+pymysql://usuario:contraseña@host:puerto/database`

Ejemplo:
```
mysql+pymysql://root:password@mariadb:3306/mi_database
```

## Variables de entorno

Puedes personalizar la configuración modificando las variables en `docker-compose.yml`:

- `MYSQL_ROOT_PASSWORD`: Contraseña del root de MariaDB
- `MYSQL_DATABASE`: Nombre de la base de datos de Superset
- `MYSQL_USER`: Usuario de la base de datos
- `MYSQL_PASSWORD`: Contraseña del usuario

## Servicios

- **MariaDB**: Puerto 3306 (expuesto en localhost:3306)
- **Superset**: Puerto 8088 (expuesto en localhost:8088)

## Volúmenes

- `mariadb_data`: Persistencia de datos de MariaDB

## Comandos útiles

```bash
# Parar los servicios
docker compose down

# Parar y eliminar volúmenes (¡cuidado, eliminará los datos!)
docker compose down -v

# Reconstruir las imágenes
docker compose build --no-cache

# Ver logs en tiempo real
docker compose logs -f

# Ejecutar comandos en el contenedor de Superset
docker compose exec superset bash
```

## Solución de problemas

### Error de conexión a la base de datos
- Verifica que MariaDB esté funcionando: `docker compose logs mariadb`
- Espera a que el healthcheck de MariaDB sea exitoso

### Problemas con drivers
Los drivers están preinstalados en la imagen. Si necesitas drivers adicionales:

```bash
# Conectar al contenedor
docker compose exec superset bash

# Instalar driver adicional
pip install nombre_del_driver
```

### Reinicializar Superset
```bash
docker compose exec superset superset db upgrade
docker compose exec superset superset init
```
# supersert
