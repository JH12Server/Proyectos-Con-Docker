#!/bin/bash
# Script de utilidades para Django + Docker en Linux/Mac
# Uso: ./scripts.sh <comando>

show_help() {
    cat << EOF
Comandos disponibles:

  build              - Construir imagenes Docker
  up                 - Levantar servicios
  down               - Detener servicios
  logs               - Ver logs en tiempo real
  logs-instipp       - Ver logs de INSTIPP
  logs-majosport     - Ver logs de MAJOSPORT
  logs-gym           - Ver logs de GYM
  ps                 - Estado de servicios
  shell-instipp      - Bash en contenedor INSTIPP
  shell-majosport    - Bash en contenedor MAJOSPORT
  shell-gym          - Bash en contenedor GYM
  migrate-instipp    - Migraciones de INSTIPP
  migrate-majosport  - Migraciones de MAJOSPORT
  migrate-gym        - Migraciones de GYM
  createsuperuser    - Menu para crear superusuarios
  clean              - Limpiar volumenes (ADVERTENCIA: elimina datos)
  restart            - Reiniciar servicios

EOF
}

case "$1" in
    build)
        echo "Construyendo imagenes Docker..."
        docker-compose build
        ;;
    up)
        echo "Levantando servicios..."
        docker-compose up -d
        sleep 5
        docker-compose ps
        ;;
    down)
        echo "Deteniendo servicios..."
        docker-compose down
        ;;
    logs)
        docker-compose logs -f
        ;;
    logs-instipp)
        docker-compose logs -f instipp_app
        ;;
    logs-majosport)
        docker-compose logs -f majosport_app
        ;;
    logs-gym)
        docker-compose logs -f gym_app
        ;;
    ps)
        docker-compose ps
        ;;
    shell-instipp)
        docker-compose exec instipp_app /bin/bash
        ;;
    shell-majosport)
        docker-compose exec majosport_app /bin/bash
        ;;
    shell-gym)
        docker-compose exec gym_app /bin/bash
        ;;
    migrate-instipp)
        docker-compose exec instipp_app python manage.py migrate
        ;;
    migrate-majosport)
        docker-compose exec majosport_app python manage.py migrate
        ;;
    migrate-gym)
        docker-compose exec gym_app python manage.py migrate
        ;;
    createsuperuser)
        echo ""
        echo "Selecciona un proyecto:"
        echo "1. INSTIPP"
        echo "2. MAJOSPORT"
        echo "3. GYM"
        echo ""
        read -p "Opcion (1-3): " choice
        
        case "$choice" in
            1)
                docker-compose exec instipp_app python manage.py createsuperuser
                ;;
            2)
                docker-compose exec majosport_app python manage.py createsuperuser
                ;;
            3)
                docker-compose exec gym_app python manage.py createsuperuser
                ;;
            *)
                echo "Opcion invalida"
                ;;
        esac
        ;;
    clean)
        echo "ADVERTENCIA: Esto eliminara todas las bases de datos!"
        read -p "Deseas continuar? (s/n): " confirm
        if [[ "$confirm" == "s" ]]; then
            docker-compose down -v
            echo "Volumenes eliminados"
        else
            echo "Cancelado"
        fi
        ;;
    restart)
        echo "Reiniciando servicios..."
        docker-compose restart
        sleep 3
        docker-compose ps
        ;;
    "")
        show_help
        ;;
    *)
        echo "Comando desconocido: $1"
        echo "Usa './scripts.sh' sin argumentos para ver la lista de comandos"
        ;;
esac
