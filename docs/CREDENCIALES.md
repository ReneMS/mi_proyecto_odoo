# 🔐 Gestión de Credenciales y Seguridad

Este documento sirve como referencia rápida para gestionar las contraseñas del entorno de desarrollo (rama `dev`). 
Las contraseñas de producción **nunca** deben almacenarse en el repositorio.

---

## 👤 1. Contraseña del Administrador de Odoo (Interfaz Web)

Esta es la cuenta principal (`admin`) que se crea al inicializar la base de datos de Odoo.

**Credenciales actuales por defecto:**
* **Email:** `admin@tudominio.com`
* **Contraseña:** `Admin2026Secure!`

### ¿Cómo cambiarla?
1. Inicia sesión en [http://localhost:8069](http://localhost:8069) con tu correo y contraseña actuales.
2. En la esquina superior derecha, haz clic en tu nombre / foto de perfil y selecciona **Mi Perfil**.
3. Ve a la pestaña de **Seguridad de la Cuenta** y selecciona **Cambiar Contraseña**.
4. Introduce tu contraseña anterior y la nueva contraseña que desees utilizar de ahora en adelante.

---

## ⚙️ 2. Odoo Master Password

Esta contraseña se utiliza exclusivamente para acceder al gestor de bases de datos de Odoo (`/web/database/manager`) y permite crear, eliminar, o respaldar bases de datos desde la interfaz.

**Credencial actual de desarrollo:**
* **Contraseña Maestra:** `Master_Odoo_Admin_2026!`

### ¿Cómo cambiarla?
1. Abre el archivo `.env` en la raíz del proyecto y actualiza:
   `ODOO_MASTER_PASSWORD=TuNuevaContraseñaMaestra!`
2. Abre el archivo `config/odoo.conf` y actualiza la línea:
   `admin_passwd = TuNuevaContraseñaMaestra!`
3. Reinicia el contenedor web de Odoo para aplicar los cambios:
   ```bash
   docker compose restart web
   ```

---

## 🐘 3. Contraseña de PostgreSQL

Es la contraseña que el contenedor de Odoo utiliza para conectarse al contenedor de base de datos.

**Credenciales actuales de desarrollo:**
* **Usuario:** `odoo`
* **Contraseña:** `DevOdoo_Db_Pass_2026!`
* **Base de datos:** `postgres` (y `dev_db` para Odoo)

### ¿Cómo cambiarla sin perder datos?
1. **Paso 1:** Actualiza la contraseña directamente dentro del contenedor de PostgreSQL ejecutando este comando en la terminal de tu proyecto:
   ```bash
   docker compose exec db psql -U odoo -d postgres -c "ALTER USER odoo WITH PASSWORD 'TuNuevaContraseñaDB!';"
   ```
2. **Paso 2:** Abre el archivo `.env` y actualiza:
   `POSTGRES_PASSWORD=TuNuevaContraseñaDB!`
3. **Paso 3:** Abre el archivo `config/odoo.conf` y actualiza:
   `db_password = TuNuevaContraseñaDB!`
4. **Paso 4:** Reinicia el contenedor web para que Odoo se conecte con la nueva contraseña:
   ```bash
   docker compose restart web
   ```
