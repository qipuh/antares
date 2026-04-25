@echo off
chcp 65001 >nul 2>&1
color 0B
cls

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║   ANTARES RESOURCES - FastAPI + Vue.js (Python Version)       ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Verificar Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ✗ ERROR: Python no está instalado o no está en el PATH
    echo.
    echo Solución: Instala Python desde https://www.python.org
    echo           Asegúrate de marcar "Add Python to PATH"
    echo.
    pause
    exit /b 1
)

REM Obtener ruta del proyecto
cd /d %~dp0

echo ✓ Python detectado
python --version
echo.

REM Verificar venv
if not exist "venv" (
    echo ⚠️  Creando entorno virtual Python...
    python -m venv venv
    if %errorlevel% neq 0 (
        echo ✗ Error creando venv
        pause
        exit /b 1
    )
)

REM Activar venv
echo Activando entorno virtual...
call venv\Scripts\activate.bat

REM Instalar dependencias
if not exist "venv\Lib\site-packages\fastapi" (
    echo ⚠️  Instalando dependencias Python...
    pip install -q -r requirements.txt
    if %errorlevel% neq 0 (
        echo ✗ Error instalando dependencias
        pause
        exit /b 1
    )
)

echo ✓ Dependencias listas
echo.

REM Iniciar Frontend (Vite)
echo [1/2] Iniciando Frontend (Vite)...
echo ────────────────────────────
echo npm run dev
start "Antares - Vite (5173)" cmd /k npm run dev

timeout /t 4 /nobreak

REM Iniciar Backend (FastAPI)
echo.
echo [2/2] Iniciando Backend (FastAPI)...
echo ────────────────────────────
echo python -m uvicorn app.main:app --reload
echo.

start "Antares - FastAPI (8000)" cmd /k python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000

echo.
echo ════════════════════════════════════════════════════════════════
echo.
echo ✅ Servidores iniciados
echo.
echo   Frontend (Vite):  http://localhost:5173
echo   Backend (FastAPI): http://localhost:8000
echo   API Docs:         http://localhost:8000/docs
echo.
echo 🌐 ABRE EN TU NAVEGADOR: http://localhost:8000
echo.
echo ⚠️  Mantén ambas terminales abiertas
echo    Presiona Ctrl+C para detener cualquier servidor
echo.
echo ════════════════════════════════════════════════════════════════
echo.
pause
