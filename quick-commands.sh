#!/bin/bash

# Comandos rápidos para Superset + MariaDB con Docker Compose v2

# Función para mostrar ayuda
show_help() {
    echo "=== Comandos rápidos para Superset + MariaDB ==="
    echo ""
    echo "Uso: ./quick-commands.sh <comando>"
    echo ""
    echo "Comandos disponibles:"
    echo "  start       - Construir y ejecutar los servicios"
    echo "  stop        - Parar los servicios"
    echo "  restart     - Reiniciar los servicios"
    echo "  logs        - Ver logs en tiempo real"
    echo "  status      - Ver estado de los contenedores"
    echo "  init        - Inicializar Superset (solo primera vez)"
    echo "  shell       - Acceder al shell de Superset"
    echo "  mysql       - Acceder al shell de MariaDB"
    echo "  rebuild     - Reconstruir completamente"
    echo "  clean       - Limpiar todo (¡cuidado!)"
    echo "  troubleshoot - Ejecutar script de diagnóstico"
    echo ""
}

# Verificar que Docker Compose esté disponible
check_docker_compose() {
    if ! command -v docker &> /dev/null; then
        echo "Error: Docker no está instalado o no está en el PATH"
        exit 1
    fi
    
    if ! docker compose version &> /dev/null; then
        echo "Error: Docker Compose v2 no está disponible"
        echo "Asegúrate de tener una versión reciente de Docker"
        exit 1
    fi
}

# Función principal
case "$1" in
    "start")
        echo "🚀 Construyendo y ejecutando servicios..."
        docker compose build
        docker compose up -d
        echo "✅ Servicios iniciados. Accede a http://localhost:8088"
        ;;
    
    "stop")
        echo "🛑 Parando servicios..."
        docker compose down
        echo "✅ Servicios parados"
        ;;
    
    "restart")
        echo "🔄 Reiniciando servicios..."
        docker compose restart
        echo "✅ Servicios reiniciados"
        ;;
    
    "logs")
        echo "📋 Mostrando logs en tiempo real (Ctrl+C para salir)..."
        docker compose logs -f
        ;;
    
    "status")
        echo "📊 Estado de los contenedores:"
        docker compose ps
        ;;
    
    "init")
        echo "⚙️ Inicializando Superset..."
        docker compose exec superset /app/init_superset.sh
        echo "✅ Superset inicializado"
        ;;
    
    "shell")
        echo "🐚 Accediendo al shell de Superset..."
        docker compose exec superset bash
        ;;
    
    "mysql")
        echo "🗄️ Accediendo al shell de MariaDB..."
        docker compose exec mariadb mysql -u root -p
        ;;
    
    "rebuild")
        echo "🔨 Reconstruyendo completamente..."
        docker compose down
        docker compose build --no-cache
        docker compose up -d
        echo "✅ Reconstrucción completa"
        ;;
    
    "clean")
        echo "⚠️ ¡CUIDADO! Esto eliminará TODOS los datos"
        read -p "¿Estás seguro? (y/N): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            echo "🧹 Limpiando todo..."
            docker compose down -v
            docker system prune -f
            echo "✅ Limpieza completa"
        else
            echo "❌ Operación cancelada"
        fi
        ;;
    
    "troubleshoot")
        echo "🔍 Ejecutando diagnóstico..."
        ./troubleshoot.sh
        ;;
    
    *)
        show_help
        ;;
esac

# Verificar requisitos al inicio
check_docker_compose
