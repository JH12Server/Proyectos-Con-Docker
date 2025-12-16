# 🌐 Guía Completa: Git y GitHub

Este documento contiene los pasos detallados para inicializar Git, conectar con GitHub y hacer push del proyecto.

## 📝 Tabla de Contenidos

1. [Configuración Inicial de Git](#configuración-inicial-de-git)
2. [Crear Repositorio Local](#crear-repositorio-local)
3. [Crear Repositorio en GitHub](#crear-repositorio-en-github)
4. [Conectar Local con Remoto](#conectar-local-con-remoto)
5. [Primer Commit y Push](#primer-commit-y-push)
6. [Flujo de Trabajo Diario](#flujo-de-trabajo-diario)
7. [Solución de Problemas](#solución-de-problemas)

---

## Configuración Inicial de Git

### Windows (PowerShell o CMD)

```bash
# Verificar si Git está instalado
git --version

# Si no está instalado, descargar de: https://git-scm.com/download/win
```

### Linux/Mac

```bash
# Verificar instalación
git --version

# Si no está instalado:
# macOS: brew install git
# Linux: sudo apt-get install git
```

### Configurar Usuario Global (Una sola vez)

```bash
# Configurar nombre
git config --global user.name "Tu Nombre Completo"

# Configurar email
git config --global user.email "tu.email@ejemplo.com"

# Verificar configuración
git config --global --list
```

### Configuración Local (Opcional, por proyecto)

```bash
cd "Proyectos Con Docker"

# Configurar solo para este proyecto
git config user.name "Tu Nombre"
git config user.email "tu.email@ejemplo.com"

# Ver configuración local
git config --list
```

---

## Crear Repositorio Local

### Paso 1: Navegar a la carpeta del proyecto

#### Windows
```powershell
cd "C:\Users\TU_USUARIO\Downloads\Proyectos Con Docker"
```

#### Linux/Mac
```bash
cd ~/Downloads/"Proyectos Con Docker"
```

### Paso 2: Inicializar repositorio Git

```bash
git init
```

**Resultado esperado:**
```
Initialized empty Git repository in C:/Users/.../Proyectos Con Docker/.git/
```

### Paso 3: Verificar el estado

```bash
git status
```

**Resultado esperado:**
```
On branch master

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .dockerignore
        .env.example
        .gitignore
        README.md
        docker-compose.yml
        ...

nothing added to commit but untracked files present (track with git)
```

---

## Crear Repositorio en GitHub

### Paso 1: Ir a GitHub

1. Abrir navegador e ir a [https://github.com/new](https://github.com/new)
2. Si no has iniciado sesión, hazlo con tu cuenta

### Paso 2: Crear Nuevo Repositorio

Rellenar el formulario:

| Campo | Valor |
|-------|-------|
| Repository name | `Proyectos-Con-Docker` |
| Description | `Three Django Projects with Docker and Docker Compose` |
| Privacy | Public o Private (según prefieras) |

### Paso 3: Opciones Importantes

**❌ NO MARCAR:**
- [ ] Add a README file
- [ ] Add .gitignore
- [ ] Choose a license

*Porque ya los tenemos localmente*

### Paso 4: Crear Repositorio

Click en "Create repository"

GitHub mostrará un mensaje con comandos. **NO ejecutes los comandos aún**, vamos a hacerlo en el siguiente paso.

---

## Conectar Local con Remoto

### Paso 1: Copiar URL del Repositorio

En GitHub, después de crear el repositorio, verás algo como:

```
https://github.com/TU_USUARIO/Proyectos-Con-Docker.git
```

O con SSH:

```
git@github.com:TU_USUARIO/Proyectos-Con-Docker.git
```

*Recomendamos HTTPS para principiantes*

### Paso 2: Agregar Remoto

```bash
git remote add origin https://github.com/TU_USUARIO/Proyectos-Con-Docker.git
```

**Reemplazar:**
- `TU_USUARIO` con tu nombre de usuario de GitHub
- `Proyectos-Con-Docker` si nombraste diferente

### Paso 3: Verificar Remoto

```bash
git remote -v
```

**Resultado esperado:**
```
origin  https://github.com/TU_USUARIO/Proyectos-Con-Docker.git (fetch)
origin  https://github.com/TU_USUARIO/Proyectos-Con-Docker.git (push)
```

---

## Primer Commit y Push

### Paso 1: Agregar Archivos al Staging Area

```bash
git add .
```

### Paso 2: Verificar qué se va a commitear

```bash
git status
```

**Resultado esperado:**
```
On branch master

No commits yet

Changes to be committed:
  (use "rm --cached <file>..." to unstage)
        new file:   .dockerignore
        new file:   .env.example
        new file:   .gitignore
        new file:   README.md
        ...
```

### Paso 3: Hacer Commit Inicial

```bash
git commit -m "Initial Dockerized Setup: 3 Django projects with Docker Compose"
```

**Resultado esperado:**
```
[master (root-commit) abc1234] Initial Dockerized Setup: 3 Django projects with Docker Compose
 20 files changed, 1500 insertions(+)
 create mode 100644 .dockerignore
 create mode 100644 .env.example
 ...
```

### Paso 4: Cambiar Rama a Main (si es necesario)

*GitHub cambió la rama por defecto de `master` a `main`*

```bash
git branch -M main
```

### Paso 5: Push a GitHub

```bash
git push -u origin main
```

**Primera vez necesitarás autenticación:**

#### Opción A: HTTPS (Con Token Personal Access)

1. GitHub pedirá usuario y contraseña
2. Para contraseña, usar **Personal Access Token** (no la contraseña normal)
3. Crear token en: Settings → Developer settings → Personal access tokens

**Pasos para crear token:**

1. Ir a [https://github.com/settings/tokens](https://github.com/settings/tokens)
2. Click "Generate new token"
3. Seleccionar scopes: `repo` (acceso completo a repositorios privados)
4. Copiar el token generado
5. Usar ese token como contraseña

#### Opción B: SSH (Más seguro)

Si ya tienes SSH configurado:

```bash
git remote set-url origin git@github.com:TU_USUARIO/Proyectos-Con-Docker.git
git push -u origin main
```

**Configurar SSH (si no lo tienes):**

```bash
# 1. Generar clave SSH
ssh-keygen -t ed25519 -C "tu.email@ejemplo.com"

# 2. Agregar clave a SSH agent (Linux/Mac)
ssh-add ~/.ssh/id_ed25519

# 3. Agregar clave pública a GitHub
# Copiar contenido de ~/.ssh/id_ed25519.pub
# Ir a GitHub → Settings → SSH and GPG keys → New SSH key
# Pegar y guardar
```

### Paso 6: Verificar Push

Ir a tu repositorio en GitHub (https://github.com/TU_USUARIO/Proyectos-Con-Docker)

Deberías ver todos tus archivos en la rama `main`.

---

## Flujo de Trabajo Diario

### Cuando hagas cambios locales:

```bash
# 1. Ver cambios
git status

# 2. Agregar cambios
git add .

# 3. Commit con mensaje descriptivo
git commit -m "Descripción de los cambios"

# 4. Push a GitHub
git push origin main
```

### Ejemplos de mensajes de commit buenos:

```bash
git commit -m "Add user authentication to INSTIPP project"
git commit -m "Fix MySQL connection timeout issue"
git commit -m "Update Django requirements to 4.2.8"
git commit -m "Add email functionality to majosport_app"
```

### Si clonas el repositorio en otra máquina:

```bash
# 1. Clonar
git clone https://github.com/TU_USUARIO/Proyectos-Con-Docker.git

# 2. Entrar al directorio
cd Proyectos-Con-Docker

# 3. Levantar servicios
docker-compose up -d
```

---

## Solución de Problemas

### Error: "fatal: not a git repository"

```bash
# Solución: Estás fuera del directorio del repositorio
cd "Proyectos Con Docker"
git status
```

### Error: "fatal: destination path already exists"

```bash
# Solución: El directorio ya existe
# Usar: git init en el directorio existente
cd "Proyectos Con Docker"
git init
```

### Error: "fatal: remote origin already exists"

```bash
# Solución: Ya existe un remoto
# Ver remoto actual
git remote -v

# Remover remoto
git remote remove origin

# Agregar nuevo remoto
git remote add origin https://github.com/TU_USUARIO/nuevo-repo.git
```

### Error: "Permission denied (publickey)"

```bash
# Solución: Problema con SSH
# Usar HTTPS en lugar de SSH
git remote set-url origin https://github.com/TU_USUARIO/Proyectos-Con-Docker.git
```

### Error: "fatal: authentication failed"

```bash
# Solución: Token expirado o contraseña incorrecta
# 1. Usar token de acceso personal, no contraseña
# 2. Generar nuevo token en GitHub settings
# 3. O configurar HTTPS credential helper

# Windows: Credential Manager
# Linux/Mac: Credential helper
git config --global credential.helper store
```

### Ver historial de commits

```bash
git log
git log --oneline
git log --graph --oneline --all
```

### Deshacer cambios

```bash
# Ver cambios sin staged
git diff

# Deshacer cambios en archivo no staged
git checkout nombre_archivo

# Deshacer cambios en archivo staged
git reset HEAD nombre_archivo

# Deshacer último commit (pero mantener cambios)
git reset --soft HEAD~1

# Deshacer último commit (eliminar cambios)
git reset --hard HEAD~1
```

### Cambiar último commit

```bash
# Si olvidaste agregar archivos
git add archivo_olvidado
git commit --amend --no-edit
git push origin main --force-with-lease
```

---

## Convenciones de Commits

Para mantener un historial limpio, seguir estas convenciones:

```
feat: Agregar nueva funcionalidad
fix: Arreglar un bug
docs: Cambios en documentación
style: Cambios que no afectan el código (espacios, etc)
refactor: Cambios que reorganizan código
perf: Cambios que mejoran performance
test: Agregar o actualizar tests
chore: Cambios en build, dependencias, etc
```

**Ejemplos:**

```bash
git commit -m "feat: Add student registration form to INSTIPP"
git commit -m "fix: Resolve database connection timeout"
git commit -m "docs: Update README with new setup instructions"
git commit -m "refactor: Reorganize Django app structure"
```

---

## Colaboración en Equipo

### Si otros van a contribuir:

1. En GitHub, ir a Settings → Collaborators
2. Agregar sus usuarios de GitHub
3. Ellos pueden hacer push directamente

### Flujo con múltiples desarrolladores:

```bash
# Siempre antes de empezar a trabajar
git pull origin main

# Trabajar en rama separada (recomendado)
git checkout -b feature/mi-feature

# Hacer commits
git commit -m "..."

# Push de rama
git push origin feature/mi-feature

# En GitHub: Crear Pull Request para review
# Después de aprobación: Merge
```

---

## 📚 Recursos Adicionales

- [Git Official Documentation](https://git-scm.com/doc)
- [GitHub Docs](https://docs.github.com)
- [Atlassian Git Tutorial](https://www.atlassian.com/git/tutorials)
- [GitHub Desktop](https://desktop.github.com/) - Interfaz gráfica

---

## ✅ Checklist - Primeros Pasos

- [ ] Git instalado y configurado
- [ ] Repositorio local inicializado (`git init`)
- [ ] Repositorio creado en GitHub
- [ ] Remoto agregado (`git remote add origin ...`)
- [ ] Archivos agregados al staging (`git add .`)
- [ ] Primer commit hecho (`git commit -m "..."`)
- [ ] Rama renombrada a main (`git branch -M main`)
- [ ] Push a GitHub (`git push -u origin main`)
- [ ] Verificado en GitHub que todo esté subido
- [ ] Otros desarrolladores pueden clonar el repo

---

**¡Listo! Tu proyecto está en GitHub y listo para ser compartido y colaborar. 🎉**
