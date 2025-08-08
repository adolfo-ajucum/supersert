# Dockerfile para Apache Superset con drivers de MariaDB
FROM apache/superset:latest

# Cambiar a usuario root para instalar dependencias
USER root

# Actualizar el sistema e instalar dependencias para MariaDB
RUN apt-get update && apt-get install -y \
    build-essential \
    default-libmysqlclient-dev \
    pkg-config \
    libmariadb-dev \
    libmariadb-dev-compat \
    python3-dev \
    netcat-openbsd \
    iputils-ping \
    && rm -rf /var/lib/apt/lists/* \
    && apt-get clean

# Crear directorios necesarios
RUN mkdir -p /tmp/superset_uploads/images/ \
    && mkdir -p /tmp/superset_cache \
    && mkdir -p /app/pythonpath

# Cambiar al usuario superset
USER superset

# Actualizar pip y setuptools para evitar warnings
RUN pip install --upgrade pip setuptools wheel

# Instalar drivers de Python para MariaDB/MySQL con versiones específicas
RUN pip install --no-cache-dir \
    mysqlclient==2.2.0 \
    PyMySQL==1.1.0 \
    mariadb==1.1.6 \
    flask-cors==3.0.10

# Configurar variables de entorno
ENV PYTHONPATH="/app/pythonpath:$PYTHONPATH"
ENV SUPERSET_CONFIG_PATH="/app/pythonpath/superset_config.py"

# El puerto por defecto de Superset
EXPOSE 8088

# Comando por defecto
CMD ["superset", "run", "-p", "8088", "--with-threads", "--reload", "--debugger", "--host=0.0.0.0"]
