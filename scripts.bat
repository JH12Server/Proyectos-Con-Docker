@echo off
REM Script de utilidades para Django + Docker en Windows
REM Uso: scripts.bat <comando>

setlocal enabledelayedexpansion

if "%1"=="" (
    echo.
    echo Comandos disponibles:
    echo.
    echo   build              - Construir imagenes Docker
    echo   up                 - Levantar servicios
    echo   down               - Detener servicios
    echo   logs               - Ver logs en tiempo real
    echo   logs-instipp       - Ver logs de INSTIPP
    echo   logs-majosport     - Ver logs de MAJOSPORT
    echo   logs-gym           - Ver logs de GYM
    echo   ps                 - Estado de servicios
    echo   shell-instipp      - Bash en contenedor INSTIPP
    echo   shell-majosport    - Bash en contenedor MAJOSPORT
    echo   shell-gym          - Bash en contenedor GYM
    echo   migrate-instipp    - Migraciones de INSTIPP
    echo   migrate-majosport  - Migraciones de MAJOSPORT
    echo   migrate-gym        - Migraciones de GYM
    echo   createsuperuser    - Menu para crear superusuarios
    echo   clean              - Limpiar volumenes (ADVERTENCIA: elimina datos)
    echo   restart            - Reiniciar servicios
    echo.
    goto :eof
)

if "%1"=="build" (
    echo Construyendo imagenes Docker...
    docker-compose build
    goto :eof
)

if "%1"=="up" (
    echo Levantando servicios...
    docker-compose up -d
    timeout /t 5 /nobreak
    docker-compose ps
    goto :eof
)

if "%1"=="down" (
    echo Deteniendo servicios...
    docker-compose down
    goto :eof
)

if "%1"=="logs" (
    docker-compose logs -f
    goto :eof
)

if "%1"=="logs-instipp" (
    docker-compose logs -f instipp_app
    goto :eof
)

if "%1"=="logs-majosport" (
    docker-compose logs -f majosport_app
    goto :eof
)

if "%1"=="logs-gym" (
    docker-compose logs -f gym_app
    goto :eof
)

if "%1"=="ps" (
    docker-compose ps
    goto :eof
)

if "%1"=="shell-instipp" (
    docker-compose exec instipp_app /bin/bash
    goto :eof
)

if "%1"=="shell-majosport" (
    docker-compose exec majosport_app /bin/bash
    goto :eof
)

if "%1"=="shell-gym" (
    docker-compose exec gym_app /bin/bash
    goto :eof
)

if "%1"=="migrate-instipp" (
    docker-compose exec instipp_app python manage.py migrate
    goto :eof
)

if "%1"=="migrate-majosport" (
    docker-compose exec majosport_app python manage.py migrate
    goto :eof
)

if "%1"=="migrate-gym" (
    docker-compose exec gym_app python manage.py migrate
    goto :eof
)

if "%1"=="createsuperuser" (
    echo.
    echo Selecciona un proyecto:
    echo 1. INSTIPP
    echo 2. MAJOSPORT
    echo 3. GYM
    echo.
    set /p choice="Opcion (1-3): "
    
    if "!choice!"=="1" (
        docker-compose exec instipp_app python manage.py createsuperuser
    ) else if "!choice!"=="2" (
        docker-compose exec majosport_app python manage.py createsuperuser
    ) else if "!choice!"=="3" (
        docker-compose exec gym_app python manage.py createsuperuser
    ) else (
        echo Opcion invalida
    )
    goto :eof
)

if "%1"=="clean" (
    echo ADVERTENCIA: Esto eliminara todas las bases de datos!
    set /p confirm="Deseas continuar? (s/n): "
    if /i "!confirm!"=="s" (
        docker-compose down -v
        echo Volumenes eliminados
    ) else (
        echo Cancelado
    )
    goto :eof
)

if "%1"=="restart" (
    echo Reiniciando servicios...
    docker-compose restart
    timeout /t 3 /nobreak
    docker-compose ps
    goto :eof
)

echo Comando desconocido: %1
echo Usa 'scripts.bat' sin argumentos para ver la lista de comandos
