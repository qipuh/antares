# Antares Resources - Python + Vue.js

Sitio corporativo para Antares Resources (Ingenieros Consultores) con backend FastAPI y frontend Vue.js.

## Estructura del Proyecto

```
antares/
├── backend/          # FastAPI (Python)
│   ├── app/
│   │   ├── api/
│   │   │   └── router.py      # Endpoints API
│   │   ├── database.py        # Configuración BD
│   │   └── main.py            # App principal
│   ├── requirements.txt
│   └── .env
├── frontend/         # Vue.js + Vite
│   ├── src/
│   │   ├── js/
│   │   ├── css/
│   │   └── views/
│   ├── package.json
│   └── vite.config.js
└── main.py          # Entry point
```

## Instalación

### Backend (Python)

```bash
cd backend
python -m venv venv
venv\Scripts\activate.bat
pip install -r requirements.txt
```

### Frontend (Node.js)

```bash
cd frontend
npm install
```

## Ejecución

### Terminal 1 - Backend (FastAPI)

```bash
python main.py
```

Backend disponible en: **http://localhost:8000**
- API Docs: http://localhost:8000/docs

### Terminal 2 - Frontend (Vite)

```bash
cd frontend
npm run dev
```

Frontend disponible en: **http://localhost:5173**

## Endpoints API

- GET /api/services → Servicios
- GET /api/company → Info empresa
- POST /api/contact → Crear contacto
- GET /api/status → Estado API
