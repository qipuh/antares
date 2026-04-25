@echo off
chcp 65001 >nul 2>&1
color 0A
cls

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║         DIAGNÓSTICO - ANTARES RESOURCES                        ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

echo Verificando ambiente...
echo.

REM Verificar Node.js
echo [1/5] Node.js
where npm >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ npm instalado
    npm --version
) else (
    echo ✗ npm NO encontrado
    echo   Descarga: https://nodejs.org
)
echo.

REM Verificar PHP en Laragon
echo [2/5] PHP (Laragon)
if exist "C:\laragon\bin\php\php-8.2.0-Win32-vs16-x64\php.exe" (
    echo ✓ PHP 8.2 encontrado
    "C:\laragon\bin\php\php-8.2.0-Win32-vs16-x64\php.exe" -v
) else if exist "C:\laragon\bin\php\php-7.4.21-Win32-vc15-x64\php.exe" (
    echo ✓ PHP 7.4 encontrado
    "C:\laragon\bin\php\php-7.4.21-Win32-vc15-x64\php.exe" -v
) else (
    echo ✗ PHP NO encontrado en Laragon
    echo   Verifica: C:\laragon\bin\php\
)
echo.

REM Verificar Composer
echo [3/5] Composer
if exist "C:\laragon\bin\composer.phar" (
    echo ✓ Composer encontrado
) else (
    echo ✗ Composer NO encontrado
)
echo.

REM Verificar node_modules
echo [4/5] Dependencias (npm)
if exist "node_modules" (
    echo ✓ node_modules existe (%cd%\node_modules)
    echo   Archivos: aproximadamente 200+
) else (
    echo ✗ node_modules NO existe
    echo   Ejecuta: npm install
)
echo.

REM Verificar vendor
echo [5/5] Dependencias (PHP)
if exist "vendor" (
    echo ✓ vendor existe (%cd%\vendor)
) else (
    echo ✗ vendor NO existe
    echo   Ejecuta: composer install
)
echo.

echo ════════════════════════════════════════════════════════════════
echo.

REM Mostrar recomendaciones
if not exist "node_modules" (
    echo ⚠️  FALTA: node_modules
    echo   Solución: npm install
    echo.
)

if not exist "vendor" (
    echo ⚠️  FALTA: vendor
    echo   Solución: composer install
    echo.
)

echo ✅ Si todo está de color verde, el proyecto está listo.
echo.
echo Para iniciar:
echo   1. Ejecuta: npm install (si falta node_modules)
echo   2. Ejecuta: composer install (si falta vendor)
echo   3. Haz doble clic en: start-dev.bat
echo.
pause
