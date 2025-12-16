# Proyectos Django con Docker 🐳

Este repositorio contiene 3 proyectos Django independientes ejecutándose en contenedores Docker separados, con acceso a bases de datos compartidas.

## 📋 Proyectos Incluidos

| Proyecto | Descripción | Base de Datos | Puerto | URL |
|----------|-------------|---------------|--------|-----|
| **INSTIPP** | Sistema de Asistencia de Estudiantes | MySQL | 8000 | http://localhost:8000 |
| **MAJOSPORT** | Gestión de Pedidos/Tareas | MySQL | 8001 | http://localhost:8001 |
| **GYM** | Tareas internas del Gimnasio | SQLite | 8002 | http://localhost:8002 |

## 🐳 Requisitos Previos

- Docker Desktop (versión 20.10+)
- Docker Compose (versión 1.29+)
- Git

### Verificar instalación:
```bash
docker --version
docker-compose --version
```

## 🚀 Inicio Rápido

### Opción 1: Usar Script de Setup (Recomendado)

#### En Windows (PowerShell):
```powershell
# Ejecutar en PowerShell como Administrador
.\setup.ps1
```

#### En Linux/Mac:
```bash
# Dar permisos de ejecución
chmod +x setup.sh

# Ejecutar script
./setup.sh
```

### Opción 2: Comandos Manuales

1. **Construir las imágenes Docker:**
```bash
docker-compose build
```

2. **Levantar los servicios:**
```bash
docker-compose up -d
```

3. **Verificar que todo esté corriendo:**
```bash
docker-compose ps
```

## 📊 Estructura del Proyecto

```
Proyectos Con Docker/
├── docker-compose.yml          # Configuración de servicios
├── Dockerfile                  # Dockerfile base (no usado directamente)
├── .gitignore                  # Archivos ignorados por Git
├── .dockerignore               # Archivos ignorados por Docker
├── setup.ps1                   # Script setup para Windows
├── setup.sh                    # Script setup para Linux/Mac
├── db_init/
│   └── init.sql                # Script de inicialización MySQL
├── instipp_project/
│   ├── Dockerfile
│   ├── requirements.txt
│   ├── manage.py
│   ├── settings.py
│   ├── urls.py
│   ├── wsgi.py
│   └── __init__.py
├── majosport_project/
│   ├── Dockerfile
│   ├── requirements.txt
│   ├── manage.py
│   ├── settings.py
│   ├── urls.py
│   ├── wsgi.py
│   └── __init__.py
└── gym_project/
    ├── Dockerfile
    ├── requirements.txt
    ├── manage.py
    ├── settings.py
    ├── urls.py
    ├── wsgi.py
    └── __init__.py
```

## 🔧 Configuración de Servicios

### Base de Datos MySQL

**Credenciales:**
- Host: `mysql_db` (desde dentro del contenedor)
- Host: `localhost` (desde tu máquina)
- Puerto: `3306`
- Usuario: `django_user`
- Contraseña: `django_pass123`
- Bases de datos: `instipp_db`, `majosport_db`

### Variables de Entorno (docker-compose.yml)

Cada servicio tiene configuradas las siguientes variables:
```
DEBUG: True                    # Modo desarrollo
SECRET_KEY: your-secret-key    # Cambiar en producción
DB_ENGINE: django.db.backends.mysql  # o sqlite3
DB_NAME: nombre_base_datos
DB_USER: django_user
DB_PASSWORD: django_pass123
DB_HOST: mysql_db
DB_PORT: 3306
```

## 📱 Acceder a los Proyectos

### Paneles de Administración Django

Después de crear los superusuarios:

- **INSTIPP**: http://localhost:8000/admin/
- **MAJOSPORT**: http://localhost:8001/admin/
- **GYM**: http://localhost:8002/admin/

## 🔐 Crear Superusuarios

### Para cada proyecto, ejecuta en una terminal separada:

```bash
# INSTIPP Project
docker-compose exec instipp_app python manage.py createsuperuser

# MAJOSPORT Project
docker-compose exec majosport_app python manage.py createsuperuser

# GYM Project
docker-compose exec gym_app python manage.py createsuperuser
```

**Ejemplo de entrada:**
```
Username: admin
Email: admin@ejemplo.com
Password: 
Password (again): 
```

## 🛠️ Comandos Útiles

### Gestión de Servicios

```bash
# Ver estado de servicios
docker-compose ps

# Ver logs en tiempo real
docker-compose logs -f

# Ver logs de un servicio específico
docker-compose logs -f instipp_app
docker-compose logs -f majosport_app
docker-compose logs -f gym_app

# Detener servicios
docker-compose down

# Reiniciar servicios
docker-compose restart

# Hacer rebuild después de cambios
docker-compose build --no-cache
docker-compose up -d
```

### Gestión de Migraciones

```bash
# Crear migraciones
docker-compose exec instipp_app python manage.py makemigrations
docker-compose exec majosport_app python manage.py makemigrations
docker-compose exec gym_app python manage.py makemigrations

# Aplicar migraciones
docker-compose exec instipp_app python manage.py migrate
docker-compose exec majosport_app python manage.py migrate
docker-compose exec gym_app python manage.py migrate
```

### Gestión de Base de Datos

```bash
# Acceder a MySQL interactivamente
docker-compose exec mysql_db mysql -u django_user -p instipp_db
# (Contraseña: django_pass123)

# Crear datos de prueba
docker-compose exec instipp_app python manage.py loaddata fixture_name

# Hacer respaldo de base de datos
docker-compose exec mysql_db mysqldump -u root -prootpass123 instipp_db > backup.sql
```

### Shell y Debugging

```bash
# Acceder al shell de Django
docker-compose exec instipp_app python manage.py shell

# Acceder a bash del contenedor
docker-compose exec instipp_app /bin/bash

# Ver variables de entorno
docker-compose exec instipp_app env | grep DB_
```

## 🔍 Solución de Problemas

### Error: "Cannot connect to MySQL"

**Solución:**
```bash
# Reiniciar servicios
docker-compose down
docker-compose up -d

# Esperar 15 segundos para que MySQL inicie
# Verificar logs
docker-compose logs mysql_db
```

### Error: "Permission denied"

**En Linux/Mac:**
```bash
chmod +x setup.sh
```

### Puertos ya en uso

```bash
# Ver qué está usando el puerto
# Windows:
netstat -ano | findstr :8000

# Linux/Mac:
lsof -i :8000

# Cambiar puertos en docker-compose.yml:
# ports: "8003:8000"  # Puerto local:puerto contenedor
```

### Base de datos corrupta

```bash
# Limpiar volúmenes (ADVERTENCIA: elimina datos)
docker-compose down -v
docker-compose up -d
```

## 📦 Agregar Nuevas Dependencias

### Para agregar un paquete a un proyecto:

```bash
# 1. Agregar a requirements.txt
echo "nuevo-paquete==version" >> instipp_project/requirements.txt

# 2. Rebuildar imagen
docker-compose build instipp_app

# 3. Reiniciar servicio
docker-compose up -d instipp_app
```

## 🌐 GitHub - Integración y Despliegue

### 1. Inicializar Repositorio Git Localmente

```bash
cd "Proyectos Con Docker"
git init
git config user.name "Tu Nombre"
git config user.email "tu@email.com"
```

### 2. Agregar Archivos al Repositorio

```bash
# Agregar todos los archivos
git add .

# Ver estado
git status

# Hacer commit inicial
git commit -m "Initial Dockerized Setup: 3 Django projects with Docker Compose"
```

### 3. Conectar con Repositorio Remoto en GitHub

```bash
# Agregar remoto
git remote add origin https://github.com/TU_USUARIO/Proyectos-Con-Docker.git

# Verificar remoto
git remote -v
```

### 4. Push a GitHub

```bash
# Cambiar rama a main (si es necesario)
git branch -M main

# Hacer push
git push -u origin main
```

### 5. Pasos en GitHub (si no has creado el repo)

1. Ir a https://github.com/new
2. Crear nuevo repositorio con nombre: `Proyectos-Con-Docker`
3. NO inicializar con README, .gitignore, o licencia (ya los tenemos)
4. Copiar el comando remoto que GitHub proporciona
5. Ejecutar en tu terminal local

## 📈 Flujo de Trabajo Completo

```bash
# 1. Hacer cambios en los proyectos
# (editar código en instipp_project/, majosport_project/, gym_project/)

# 2. Hacer commit
git add .
git commit -m "Descripción de cambios"

# 3. Push a GitHub
git push origin main

# 4. En otra máquina, clonar y levantar:
git clone https://github.com/TU_USUARIO/Proyectos-Con-Docker.git
cd Proyectos-Con-Docker
docker-compose up -d
```

## 🔄 Actualizar Proyectos Locales desde GitHub

```bash
# Traer cambios remotos
git pull origin main

# Rebuild si cambiaron dependencias
docker-compose build

# Reiniciar servicios
docker-compose up -d
```

## 📝 Cambios en settings.py

Los `settings.py` están configurados para leer variables de entorno. Esto permite que:

1. **Development**: Usa valores por defecto en `settings.py`
2. **Production**: Usa variables en `docker-compose.yml` o `.env`

### Variables configurables:

```python
# En docker-compose.yml
environment:
  DEBUG: "True"
  SECRET_KEY: "tu-clave-secreta"
  DB_ENGINE: "django.db.backends.mysql"
  DB_NAME: "nombre_base_datos"
  DB_USER: "usuario"
  DB_PASSWORD: "contraseña"
  DB_HOST: "mysql_db"
  DB_PORT: "3306"
```

## 🔐 Seguridad para Producción

⚠️ **IMPORTANTE**: Cambiar antes de desplegar:

```yaml
# En docker-compose.yml
environment:
  DEBUG: "False"                              # ❌ Cambiar a False
  SECRET_KEY: "cambiar-por-clave-fuerte"     # ❌ Generar nueva
  MYSQL_ROOT_PASSWORD: "cambiar-contraseña"  # ❌ Cambiar
  MYSQL_PASSWORD: "cambiar-contraseña"       # ❌ Cambiar
```

### Generar SECRET_KEY segura:

```bash
# En Python
python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())"
```

## 📚 Recursos

- [Docker Documentation](https://docs.docker.com/)
- [Django Documentation](https://docs.djangoproject.com/)
- [Docker Compose Reference](https://docs.docker.com/compose/compose-file/)
- [Django REST Framework](https://www.django-rest-framework.org/)

## 🤝 Contribuir

1. Crear rama: `git checkout -b feature/mi-feature`
2. Hacer cambios y commits
3. Push: `git push origin feature/mi-feature`
4. Abrir Pull Request en GitHub

## 📄 Licencia

Este proyecto está bajo licencia MIT.

---

**Creado**: Diciembre 2025
**Versión**: 1.0
**Estado**: Listo para desarrollo 🚀
