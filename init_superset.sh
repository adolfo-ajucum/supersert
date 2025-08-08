#!/bin/bash

# Script de inicialización para Apache Superset con MariaDB

set -e  # Terminar el script si hay errores

echo "=== Iniciando configuración de Superset ==="

# Esperar un tiempo fijo para que MariaDB esté listo
echo "Esperando 30 segundos para que MariaDB esté completamente listo..."
sleep 30

echo "Verificando configuración de Superset..."
python -c "
import sys
sys.path.append('/app/pythonpath')
try:
    import superset_config
    print('✓ Configuración de Superset cargada correctamente')
except Exception as e:
    print(f'✗ Error en configuración: {e}')
    sys.exit(1)
"

echo "Inicializando base de datos de Superset..."
superset db upgrade

echo "Verificando si el usuario admin ya existe..."
if superset fab list-users 2>/dev/null | grep -q "admin"; then
    echo "✓ Usuario admin ya existe, omitiendo creación..."
else
    echo "Creando usuario administrador por defecto..."
    superset fab create-admin \
        --username admin \
        --firstname Superset \
        --lastname Admin \
        --email admin@superset.com \
        --password admin
    echo "✓ Usuario admin creado"
fi

echo "Inicializando roles y permisos de Superset..."
superset init

echo "=== Configuración completada ==="
echo "Credenciales por defecto:"
echo "  Usuario: admin"
echo "  Contraseña: admin"
echo "  URL: http://localhost:8088"

echo "Iniciando servidor Superset..."
exec superset run -p 8088 --with-threads --reload --debugger --host=0.0.0.0
