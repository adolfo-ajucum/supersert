#!/bin/bash

# Script de troubleshooting para Superset + MariaDB

echo "=== Superset + MariaDB Troubleshooting ==="
echo ""

# Verificar estado de los contenedores
echo "1. Estado de los contenedores:"
docker compose ps

echo ""
echo "2. Verificar conectividad a MariaDB:"
if docker compose exec mariadb mysqladmin ping -u root -p$MYSQL_ROOT_PASSWORD --silent 2>/dev/null; then
    echo "✓ MariaDB está respondiendo"
else
    echo "✗ MariaDB no está respondiendo"
fi

echo ""
echo "3. Verificar logs de MariaDB (últimas 10 líneas):"
docker compose logs --tail=10 mariadb

echo ""
echo "4. Verificar logs de Superset (últimas 20 líneas):"
docker compose logs --tail=20 superset

echo ""
echo "5. Verificar configuración de Superset:"
docker compose exec superset python -c "
import sys
sys.path.append('/app/pythonpath')
try:
    import superset_config
    print('✓ Configuración cargada correctamente')
    print(f'✓ Base de datos: {superset_config.SQLALCHEMY_DATABASE_URI}')
except Exception as e:
    print(f'✗ Error en configuración: {e}')
"

echo ""
echo "6. Verificar drivers de base de datos:"
docker compose exec superset python -c "
try:
    import pymysql
    print('✓ PyMySQL disponible')
except ImportError as e:
    print(f'✗ PyMySQL: {e}')

try:
    import MySQLdb
    print('✓ mysqlclient disponible')
except ImportError as e:
    print(f'✗ mysqlclient: {e}')

try:
    import mariadb
    print('✓ mariadb driver disponible')
except ImportError as e:
    print(f'✗ mariadb driver: {e}')
"

echo ""
echo "7. Probar conexión a la base de datos:"
docker compose exec superset python -c "
import sys
sys.path.append('/app/pythonpath')
import superset_config
from sqlalchemy import create_engine

try:
    engine = create_engine(superset_config.SQLALCHEMY_DATABASE_URI)
    with engine.connect() as conn:
        result = conn.execute('SELECT VERSION()')
        version = result.fetchone()[0]
        print(f'✓ Conexión exitosa a MariaDB {version}')
except Exception as e:
    print(f'✗ Error de conexión: {e}')
"

echo ""
echo "=== Comandos útiles ==="
echo "Ver logs en tiempo real:"
echo "  docker compose logs -f superset"
echo ""
echo "Reiniciar servicios:"
echo "  docker compose restart"
echo ""
echo "Reconstruir contenedores:"
echo "  docker compose down && docker compose build --no-cache && docker compose up -d"
echo ""
echo "Acceder al contenedor de Superset:"
echo "  docker compose exec superset bash"
echo ""
echo "Reinicializar base de datos de Superset:"
echo "  docker compose exec superset superset db upgrade"
echo "  docker compose exec superset superset init"
