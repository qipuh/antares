@echo off
chcp 65001 >nul 2>&1
color 0B
cls

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║         INSTALACIÓN DE DEPENDENCIAS - ANTARES RESOURCES        ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Instalar Node.js dependencies
echo [1/2] Instalando dependencias NPM...
echo ─────────────────────────────────
npm install
if %errorlevel% neq 0 (
    echo.
    echo ✗ Error instalando npm dependencies
    echo   Verifica que npm esté instalado
    pause
    exit /b 1
)
echo ✓ NPM dependencies instaladas
echo.

REM Instalar PHP dependencies
echo [2/2] Instalando dependencias PHP...
echo ────────────────────────────────
if exist "C:\laragon\bin\php\php-8.2.0-Win32-vs16-x64\php.exe" (
    set "PHP_EXE=C:\laragon\bin\php\php-8.2.0-Win32-vs16-x64\php.exe"
) else if exist "C:\laragon\bin\php\php-7.4.21-Win32-vc15-x64\php.exe" (
    set "PHP_EXE=C:\laragon\bin\php\php-7.4.21-Win32-vc15-x64\php.exe"
) else (
    echo ✗ PHP no encontrado en Laragon
    echo   Verifica: C:\laragon\bin\php\
    pause
    exit /b 1
)

"%PHP_EXE%" "C:\laragon\bin\composer.phar" install
if %errorlevel% neq 0 (
    echo.
    echo ✗ Error instalando composer dependencies
    pause
    exit /b 1
)
echo ✓ PHP dependencies instaladas
echo.

echo ════════════════════════════════════════════════════════════════
echo.
echo ✅ ¡Instalación completada!
echo.
echo Próximo paso:
echo   Haz doble clic en: start-dev.bat
echo.
pause
