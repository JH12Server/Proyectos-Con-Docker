# 💡 Recetas y Ejemplos de Comandos

Este archivo contiene ejemplos prácticos de comandos para tareas comunes.

---

## 🐳 Gestión de Docker

### Ver Estado y Logs

```bash
# Ver todos los contenedores corriendo
docker-compose ps

# Ver logs en tiempo real
docker-compose logs -f

# Ver logs de un servicio específico
docker-compose logs -f instipp_app
docker-compose logs -f mysql_db

# Ver últimas 50 líneas
docker-compose logs --tail 50

# Ver logs de un período específico
docker-compose logs --since 2025-12-16T10:00:00
```

### Control de Servicios

```bash
# Levantar servicios
docker-compose up -d

# Detener servicios
docker-compose down

# Reiniciar un servicio
docker-compose restart instipp_app

# Reiniciar todos
docker-compose restart

# Rebuild con cambios en Dockerfile
docker-compose build --no-cache
docker-compose up -d

# Pausar sin detener
docker-compose pause

# Reanudar
docker-compose unpause
```

### Acceso Interactivo

```bash
# Bash en contenedor
docker-compose exec instipp_app /bin/bash

# Python shell
docker-compose exec instipp_app python

# Django shell
docker-compose exec instipp_app python manage.py shell
```

---

## 🔌 Comandos Django

### Migraciones

```bash
# Ver migraciones pendientes
docker-compose exec instipp_app python manage.py showmigrations

# Crear migraciones
docker-compose exec instipp_app python manage.py makemigrations

# Hacer migraciones específicas
docker-compose exec instipp_app python manage.py makemigrations nombre_app

# Aplicar todas las migraciones
docker-compose exec instipp_app python manage.py migrate

# Aplicar migraciones de una app
docker-compose exec instipp_app python manage.py migrate nombre_app

# Ver SQL generado por migración
docker-compose exec instipp_app python manage.py sqlmigrate nombre_app numero
```

### Usuarios y Admin

```bash
# Crear superusuario
docker-compose exec instipp_app python manage.py createsuperuser

# Cambiar contraseña superusuario
docker-compose exec instipp_app python manage.py changepassword admin

# Crear usuario normal
docker-compose exec instipp_app python manage.py shell
# En shell:
# from django.contrib.auth.models import User
# User.objects.create_user('username', 'email@example.com', 'password')
```

### Datos

```bash
# Cargar datos de fixture
docker-compose exec instipp_app python manage.py loaddata fixture_name

# Volcar datos a fixture
docker-compose exec instipp_app python manage.py dumpdata app_name > datos.json

# Volcar datos específicos
docker-compose exec instipp_app python manage.py dumpdata app_name.ModelName > modelo.json

# Limpiar datos de una app
docker-compose exec instipp_app python manage.py flush app_name
```

### Desarrollo

```bash
# Runserver (normalmente ya está corriendo)
docker-compose exec instipp_app python manage.py runserver 0.0.0.0:8000

# Crear nueva app
docker-compose exec instipp_app python manage.py startapp nueva_app

# Validar proyecto
docker-compose exec instipp_app python manage.py check

# Recolectar archivos estáticos
docker-compose exec instipp_app python manage.py collectstatic --noinput

# Crear datos de prueba
docker-compose exec instipp_app python manage.py shell
# En shell:
# from myapp.models import MyModel
# MyModel.objects.create(name="Test", ...)
```

---

## 🗄️ Comandos MySQL

### Acceso Directo

```bash
# Acceder a MySQL interactivamente
docker-compose exec mysql_db mysql -u django_user -p instipp_db

# Contraseña: django_pass123
# Comandos útiles en MySQL:
SHOW TABLES;                    # Ver tablas
DESCRIBE tabla_name;            # Ver estructura
SELECT COUNT(*) FROM tabla;     # Contar registros
SHOW DATABASES;                 # Ver bases de datos
USE base_datos;                 # Cambiar base de datos
```

### Respaldos

```bash
# Hacer dump de base de datos
docker-compose exec mysql_db mysqldump -u django_user -pdjango_pass123 instipp_db > instipp_backup.sql

# Hacer dump de todas las bases de datos
docker-compose exec mysql_db mysqldump -u root -prootpass123 --all-databases > all_backup.sql

# Restaurar desde dump
docker-compose exec -T mysql_db mysql -u django_user -pdjango_pass123 instipp_db < instipp_backup.sql
```

### Ejecución de Scripts

```bash
# Ejecutar script SQL
docker-compose exec -T mysql_db mysql -u django_user -pdjango_pass123 instipp_db < script.sql

# Ejecutar comando SQL desde línea de comandos
docker-compose exec mysql_db mysql -u django_user -pdjango_pass123 instipp_db -e "SELECT COUNT(*) FROM tabla;"
```

---

## 📦 Gestión de Dependencias

### Agregar Paquete

```bash
# 1. Agregar a requirements.txt
echo "nuevo-paquete==version" >> instipp_project/requirements.txt

# 2. Instalar en contenedor
docker-compose exec instipp_app pip install nuevo-paquete

# 3. O rebuild completo
docker-compose build --no-cache instipp_app
docker-compose up -d instipp_app

# 4. Verificar instalación
docker-compose exec instipp_app pip list | grep nuevo-paquete
```

### Ver Versiones

```bash
# Ver todas las dependencias
docker-compose exec instipp_app pip list

# Ver dependencias de un paquete
docker-compose exec instipp_app pip show django

# Buscar actualizaciones
docker-compose exec instipp_app pip list --outdated
```

---

## 🔍 Debugging y Testing

### Usar PDB (Python Debugger)

```python
# En tu código
import pdb; pdb.set_trace()

# Luego en el contenedor interactivo
docker-compose exec instipp_app python manage.py runserver
# El código se pausará en el pdb.set_trace()
```

### Ejecutar Tests

```bash
# Ejecutar todos los tests
docker-compose exec instipp_app python manage.py test

# Tests específicos
docker-compose exec instipp_app python manage.py test app_name

# Tests con verbosidad
docker-compose exec instipp_app python manage.py test --verbosity=2

# Con coverage
docker-compose exec instipp_app pip install coverage
docker-compose exec instipp_app coverage run --source='.' manage.py test
docker-compose exec instipp_app coverage report
```

### Monitorear Rendimiento

```bash
# Ver memoria usada por contenedores
docker stats

# Ver recursos
docker-compose exec instipp_app top
```

---

## 🌐 API y REST Framework

### Probar APIs

```bash
# Usando curl
curl http://localhost:8000/api/endpoint/

# Con autenticación
curl -H "Authorization: Token abc123" http://localhost:8000/api/endpoint/

# POST con datos
curl -X POST http://localhost:8000/api/endpoint/ \
  -H "Content-Type: application/json" \
  -d '{"field": "value"}'

# Usando httpie (más amigable)
pip install httpie
http GET http://localhost:8000/api/endpoint/
http POST http://localhost:8000/api/endpoint/ field=value
```

### Documentación API

```bash
# Ver schema automático (REST Framework)
curl http://localhost:8000/api/schema/

# En navegador
http://localhost:8000/api/
```

---

## 🔐 Seguridad

### Cambiar Variables de Producción

```bash
# Editar docker-compose.yml
# Cambiar:
# - DEBUG: False
# - SECRET_KEY: nueva clave segura
# - Contraseñas de MySQL

# Regenerar secret key
python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())"

# Cambiar contraseña MySQL
docker-compose exec mysql_db mysql -u root -prootpass123
# En MySQL:
# ALTER USER 'django_user'@'%' IDENTIFIED BY 'nueva_contraseña';
# FLUSH PRIVILEGES;
```

---

## 📝 Ejemplos Prácticos

### Crear Una Nueva App Completa

```bash
# 1. Crear app
docker-compose exec instipp_app python manage.py startapp estudiantes

# 2. Crear modelo
# Editar instipp_project/estudiantes/models.py
# Agregar:
# class Estudiante(models.Model):
#     nombre = models.CharField(max_length=100)
#     email = models.EmailField()

# 3. Registrar en admin
# Editar instipp_project/estudiantes/admin.py
# Agregar:
# from .models import Estudiante
# admin.site.register(Estudiante)

# 4. Migrar
docker-compose exec instipp_app python manage.py makemigrations
docker-compose exec instipp_app python manage.py migrate

# 5. Acceder a admin
# http://localhost:8000/admin
```

### Crear Serializer REST

```bash
# 1. Agregar a requirements.txt si no está:
echo "djangorestframework==3.14.0" >> instipp_project/requirements.txt

# 2. Crear serializador en estudiantes/serializers.py
# from rest_framework import serializers
# from .models import Estudiante
# 
# class EstudianteSerializer(serializers.ModelSerializer):
#     class Meta:
#         model = Estudiante
#         fields = '__all__'

# 3. Crear viewset
# Agregar a estudiantes/views.py
# from rest_framework import viewsets
# from .models import Estudiante
# from .serializers import EstudianteSerializer
# 
# class EstudianteViewSet(viewsets.ModelViewSet):
#     queryset = Estudiante.objects.all()
#     serializer_class = EstudianteSerializer

# 4. Registrar rutas
# Agregar a instipp_project/urls.py
# from rest_framework.routers import DefaultRouter
# from estudiantes.views import EstudianteViewSet
# 
# router = DefaultRouter()
# router.register(r'estudiantes', EstudianteViewSet)
# 
# urlpatterns = [
#     path('api/', include(router.urls)),
# ]
```

### Agregar Autenticación

```bash
# 1. Crear superusuario
docker-compose exec instipp_app python manage.py createsuperuser

# 2. Habilitar tokens en settings.py
# INSTALLED_APPS = [
#     ...
#     'rest_framework.authtoken',
# ]

# 3. Migrar
docker-compose exec instipp_app python manage.py migrate

# 4. Crear token para usuario
docker-compose exec instipp_app python manage.py drf_create_token nombre_usuario

# 5. Usar token en requests
# curl -H "Authorization: Token abc123def456" http://localhost:8000/api/endpoint/
```

---

## 🚀 Despliegue

### Preparar para Producción

```bash
# 1. Cambiar configuración en docker-compose.yml
# DEBUG: False
# SECRET_KEY: nueva clave
# ALLOWED_HOSTS: dominio específico

# 2. Recolectar archivos estáticos
docker-compose exec instipp_app python manage.py collectstatic --noinput

# 3. Ejecutar checks de seguridad
docker-compose exec instipp_app python manage.py check --deploy

# 4. Hacer respaldos
docker-compose exec mysql_db mysqldump -u root -prootpass123 instipp_db > instipp_prod_backup.sql

# 5. Rebuild y redeploy
docker-compose build
docker-compose up -d
```

### Usar Gunicorn

```bash
# En producción, cambiar comando en docker-compose.yml
# command: gunicorn --bind 0.0.0.0:8000 --workers 4 config.wsgi:application

# Verify
docker-compose exec instipp_app gunicorn --version
```

---

## 📊 Monitoreo

### Health Checks

```bash
# Verificar salud de MySQL
docker-compose exec mysql_db mysqladmin ping -u root -prootpass123

# Verificar acceso a base de datos desde Django
docker-compose exec instipp_app python manage.py dbshell
# Ejecutar: SELECT 1;
```

### Ver Metricas

```bash
# CPU y memoria
docker stats

# Inspeccionar contenedor
docker-compose exec instipp_app df -h

# Ver tamaño de base de datos
docker-compose exec mysql_db mysql -u django_user -pdjango_pass123 -e "SELECT table_schema, ROUND(SUM(data_length)/1024/1024, 2) FROM information_schema.tables GROUP BY table_schema;"
```

---

## 🛠️ Troubleshooting Avanzado

### Limpiar Todo y Empezar de Nuevo

```bash
# Detener todo
docker-compose down -v

# Eliminar imágenes
docker rmi proyecto_instipp_app
docker rmi proyecto_majosport_app
docker rmi proyecto_gym_app

# Limpiar builder
docker builder prune

# Empezar de nuevo
docker-compose build
docker-compose up -d
```

### Inspeccionar Volumen MySQL

```bash
# Ver volúmenes
docker volume ls

# Inspeccionar volumen específico
docker volume inspect proyecto_mysql_data

# Acceder a los archivos (si es posible)
docker run -it --rm -v proyecto_mysql_data:/data alpine ls -la /data
```

### Restaurar desde Backup

```bash
# 1. Detener servicios
docker-compose down

# 2. Limpiar volumen
docker volume rm proyecto_mysql_data

# 3. Levantar MySQL
docker-compose up -d mysql_db

# 4. Esperar a que inicie
sleep 10

# 5. Restaurar datos
docker-compose exec -T mysql_db mysql -u root -prootpass123 < all_backup.sql

# 6. Levantar el resto
docker-compose up -d
```

---

## 📚 Recursos Útiles

```bash
# Django Management Commands
docker-compose exec instipp_app python manage.py help

# Django Help para comando específico
docker-compose exec instipp_app python manage.py help migrate

# MySQL Help
docker-compose exec mysql_db mysql --help | less

# Docker Compose Reference
docker-compose --help
```

---

**Nota:** Reemplazar `instipp_app` con `majosport_app` o `gym_app` según sea necesario.
