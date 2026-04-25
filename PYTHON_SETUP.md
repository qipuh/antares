# 🐍 Configuración Python (FastAPI)

## ¿Qué cambió?

- **Atrás:** Laravel (PHP)
- **Ahora:** FastAPI (Python)
- **Frontend:** Vue.js (sin cambios)

## ✅ Requisitos Previos

1. **Python 3.9+** instalado
   ```bash
   python --version
   ```
   Si no tienes: https://www.python.org/downloads/

2. **pip** (gestor de paquetes)
   ```bash
   pip --version
   ```

3. **Node.js** (para Vue.js)
   ```bash
   npm -v
   ```

## 🚀 Instalación Rápida

### Opción 1: Script automático (Windows)

Haz doble clic en:
```
run-python.bat
```

El script automáticamente:
- ✓ Verifica Python
- ✓ Crea venv (entorno virtual)
- ✓ Instala dependencias Python
- ✓ Instala dependencias NPM (si falta)
- ✓ Inicia Vite (5173)
- ✓ Inicia FastAPI (8000)

### Opción 2: Manual paso a paso

**Paso 1: Crear entorno virtual**
```bash
cd C:\laragon\www\antares
python -m venv venv
```

**Paso 2: Activar entorno virtual**
```bash
# Windows CMD
venv\Scripts\activate.bat

# Windows PowerShell
venv\Scripts\Activate.ps1

# Linux/Mac
source venv/bin/activate
```

**Paso 3: Instalar dependencias**
```bash
pip install -r requirements.txt
```

**Paso 4: Terminal 1 - Vite**
```bash
npm run dev
```

**Paso 5: Terminal 2 - FastAPI**
```bash
python -m uvicorn app.main:app --reload
```

**Paso 6: Abrir navegador**
```
http://localhost:8000
```

## 📁 Estructura del Proyecto

```
antares/
├── app/                    # Backend Python
│   ├── main.py            # Aplicación FastAPI principal
│   ├── database.py        # Configuración de BD
│   ├── api/
│   │   └── router.py      # Rutas de API
│   └── __init__.py
├── resources/
│   ├── js/                # Frontend Vue.js (sin cambios)
│   ├── css/
│   └── views/
├── requirements.txt       # Dependencias Python
├── .env.example          # Variables de entorno
├── venv/                 # Entorno virtual (creado)
└── run-python.bat        # Script de inicio

```

## 🔧 Configuración de Base de Datos

### En `.env`:

```env
DB_DRIVER=mysql
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=
DB_NAME=antares_resources
```

### Crear base de datos:

```sql
CREATE DATABASE antares_resources;
USE antares_resources;
```

### Usar PostgreSQL en lugar de MySQL:

```env
DB_DRIVER=postgresql
DB_HOST=localhost
DB_PORT=5432
DB_USER=postgres
DB_PASSWORD=password
DB_NAME=antares_resources
```

## 🔗 Endpoints API Disponibles

```
GET     /api/services          → Obtener servicios
GET     /api/company           → Info de la empresa
POST    /api/contact           → Crear contacto
GET     /api/contacts          → Obtener contactos (admin)
GET     /api/status            → Estado de la API
GET     /health                → Health check
GET     /docs                  → Documentación Swagger
GET     /redoc                 → Documentación ReDoc
```

## 🐛 Troubleshooting

### ❌ "Python not found"
**Solución:**
1. Instala Python desde https://www.python.org
2. Marca "Add Python to PATH"
3. Reinicia la terminal

### ❌ "ModuleNotFoundError"
**Solución:**
```bash
pip install -r requirements.txt
```

### ❌ "venv no se activa"
**Solución en PowerShell:**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
venv\Scripts\Activate.ps1
```

### ❌ Puerto 8000 ocupado
**Solución:**
```bash
python -m uvicorn app.main:app --reload --port 8001
```

### ❌ MySQL no conecta
**Verificar:**
1. MySQL está corriendo
2. Usuario y contraseña correctos
3. Base de datos existe

```bash
mysql -u root -p
CREATE DATABASE antares_resources;
```

## 📚 Aprender más

- **FastAPI Docs:** https://fastapi.tiangolo.com
- **Uvicorn:** https://www.uvicorn.org
- **SQLAlchemy:** https://www.sqlalchemy.org
- **Pydantic:** https://docs.pydantic.dev

## 💡 Tips

1. **Editar `.env`:** Personaliza configuración sin cambiar código
2. **Swagger UI:** Prueba API en http://localhost:8000/docs
3. **Hot reload:** FastAPI recarga automáticamente con cambios
4. **Logs:** Ve los logs en la terminal de FastAPI
5. **BD migrations:** Usa Alembic (futuro)

## 🎯 Próximos pasos

1. **Definir modelos** en `app/models.py`
2. **Crear endpoints** en `app/api/router.py`
3. **Conectar BD** en `app/database.py`
4. **Autenticación** (JWT)
5. **Tests** con pytest

## ✅ Checklist

- [ ] Python 3.9+ instalado
- [ ] pip funciona
- [ ] Node.js instalado
- [ ] requirements.txt tiene dependencias
- [ ] .env configurado
- [ ] BD creada
- [ ] venv funciona
- [ ] FastAPI inicia sin errores

---

**¡FastAPI está listo! 🚀**

Usa `run-python.bat` para iniciar todo.
