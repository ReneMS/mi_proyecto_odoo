# 🐳 Mi Proyecto Odoo 18

Entorno de desarrollo local de **Odoo 18** contenerizado con Docker Compose, listo para desplegarse en producción (VPS) con Nginx como proxy inverso.

![Odoo Version](https://img.shields.io/badge/Odoo-18.0-875A7B?style=flat-square&logo=odoo)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-17-336791?style=flat-square&logo=postgresql)
![Docker](https://img.shields.io/badge/Docker-Compose_v2-2496ED?style=flat-square&logo=docker)
![License](https://img.shields.io/badge/License-LGPL--3-blue?style=flat-square)

---

## 📋 Tabla de Contenidos

- [Descripción](#-descripción)
- [Stack Tecnológico](#-stack-tecnológico)
- [Estructura del Proyecto](#-estructura-del-proyecto)
- [Inicio Rápido](#-inicio-rápido)
- [Configuración Inicial](#-configuración-inicial)
- [Desarrollo de Módulos](#-desarrollo-de-módulos)
- [Comandos Útiles](#-comandos-útiles)
- [Backups](#-backups)
- [Despliegue a Producción](#-despliegue-a-producción-vps)
- [Seguridad](#-seguridad)
- [Autor](#-autor)

---

## 📝 Descripción

Este proyecto proporciona un entorno de desarrollo completo para Odoo 18 ERP utilizando Docker y Docker Compose. La arquitectura contenerizada garantiza:

- **Aislamiento total**: Sin conflictos de dependencias ni puertos con otros servicios.
- **Replicabilidad**: El mismo `docker-compose.yml` funciona en local y en producción.
- **Persistencia**: Los datos de Odoo y PostgreSQL se almacenan en volúmenes Docker.
- **Desarrollo ágil**: Los módulos personalizados se montan en tiempo real desde `./addons`.

---

## 🛠️ Stack Tecnológico

| Herramienta | Versión | Rol |
|---|---|---|
| **Odoo** | 18.0 (LTS) | ERP principal |
| **PostgreSQL** | 17 | Base de datos |
| **Docker Desktop** | 4.x+ | Motor de contenedores |
| **Docker Compose** | v2+ (CLI plugin) | Orquestación de servicios |
| **Nginx** | 1.26+ | Proxy inverso (producción) |
| **Certbot** | Latest | Certificados SSL Let's Encrypt |
| **Git** | 2.x | Control de versiones |

---

## 📁 Estructura del Proyecto

```
mi_proyecto_odoo/
├── addons/                      # Módulos personalizados
│   └── mi_modulo/               # Módulo de ejemplo
│       ├── __init__.py
│       ├── __manifest__.py      # Manifiesto (metadata del módulo)
│       ├── models/
│       │   ├── __init__.py
│       │   └── mi_modelo.py     # Modelo con flujo de estados
│       ├── views/
│       │   └── mi_modelo_views.xml  # Vistas: lista, formulario, búsqueda
│       ├── security/
│       │   └── ir.model.access.csv  # Permisos de acceso
│       ├── data/                # Datos iniciales (fixtures)
│       └── static/
│           └── description/     # Icono del módulo
├── config/
│   └── odoo.conf                # Configuración del servidor Odoo
├── nginx/
│   └── odoo.conf                # Config de Nginx para producción (VPS)
├── backups/                     # Respaldos de base de datos
├── scripts/
│   ├── backup.ps1               # Script de backup (PowerShell)
│   └── restore.ps1              # Script de restauración (PowerShell)
├── .env                         # Variables de entorno (NO en Git)
├── .gitignore                   # Exclusiones de Git
├── docker-compose.yml           # Servicios para desarrollo local
├── docker-compose.prod.yml      # Override para producción (VPS)
└── README.md                    # Este archivo
```

---

## 🚀 Inicio Rápido

### Prerequisitos

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (con WSL2 backend)
- Git

### 1. Clonar el repositorio

```bash
git clone https://github.com/RenéMS/mi_proyecto_odoo.git
cd mi_proyecto_odoo
```

### 2. Configurar variables de entorno

Crea un archivo `.env` en la raíz (no se incluye en Git por seguridad):

```env
POSTGRES_USER=odoo
POSTGRES_PASSWORD=tu_password_seguro
POSTGRES_DB=postgres
ODOO_MASTER_PASSWORD=master_password_seguro
```

### 3. Levantar los servicios

```bash
docker compose up -d
```

> ⏱️ La primera vez tardará 2-3 minutos descargando las imágenes.

### 4. Verificar que todo funciona

```bash
docker compose ps
```

Deberías ver ambos contenedores `running` y `healthy`:

```
NAME       IMAGE         STATUS                    PORTS
odoo-db    postgres:17   Up (healthy)              5432/tcp
odoo-web   odoo:18.0     Up                        0.0.0.0:8069->8069/tcp
```

### 5. Acceder a Odoo

Abre tu navegador en: **http://localhost:8069**

---

## ⚙️ Configuración Inicial

En la primera ejecución, Odoo muestra un formulario para crear la base de datos:

| Campo | Valor recomendado |
|---|---|
| **Master Password** | La definida en `.env` |
| **Database Name** | `dev_db` |
| **Email** | Tu email de administrador |
| **Password** | Contraseña segura |
| **Language** | Español |
| **Country** | Tu país |
| **Demo Data** | ✅ Marcar para desarrollo |

Después de crear la base de datos, activa el **Modo Desarrollador**:
- Ir a **Ajustes → Opciones Generales → Activar modo desarrollador**
- O directamente: `http://localhost:8069/web?debug=1`

---

## 💻 Desarrollo de Módulos

### Ciclo de trabajo

1. **Escribe código** en `./addons/tu_modulo/`
2. **Actualiza la lista** de aplicaciones en Odoo (Aplicaciones → Actualizar lista)
3. **Instala/Actualiza** tu módulo desde el panel de Aplicaciones
4. Si cambiaste **Python** (modelos, controladores): `docker compose restart web`
5. Si cambiaste **XML** (vistas): Solo actualiza el módulo desde Odoo (sin reiniciar)

### Estructura de un módulo

```python
# __manifest__.py
{
    'name': 'Mi Módulo',
    'version': '18.0.1.0.0',
    'depends': ['base'],
    'data': [
        'security/ir.model.access.csv',
        'views/mi_modelo_views.xml',
    ],
    'installable': True,
    'application': True,
}
```

### Módulo de ejemplo incluido

El proyecto incluye `mi_modulo` con:
- ✅ Modelo con campos básicos y flujo de estados (borrador → confirmado → hecho)
- ✅ Vista de lista con decoraciones de color por estado
- ✅ Vista de formulario con statusbar y botones de acción
- ✅ Vista de búsqueda con filtros y agrupaciones
- ✅ Permisos de acceso (usuarios y administradores)
- ✅ Menú principal en la barra de navegación

---

## 🔧 Comandos Útiles

### Gestión de contenedores

```bash
docker compose up -d          # Iniciar servicios
docker compose down            # Detener servicios
docker compose restart web     # Reiniciar solo Odoo
docker compose logs -f web     # Ver logs en tiempo real
docker compose ps              # Ver estado de contenedores
```

### Acceso a shells

```bash
docker compose exec web bash                    # Shell del contenedor Odoo
docker compose exec db psql -U odoo -d dev_db   # Consola PostgreSQL
```

### Gestión de módulos (CLI)

```bash
# Actualizar un módulo específico
docker compose exec web odoo -u mi_modulo -d dev_db --stop-after-init

# Instalar un módulo
docker compose exec web odoo -i mi_modulo -d dev_db --stop-after-init
```

---

## 💾 Backups

### Backup manual

```powershell
# PowerShell (Windows)
.\scripts\backup.ps1
```

```bash
# Bash (Linux/VPS)
docker compose exec -T db pg_dump -U odoo dev_db > backups/dev_db_$(date +%Y%m%d_%H%M%S).sql
```

### Restaurar backup

```powershell
# PowerShell (Windows)
.\scripts\restore.ps1 -archivoBackup "backups\dev_db_20260426_223000.sql"
```

---

## 🌐 Despliegue a Producción (VPS)

### Arquitectura

```
Internet → erp.tudominio.com → Nginx (HTTPS) → 127.0.0.1:8069 → Odoo Container
                                                 127.0.0.1:8072 → Odoo WebSocket
```

### Pasos

1. **Copiar archivos al VPS:**
   ```bash
   scp -r . usuario@IP_VPS:/opt/odoo/
   ```

2. **Configurar Nginx:**
   ```bash
   sudo cp nginx/odoo.conf /etc/nginx/sites-available/odoo.conf
   sudo ln -s /etc/nginx/sites-available/odoo.conf /etc/nginx/sites-enabled/
   sudo nginx -t && sudo systemctl reload nginx
   ```

3. **Obtener certificado SSL:**
   ```bash
   sudo certbot --nginx -d erp.tudominio.com
   ```

4. **Levantar con override de producción:**
   ```bash
   docker compose -f docker-compose.yml -f docker-compose.prod.yml up -d
   ```

### Diferencias desarrollo vs producción

| Aspecto | Desarrollo | Producción |
|---|---|---|
| Puertos Odoo | `0.0.0.0:8069` | `127.0.0.1:8069` |
| HTTPS | No | Sí (Certbot) |
| Proxy | Acceso directo | Nginx |
| `proxy_mode` | `False` | `True` |
| `log_level` | `debug` | `info` o `warn` |
| `workers` | `0` | `2-4` (según CPU) |
| Restart policy | `unless-stopped` | `always` |

---

## 🔒 Seguridad

- 🔐 Las credenciales se almacenan en `.env` (excluido de Git)
- 🔐 PostgreSQL no expone puertos en producción
- 🔐 Los puertos de Odoo se bindean a `127.0.0.1` en producción
- 🔐 Nginx maneja HTTPS con certificados Let's Encrypt
- 🔐 Headers de seguridad configurados (HSTS, X-Frame-Options, etc.)

### Checklist pre-producción

- [ ] Cambiar contraseñas por defecto
- [ ] Configurar `admin_passwd` seguro
- [ ] Activar HTTPS con Certbot
- [ ] Configurar firewall (UFW)
- [ ] Configurar backups automáticos con cron
- [ ] Bloquear `/web/database/manager` en Nginx

---

## 👤 Autor

**René Molina** — [renemolinasolis@gmail.com](mailto:renemolinasolis@gmail.com)

---

## 📄 Licencia

Este proyecto está bajo la licencia [LGPL-3.0](https://www.gnu.org/licenses/lgpl-3.0.html), compatible con Odoo Community Edition.
