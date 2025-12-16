# 🚀 Quick Start Guide

## 5 Pasos para Empezar

### 1️⃣ Verificar Requisitos
```bash
docker --version          # v20.10+
docker-compose --version  # v1.29+
git --version            # v2.25+
```

### 2️⃣ Clonar o Descargar el Proyecto
```bash
# Si ya está en GitHub:
git clone https://github.com/TU_USUARIO/Proyectos-Con-Docker.git
cd Proyectos-Con-Docker
```

### 3️⃣ Ejecutar Script de Setup

**Windows (PowerShell):**
```powershell
# Como Administrador
.\setup.ps1
```

**Linux/Mac (Bash):**
```bash
chmod +x setup.sh
./setup.sh
```

### 4️⃣ Crear Superusuarios

Abre 3 terminales separadas y ejecuta:

```bash
# Terminal 1 - INSTIPP (puerto 8000)
docker-compose exec instipp_app python manage.py createsuperuser

# Terminal 2 - MAJOSPORT (puerto 8001)
docker-compose exec majosport_app python manage.py createsuperuser

# Terminal 3 - GYM (puerto 8002)
docker-compose exec gym_app python manage.py createsuperuser
```

### 5️⃣ Acceder a los Proyectos

| Proyecto | URL | Admin |
|----------|-----|-------|
| INSTIPP | http://localhost:8000 | http://localhost:8000/admin |
| MAJOSPORT | http://localhost:8001 | http://localhost:8001/admin |
| GYM | http://localhost:8002 | http://localhost:8002/admin |

---

## 📁 Estructura del Proyecto

```
Proyectos Con Docker/
├── docker-compose.yml      # Orquestación de servicios
├── .gitignore             # Archivos ignorados por Git
├── .dockerignore          # Archivos ignorados por Docker
├── setup.ps1              # Setup para Windows
├── setup.sh               # Setup para Linux/Mac
├── scripts.bat            # Scripts útiles (Windows)
├── scripts.sh             # Scripts útiles (Linux/Mac)
├── README.md              # Documentación completa
├── GITHUB_SETUP.md        # Guía GitHub paso a paso
├── QUICK_START.md         # Este archivo
├── .env.example           # Ejemplo de variables
├── db_init/
│   └── init.sql           # Script MySQL
├── instipp_project/       # Proyecto 1 - Asistencia
│   ├── requirements.txt
│   ├── Dockerfile
│   ├── manage.py
│   ├── settings.py
│   ├── urls.py
│   └── wsgi.py
├── majosport_project/     # Proyecto 2 - Pedidos
│   ├── requirements.txt
│   ├── Dockerfile
│   ├── manage.py
│   ├── settings.py
│   ├── urls.py
│   └── wsgi.py
└── gym_project/           # Proyecto 3 - Gimnasio
    ├── requirements.txt
    ├── Dockerfile
    ├── manage.py
    ├── settings.py
    ├── urls.py
    └── wsgi.py
```

---

## 🔧 Comandos Útiles

### Usar Scripts

```bash
# Windows
.\scripts.bat build
.\scripts.bat logs-instipp
.\scripts.bat createsuperuser

# Linux/Mac
./scripts.sh build
./scripts.sh logs-instipp
./scripts.sh createsuperuser
```

### O Comandos Docker Directos

```bash
# Ver estado
docker-compose ps

# Ver logs
docker-compose logs -f [servicio]

# Migraciones
docker-compose exec instipp_app python manage.py migrate

# Shell interactivo
docker-compose exec instipp_app python manage.py shell

# Detener
docker-compose down
```

---

## 🔌 Acceso a Bases de Datos

### MySQL (Instipp y Majosport)

```bash
# Desde tu máquina
Host: localhost
Port: 3306
User: django_user
Pass: django_pass123

# O dentro de contenedor
docker-compose exec mysql_db mysql -u django_user -p instipp_db
# Contraseña: django_pass123
```

### SQLite (Gym)

```bash
# Archivo local
./gym_project/db.sqlite3

# O acceder dentro del contenedor
docker-compose exec gym_app ls -la /app/db.sqlite3
```

---

## 🐛 Solución Rápida de Problemas

| Problema | Solución |
|----------|----------|
| "Cannot connect MySQL" | `docker-compose down && docker-compose up -d && sleep 10` |
| "Port already in use" | Cambiar puertos en `docker-compose.yml` |
| "Permission denied" (Linux) | `chmod +x setup.sh` |
| "Database corrupted" | `docker-compose down -v` (⚠️ borra datos) |
| "Módulo no encontrado" | Agregar a `requirements.txt` y rebuild |

---

## 📤 Push a GitHub

```bash
# Configurar usuario (primera vez)
git config --global user.name "Tu Nombre"
git config --global user.email "tu@email.com"

# Inicializar y push (en la carpeta raíz)
git init
git add .
git commit -m "Initial Dockerized Setup"
git branch -M main
git remote add origin https://github.com/TU_USUARIO/Proyectos-Con-Docker.git
git push -u origin main
```

*Para guía completa, ver GITHUB_SETUP.md*

---

## 📚 Documentación Completa

- **README.md** - Guía completa con todos los comandos
- **GITHUB_SETUP.md** - Paso a paso para GitHub
- **QUICK_START.md** - Este archivo (referencia rápida)

---

## ✨ Características

✅ 3 proyectos Django independientes  
✅ Contenedores Docker separados  
✅ MySQL con 2 bases de datos  
✅ SQLite para proyecto simple  
✅ Puertos diferentes (8000, 8001, 8002)  
✅ Hot reload de código  
✅ Scripts de utilidad  
✅ Listo para producción (con cambios de config)  

---

## 🎯 Próximos Pasos Recomendados

1. **Agregar apps Django**
   ```bash
   docker-compose exec instipp_app python manage.py startapp asistencia
   ```

2. **Crear modelos** en `models.py`

3. **Hacer migraciones**
   ```bash
   docker-compose exec instipp_app python manage.py makemigrations
   docker-compose exec instipp_app python manage.py migrate
   ```

4. **Registrar en admin**
   ```python
   # En admin.py
   from django.contrib import admin
   from .models import MiModelo
   
   admin.site.register(MiModelo)
   ```

5. **Commitear cambios**
   ```bash
   git add .
   git commit -m "feat: Add asistencia app models"
   git push origin main
   ```

---

**¡Listo para empezar! 🚀 Cualquier duda, revisar README.md**
