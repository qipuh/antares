@echo off
chcp 65001 >nul
color 0B
cls

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║         ANTARES RESOURCES - Entorno de Desarrollo             ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Verificar si las dependencias están instaladas
if not exist "node_modules" (
    echo ⚠️  node_modules no encontrado. Instalando dependencias...
    echo.
    call npm install
    echo.
)

if not exist "vendor" (
    echo ⚠️  vendor no encontrado. Instalando dependencias PHP...
    echo.
    call composer install
    echo.
)

echo ✓ Iniciando servidores...
echo.
echo TERMINAL 1: Vite (Frontend)
echo ──────────────────────────────
echo npm run dev
echo.
echo TERMINAL 2: Laravel (Backend)
echo ──────────────────────────────
echo php artisan serve
echo.
echo URL: http://localhost:8000
echo.

REM Iniciar Vite en una nueva ventana
start "Antares - Vite Dev Server (5173)" cmd /k npm run dev

REM Esperar un poco para que Vite inicie
timeout /t 3 /nobreak

REM Iniciar Laravel en otra ventana
start "Antares - Laravel Server (8000)" cmd /k php artisan serve

echo.
echo ✓ Servidores iniciados. Se abrirán nuevas ventanas.
echo.
echo Abre en tu navegador: http://localhost:8000
echo.
timeout /t 2
