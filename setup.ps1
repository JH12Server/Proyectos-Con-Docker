# Script de Setup Automático para Windows PowerShell
# Ejecutar como: .\setup.ps1

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "Setup de 3 Proyectos Django + Docker" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Verificar si Docker está instalado
Write-Host "Verificando Docker..." -ForegroundColor Yellow
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Host "Error: Docker no está instalado" -ForegroundColor Red
    exit 1
}

# Verificar si Docker Compose está instalado
if (-not (Get-Command docker-compose -ErrorAction SilentlyContinue)) {
    Write-Host "Error: Docker Compose no está instalado" -ForegroundColor Red
    exit 1
}

Write-Host "Docker encontrado ✓" -ForegroundColor Green
Write-Host ""

# Crear los proyectos Django
$projects = @(
    @{ name = "instipp_project"; port = "8000"; db = "MySQL" },
    @{ name = "majosport_project"; port = "8001"; db = "MySQL" },
    @{ name = "gym_project"; port = "8002"; db = "SQLite" }
)

Write-Host "Construyendo imágenes Docker..." -ForegroundColor Yellow
docker-compose build

if ($LASTEXITCODE -ne 0) {
    Write-Host "Error al construir imágenes" -ForegroundColor Red
    exit 1
}

Write-Host "Imágenes construidas ✓" -ForegroundColor Green
Write-Host ""

Write-Host "Iniciando servicios..." -ForegroundColor Yellow
docker-compose up -d

if ($LASTEXITCODE -ne 0) {
    Write-Host "Error al iniciar servicios" -ForegroundColor Red
    exit 1
}

Write-Host "Servicios iniciados ✓" -ForegroundColor Green
Write-Host ""

# Esperar a que MySQL esté listo
Write-Host "Esperando a que MySQL esté disponible..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "Información de Acceso" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "INSTIPP Project (Asistencia):" -ForegroundColor Green
Write-Host "  URL: http://localhost:8000" -ForegroundColor White
Write-Host "  DB: MySQL (instipp_db)" -ForegroundColor White
Write-Host ""
Write-Host "MAJOSPORT Project (Gestión de Pedidos):" -ForegroundColor Green
Write-Host "  URL: http://localhost:8001" -ForegroundColor White
Write-Host "  DB: MySQL (majosport_db)" -ForegroundColor White
Write-Host ""
Write-Host "GYM Project (Tareas de Gimnasio):" -ForegroundColor Green
Write-Host "  URL: http://localhost:8002" -ForegroundColor White
Write-Host "  DB: SQLite" -ForegroundColor White
Write-Host ""
Write-Host "MySQL Access:" -ForegroundColor Cyan
Write-Host "  Host: localhost" -ForegroundColor White
Write-Host "  Port: 3306" -ForegroundColor White
Write-Host "  User: django_user" -ForegroundColor White
Write-Host "  Password: django_pass123" -ForegroundColor White
Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "Próximos Pasos:" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Crear superusuarios (ejecutar en nuevas terminales):" -ForegroundColor Yellow
Write-Host ""
Write-Host "   INSTIPP:" -ForegroundColor White
Write-Host "   docker-compose exec instipp_app python manage.py createsuperuser" -ForegroundColor Gray
Write-Host ""
Write-Host "   MAJOSPORT:" -ForegroundColor White
Write-Host "   docker-compose exec majosport_app python manage.py createsuperuser" -ForegroundColor Gray
Write-Host ""
Write-Host "   GYM:" -ForegroundColor White
Write-Host "   docker-compose exec gym_app python manage.py createsuperuser" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Ver logs:" -ForegroundColor Yellow
Write-Host "   docker-compose logs -f" -ForegroundColor Gray
Write-Host ""
Write-Host "3. Detener servicios:" -ForegroundColor Yellow
Write-Host "   docker-compose down" -ForegroundColor Gray
Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
