# Configuración de Apache Superset para MariaDB
import os
import sys
from pathlib import Path

# Agregar el directorio pythonpath al path de Python
if '/app/pythonpath' not in sys.path:
    sys.path.append('/app/pythonpath')

# Configuración de la base de datos - usando variables de entorno para mayor flexibilidad
DATABASE_HOST = os.environ.get('DATABASE_HOST', 'mariadb')
DATABASE_PORT = os.environ.get('DATABASE_PORT', '3306')
DATABASE_DB = os.environ.get('DATABASE_DB', 'superset')
DATABASE_USER = os.environ.get('DATABASE_USER', 'superset')
DATABASE_PASSWORD = os.environ.get('DATABASE_PASSWORD', 'superset')

SQLALCHEMY_DATABASE_URI = (
    f"mysql+pymysql://{DATABASE_USER}:{DATABASE_PASSWORD}@{DATABASE_HOST}:{DATABASE_PORT}/{DATABASE_DB}"
    f"?charset=utf8mb4"
)

# Configuración adicional de SQLAlchemy
SQLALCHEMY_ENGINE_OPTIONS = {
    'pool_pre_ping': True,
    'pool_recycle': 300,
    'connect_args': {
        'connect_timeout': 60,
        'read_timeout': 60,
        'write_timeout': 60,
    }
}

# Configuración de Redis (opcional, para cache)
# CACHE_CONFIG = {
#     'CACHE_TYPE': 'redis',
#     'CACHE_DEFAULT_TIMEOUT': 300,
#     'CACHE_KEY_PREFIX': 'superset_',
#     'CACHE_REDIS_HOST': 'redis',
#     'CACHE_REDIS_PORT': 6379,
#     'CACHE_REDIS_DB': 1,
#     'CACHE_REDIS_URL': 'redis://redis:6379/1'
# }

# Configuración simple de cache usando filesystem
CACHE_CONFIG = {
    'CACHE_TYPE': 'FileSystemCache',
    'CACHE_DEFAULT_TIMEOUT': 300,
    'CACHE_DIR': '/tmp/superset_cache'
}

# Clave secreta para la aplicación
SECRET_KEY = os.environ.get('SECRET_KEY', 'thisismysecretkey-change-in-production')

# Configuraciones adicionales
TALISMAN_ENABLED = False
WTF_CSRF_ENABLED = True
WTF_CSRF_TIME_LIMIT = 60 * 60 * 24 * 365  # 1 año

# Configuración de sesiones
SESSION_COOKIE_HTTPONLY = True
SESSION_COOKIE_SECURE = False  # Cambiar a True en producción con HTTPS
SESSION_COOKIE_SAMESITE = 'Lax'

# Configuración de logging
ENABLE_PROXY_FIX = True
LOG_LEVEL = 'INFO'

# Configuración de subida de archivos
UPLOAD_FOLDER = '/tmp/superset_uploads/'
IMG_UPLOAD_FOLDER = '/tmp/superset_uploads/images/'
IMG_UPLOAD_URL = '/static/uploads/images/'

# Configuración de Features Flags - versión actualizada
FEATURE_FLAGS = {
    "ALERT_REPORTS": False,  # Deshabilitado por defecto para evitar problemas
    "DASHBOARD_RBAC": True,
    "ENABLE_TEMPLATE_PROCESSING": True,
    "DASHBOARD_CROSS_FILTERS": True,
    "DASHBOARD_NATIVE_FILTERS": True,
    "GLOBAL_ASYNC_QUERIES": False,
    "VERSIONED_EXPORT": True,
    "ENABLE_ADVANCED_DATA_TYPES": True,
}

# Configuración de CORS - más restrictiva por defecto
ENABLE_CORS = True
CORS_OPTIONS = {
    'supports_credentials': True,
    'allow_headers': [
        'Accept',
        'Authorization',
        'Content-Type',
        'X-Requested-With',
        'X-CSRFToken',
    ],
    'methods': ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
    'origins': ['http://localhost:8088', 'http://127.0.0.1:8088'],  # Cambiar según necesidades
}

# Configuración de autenticación
AUTH_TYPE = 1  # Flask-AppBuilder AUTH_DB
AUTH_ROLE_ADMIN = 'Admin'
AUTH_ROLE_PUBLIC = 'Public'

# Configuración para evitar warnings de pkg_resources
import warnings
warnings.filterwarnings("ignore", category=DeprecationWarning, module="pkg_resources")

# Configuración de directorios
import tempfile
DATA_DIR = os.path.join(tempfile.gettempdir(), 'superset')
os.makedirs(DATA_DIR, exist_ok=True)
os.makedirs(UPLOAD_FOLDER, exist_ok=True)
os.makedirs(IMG_UPLOAD_FOLDER, exist_ok=True)

# Configuración de base de datos adicional para mejorar rendimiento
SQLLAB_CTAS_NO_LIMIT = True
SQLLAB_QUERY_COST_ESTIMATE_ENABLED = False
SQLLAB_TIMEOUT = 300
SUPERSET_WEBSERVER_TIMEOUT = 300
