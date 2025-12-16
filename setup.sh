#!/bin/bash
# Script de Setup Automático para Linux/Mac
# Ejecutar como: bash setup.sh

echo "====================================="
echo "Setup de 3 Proyectos Django + Docker"
echo "====================================="
echo ""

# Verificar si Docker está instalado
echo "Verificando Docker..."
if ! command -v docker &> /dev/null; then
    echo "Error: Docker no está instalado"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "Error: Docker Compose no está instalado"
    exit 1
fi

echo "Docker encontrado ✓"
echo ""

# Construir imágenes
echo "Construyendo imágenes Docker..."
docker-compose build

if [ $? -ne 0 ]; then
    echo "Error al construir imágenes"
    exit 1
fi

echo "Imágenes construidas ✓"
echo ""

# Iniciar servicios
echo "Iniciando servicios..."
docker-compose up -d

if [ $? -ne 0 ]; then
    echo "Error al iniciar servicios"
    exit 1
fi

echo "Servicios iniciados ✓"
echo ""

# Esperar a que MySQL esté listo
echo "Esperando a que MySQL esté disponible..."
sleep 10

echo ""
echo "====================================="
echo "Información de Acceso"
echo "====================================="
echo ""
echo "INSTIPP Project (Asistencia):"
echo "  URL: http://localhost:8000"
echo "  DB: MySQL (instipp_db)"
echo ""
echo "MAJOSPORT Project (Gestión de Pedidos):"
echo "  URL: http://localhost:8001"
echo "  DB: MySQL (majosport_db)"
echo ""
echo "GYM Project (Tareas de Gimnasio):"
echo "  URL: http://localhost:8002"
echo "  DB: SQLite"
echo ""
echo "MySQL Access:"
echo "  Host: localhost"
echo "  Port: 3306"
echo "  User: django_user"
echo "  Password: django_pass123"
echo ""
echo "====================================="
echo "Próximos Pasos:"
echo "====================================="
echo ""
echo "1. Crear superusuarios (ejecutar en nuevas terminales):"
echo ""
echo "   INSTIPP:"
echo "   docker-compose exec instipp_app python manage.py createsuperuser"
echo ""
echo "   MAJOSPORT:"
echo "   docker-compose exec majosport_app python manage.py createsuperuser"
echo ""
echo "   GYM:"
echo "   docker-compose exec gym_app python manage.py createsuperuser"
echo ""
echo "2. Ver logs:"
echo "   docker-compose logs -f"
echo ""
echo "3. Detener servicios:"
echo "   docker-compose down"
echo ""
echo "====================================="
