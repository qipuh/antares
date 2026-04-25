@echo off
chcp 65001 >nul
color 0C
cls

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║              Deteniendo servidores de desarrollo...            ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

echo Terminando procesos...
taskkill /F /IM cmd.exe /T 2>nul

echo.
echo ✓ Servidores detenidos.
echo.
timeout /t 2
