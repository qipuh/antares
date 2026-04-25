@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul 2>&1
color 0B
cls

REM Detectar Laragon path
set "LARAGON_PATH=C:\laragon"
set "PHP_PATH=%LARAGON_PATH%\bin\php\php-8.2.0-Win32-vs16-x64"
set "COMPOSER_PATH=%LARAGON_PATH%\bin\composer.phar"
set "NODE_PATH=C:\Program Files\nodejs"

REM Verificar si PHP existe en Laragon
if not exist "%PHP_PATH%\php.exe" (
    echo.
    echo ⚠️  ERROR: No se encontró PHP en Laragon
    echo    Esperado: %PHP_PATH%\php.exe
    echo.
    echo ✅ SOLUCIÓN: Asegúrate que Laragon está instalado en C:\laragon
    echo.
    pause
    exit /b 1
)

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║         ANTARES RESOURCES - Entorno de Desarrollo             ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Mostrar configuración
echo ✓ PHP:      %PHP_PATH%\php.exe
echo ✓ Node:     npm v10.9.2
echo.

REM Verificar si las dependencias están instaladas
if not exist "node_modules" (
    echo ⚠️  node_modules no encontrado. Instalando...
    echo.
    call npm install
    echo.
)

if not exist "vendor" (
    echo ⚠️  vendor no encontrado. Instalando...
    echo.
    call "%PHP_PATH%\php.exe" "%COMPOSER_PATH%" install
    echo.
)

echo ✓ Iniciando servidores...
echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║ TERMINAL 1: Vite (Frontend)                                    ║
echo ║ npm run dev (http://localhost:5173)                            ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Iniciar Vite
start "Antares - Vite (5173)" cmd /k npm run dev

REM Esperar a que Vite inicie
timeout /t 4 /nobreak

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║ TERMINAL 2: Laravel (Backend)                                  ║
echo ║ php artisan serve (http://localhost:8000)                      ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Iniciar Laravel con PHP de Laragon
start "Antares - Laravel (8000)" cmd /k "%PHP_PATH%\php.exe" artisan serve

echo.
echo ✓ ¡Servidores iniciados!
echo.
echo 🌐 Abre en tu navegador: http://localhost:8000
echo.
echo 📝 Notas:
echo    - Ambas terminales deben mantenerse abiertas
echo    - Los cambios en archivos .vue se actualizan automáticamente
echo    - Presiona Ctrl+C en cualquier terminal para detener
echo.
pause
