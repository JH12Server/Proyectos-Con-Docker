# 🏗️ Arquitectura del Sistema

## Diagrama General

```
┌─────────────────────────────────────────────────────────────────┐
│                    HOST MACHINE (Tu Computadora)                │
│                                                                 │
│  ┌──────────────  DOCKER NETWORK: django_network ─────────┐  │
│  │                                                           │  │
│  │  ┌─────────────────┐      ┌─────────────────────────┐   │  │
│  │  │  INSTIPP App    │      │   MAJOSPORT App         │   │  │
│  │  │                 │      │                         │   │  │
│  │  │ Port: 8000      │      │ Port: 8001              │   │  │
│  │  │ Django 4.2      │      │ Django 4.2              │   │  │
│  │  │ Python 3.11     │      │ Python 3.11             │   │  │
│  │  │                 │      │                         │   │  │
│  │  │ ┌─────────────┐ │      │ ┌─────────────────────┐ │   │  │
│  │  │ │ Migrations ◄──┼──────►│ Migrations              │ │   │  │
│  │  │ └─────────────┘ │      │ └─────────────────────┘ │   │  │
│  │  └─────────────────┘      └─────────────────────────┘   │  │
│  │           │                           │                   │  │
│  │           ▼                           ▼                   │  │
│  │  ┌─────────────────────────────────────────────────────┐ │  │
│  │  │                   MYSQL DATABASE                     │ │  │
│  │  │  (Host: mysql_db, Port: 3306 internal)             │ │  │
│  │  │                                                     │ │  │
│  │  │  ┌──────────────────────────────────────────────┐ │ │  │
│  │  │  │ instipp_db          │  majosport_db          │ │ │  │
│  │  │  │ (asistencia)        │  (pedidos)             │ │ │  │
│  │  │  │                     │                        │ │ │  │
│  │  │  │ User: django_user   │  User: django_user    │ │ │  │
│  │  │  │ Pass: django_pass.. │  Pass: django_pass..  │ │ │  │
│  │  │  └──────────────────────────────────────────────┘ │ │  │
│  │  └─────────────────────────────────────────────────────┘ │  │
│  │           ▲                                               │  │
│  │           │ Volumen: mysql_data (persistencia)          │  │
│  │           │                                               │  │
│  │  ┌────────────────┐                                      │  │
│  │  │  GYM App       │                                      │  │
│  │  │                │                                      │  │
│  │  │ Port: 8002     │                                      │  │
│  │  │ Django 4.2     │                                      │  │
│  │  │ Python 3.11    │                                      │  │
│  │  │                │                                      │  │
│  │  │ ┌────────────┐ │                                      │  │
│  │  │ │ SQLite DB  │ │                                      │  │
│  │  │ │ (local)    │ │                                      │  │
│  │  │ └────────────┘ │                                      │  │
│  │  └────────────────┘                                      │  │
│  │                                                           │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                  │
│  Acceso desde tu máquina:                                       │
│  • http://localhost:8000   (INSTIPP)                           │
│  • http://localhost:8001   (MAJOSPORT)                         │
│  • http://localhost:8002   (GYM)                               │
│  • localhost:3306          (MySQL)                             │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## Flujo de Datos

```
┌──────────────────────────────────────────────────────────────┐
│                      USER / CLIENT                           │
│                   (Tu navegador)                             │
└──────────────┬───────────────────────────────────────────────┘
               │
               │ HTTP Request
               │ GET http://localhost:8000/api/estudiantes/
               │
       ┌───────▼──────────────────────────────────────────────┐
       │          HTTP Router (nginx/gunicorn)                │
       │  Port 8000 ◄──────────────────┐                     │
       │  Port 8001 ◄──────────────────┤                     │
       │  Port 8002 ◄──────────────────┤                     │
       └───────┬──────────────────────────────────────────────┘
               │
       ┌───────▼──────────────────────────────────┐
       │    Docker Network: django_network        │
       │                                          │
       │  ┌──────────────────────────────────┐   │
       │  │      Django Application          │   │
       │  │  (instipp_app / majosport_app)   │   │
       │  │                                  │   │
       │  │  1. URL Router                   │   │
       │  │  2. View Function/Class          │   │
       │  │  3. Business Logic               │   │
       │  │  4. Model Query                  │   │
       │  └────────────┬─────────────────────┘   │
       │               │                         │
       │               │ ORM Query               │
       │               │                         │
       │  ┌────────────▼─────────────────────┐   │
       │  │     Database Connection          │   │
       │  │  • MySQL Connector               │   │
       │  │  • Connection Pool               │   │
       │  │  • Query Translation             │   │
       │  └────────────┬─────────────────────┘   │
       │               │                         │
       └───────────────┼─────────────────────────┘
                       │
                ┌──────▼──────────────────┐
                │   MySQL Server          │
                │  (mysql_db container)   │
                │                         │
                │  ┌──────────────────┐   │
                │  │  InnoDB Engine   │   │
                │  │  Queries         │   │
                │  │  Transactions    │   │
                │  └──────────────────┘   │
                │                         │
                │  ┌──────────────────┐   │
                │  │  Data Storage    │   │
                │  │  (mysql_data)    │   │
                │  └──────────────────┘   │
                └─────────────────────────┘

       Response Flow (inverso)
       ◄───────────────────────────────────────
```

---

## Estructura de Proyectos

```
INSTIPP Project (Puerto 8000)
│
├── manage.py
├── settings.py
│   ├── DEBUG = True/False
│   ├── DB_ENGINE = 'django.db.backends.mysql'
│   ├── DB_NAME = 'instipp_db'
│   ├── INSTALLED_APPS
│   │   ├── django.contrib.admin
│   │   ├── django.contrib.auth
│   │   └── rest_framework
│   ├── MIDDLEWARE
│   ├── TEMPLATES
│   └── DATABASES = {...}
│
├── urls.py
│   ├── admin/
│   ├── api/
│   └── ...
│
├── wsgi.py
│
├── Dockerfile
│
├── requirements.txt
│   ├── Django==4.2.7
│   ├── djangorestframework==3.14.0
│   ├── mysqlclient==2.2.0
│   └── ...
│
└── [Apps - a crear]
    ├── estudiantes/
    │   ├── models.py
    │   ├── views.py
    │   ├── urls.py
    │   ├── serializers.py
    │   └── admin.py
    │
    └── asistencia/
        ├── models.py
        ├── views.py
        └── ...
```

---

## Ciclo de Vida de una Petición

```
1. Usuario accede a: http://localhost:8000/api/estudiantes/

2. Docker:
   • Recibe petición en puerto 8000
   • Enruta a contenedor instipp_app
   • Ejecuta proceso Django

3. Django:
   • URLconf (urls.py) mapea ruta a vista
   • Vista procesa la lógica
   • Modelo accede a base de datos

4. ORM Django:
   • Traduce queries Python a SQL
   • Ejecuta SELECT en MySQL

5. MySQL:
   • Recibe query SQL
   • Busca datos en tabla estudiantes
   • Retorna resultados

6. Response:
   • Django serializa datos a JSON
   • REST Framework formatea respuesta
   • Retorna al cliente (navegador)

7. Navegador:
   • Renderiza respuesta JSON
   • Muestra datos al usuario
```

---

## Persistencia de Datos

```
┌─────────────────────────────────────────────────────────────┐
│              DOCKER VOLUMES (Persistencia)                  │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  mysql_data  (Nombrado)                             │   │
│  │  │                                                  │   │
│  │  ├─ Host:    /var/lib/docker/volumes/...           │   │
│  │  ├─ Contenedor: /var/lib/mysql/                    │   │
│  │  │                                                  │   │
│  │  └─ Contiene:                                      │   │
│  │     ├─ instipp_db (tablas, índices, datos)        │   │
│  │     └─ majosport_db (tablas, índices, datos)      │   │
│  │                                                    │   │
│  │  Persiste incluso si:                              │   │
│  │  ✓ docker-compose down                             │   │
│  │  ✓ Reinicio del servidor                           │   │
│  │  ✓ Actualización de imagen                         │   │
│  │                                                    │   │
│  │  Se pierde si:                                     │   │
│  │  ✗ docker-compose down -v  (elimina volumen)      │   │
│  │  ✗ docker volume rm mysql_data                     │   │
│  │                                                    │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  SQLite (Vinculación por Bind Mount)                │   │
│  │  │                                                  │   │
│  │  ├─ Host:       ./gym_project/db.sqlite3           │   │
│  │  ├─ Contenedor: /app/db.sqlite3                    │   │
│  │  │                                                  │   │
│  │  └─ Ventajas:                                      │   │
│  │     ✓ Archivo local (fácil de respaldar)          │   │
│  │     ✓ Ver directamente en tu máquina              │   │
│  │     ✓ Control total                                │   │
│  │                                                    │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## Network Docker

```
┌──────────────────────────────────────────────────┐
│         Docker Network: django_network           │
│         (Bridge Network)                         │
│                                                  │
│  Contenedores conectados:                        │
│  • instipp_app      (host: instipp_app)         │
│  • majosport_app    (host: majosport_app)       │
│  • gym_app          (host: gym_app)             │
│  • mysql_db         (host: mysql_db)            │
│                                                  │
│  Características:                                │
│  ✓ Comunicación interna entre contenedores      │
│  ✓ DNS automático (hostname resolution)         │
│  ✓ Aislamiento de otras redes                   │
│  ✓ Bridge automático a host                     │
│                                                  │
│  Ejemplo de conexión:                            │
│  django_app → mysql_db:3306                     │
│  (no usa localhost, usa hostname interno)       │
│                                                  │
└──────────────────────────────────────────────────┘
```

---

## Mapeo de Puertos

```
HOST MACHINE              CONTAINERS
─────────────             ──────────

localhost:8000       ──►  instipp_app:8000
localhost:8001       ──►  majosport_app:8000  (mismo puerto interno)
localhost:8002       ──►  gym_app:8000        (mismo puerto interno)

localhost:3306       ──►  mysql_db:3306

# Nota: Los contenedores Django usan puerto 8000 internamente
# pero se mapean a puertos diferentes en el host
```

---

## Dependencias Entre Servicios

```
Orden de inicio:

1. mysql_db (base de datos)
   └─ Health check cada 5 segundos
   └─ Retries hasta 10

2. instipp_app (espera a mysql_db)
   ├─ depends_on: mysql_db ✓
   ├─ Ejecuta migraciones automáticas
   └─ Inicia servidor Django

3. majosport_app (espera a mysql_db)
   ├─ depends_on: mysql_db ✓
   ├─ Ejecuta migraciones automáticas
   └─ Inicia servidor Django

4. gym_app (sin dependencias externas)
   ├─ SQLite local
   ├─ Ejecuta migraciones automáticas
   └─ Inicia servidor Django

Resultado: Todos servicios listos y comunicados
```

---

## Variables de Entorno

```
┌──────────────────────────────────────────────────┐
│         docker-compose.yml Environment           │
│                                                  │
│  mysql_db:                                       │
│  ├─ MYSQL_ROOT_PASSWORD: rootpass123            │
│  ├─ MYSQL_DATABASE: instipp_db                  │
│  ├─ MYSQL_USER: django_user                     │
│  └─ MYSQL_PASSWORD: django_pass123              │
│                                                  │
│  instipp_app:                                    │
│  ├─ DEBUG: True                                 │
│  ├─ SECRET_KEY: tu-clave-secreta                │
│  ├─ DB_ENGINE: django.db.backends.mysql        │
│  ├─ DB_NAME: instipp_db                         │
│  ├─ DB_USER: django_user                        │
│  ├─ DB_PASSWORD: django_pass123                 │
│  ├─ DB_HOST: mysql_db  ◄─── Nombre del servicio │
│  └─ DB_PORT: 3306                               │
│                                                  │
│  (Similar para majosport_app)                    │
│                                                  │
│  gym_app:                                        │
│  ├─ DEBUG: True                                 │
│  ├─ SECRET_KEY: tu-clave-secreta                │
│  ├─ DB_ENGINE: django.db.backends.sqlite3      │
│  └─ DB_NAME: /app/db.sqlite3                    │
│                                                  │
└──────────────────────────────────────────────────┘
```

---

## Flujo de Desarrollo

```
┌─────────────────────────────────────────────────────────┐
│                  Workflow de Desarrollo                 │
│                                                         │
│  1. Editar código (hot reload automático)              │
│     $ nano instipp_project/models.py                   │
│     $ nano instipp_project/views.py                    │
│                   │                                     │
│                   ▼                                     │
│  2. Cambios reflejados en contenedor                   │
│     (volumen bind mount)                               │
│                   │                                     │
│                   ▼                                     │
│  3. Crear migraciones                                  │
│     $ docker-compose exec instipp_app ...makemigrations│
│                   │                                     │
│                   ▼                                     │
│  4. Aplicar migraciones                                │
│     $ docker-compose exec instipp_app ...migrate       │
│                   │                                     │
│                   ▼                                     │
│  5. Probar en navegador                                │
│     http://localhost:8000                              │
│                   │                                     │
│                   ▼                                     │
│  6. Commit a Git                                       │
│     $ git add .                                        │
│     $ git commit -m "msg"                              │
│                   │                                     │
│                   ▼                                     │
│  7. Push a GitHub                                      │
│     $ git push origin main                             │
│                                                         │
│  Ciclo continuo ──────────────────┐                    │
│  └────────────────────────────────┘                    │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## Escalabilidad Futura

```
Estructura actual:
┌────────────────────────────────────────┐
│      docker-compose.yml                │
│  (3 servicios + 1 BD en 1 archivo)    │
└────────────────────────────────────────┘

Escalable a:
┌────────────────────────────────────────┐
│      Kubernetes / Swarm                │
│  (Múltiples nodos, load balancing)    │
└────────────────────────────────────────┘

Con:
• Multiple réplicas de cada servicio
• Load balancer (nginx, HAProxy)
• Caché distribuida (Redis)
• Message broker (RabbitMQ, Celery)
• Monitoreo (Prometheus, Grafana)
```

---

## Resumen de Componentes

| Componente | Tipo | Versión | Rol |
|------------|------|---------|-----|
| Python | Lenguaje | 3.11 | Runtime |
| Django | Framework | 4.2.7 | Web Framework |
| DRF | Librería | 3.14.0 | REST API |
| MySQL | BD Relacional | 8.0 | Datos persistentes |
| SQLite | BD Embedded | 3 | BD local GYM |
| Docker | Contenedor | 20.10+ | Aislamiento |
| Docker Compose | Orquestación | 1.29+ | Gestión servicios |

---

**Diagrama creado: Diciembre 2025**  
**Arquitectura: Multi-container Docker con Django + MySQL**
