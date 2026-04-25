# Script para iniciar Antares Resources en desarrollo (PowerShell)
# Uso: ./start-dev.ps1

Write-Host "`n" -ForegroundColor Green
Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                                                                ║" -ForegroundColor Cyan
Write-Host "║         ANTARES RESOURCES - Entorno de Desarrollo             ║" -ForegroundColor Cyan
Write-Host "║                                                                ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host "`n"

# Verificar si node_modules existe
if (-not (Test-Path "node_modules")) {
    Write-Host "⚠️  node_modules no encontrado. Instalando dependencias NPM..." -ForegroundColor Yellow
    Write-Host ""
    npm install
    Write-Host ""
}

# Verificar si vendor existe
if (-not (Test-Path "vendor")) {
    Write-Host "⚠️  vendor no encontrado. Instalando dependencias PHP..." -ForegroundColor Yellow
    Write-Host ""
    composer install
    Write-Host ""
}

Write-Host "✓ Iniciando servidores..." -ForegroundColor Green
Write-Host ""

Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║ TERMINAL 1: Vite (Frontend)                                    ║" -ForegroundColor Green
Write-Host "║ ──────────────────────────────────────────────────────────────║" -ForegroundColor Green
Write-Host "║ npm run dev                                                    ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""

Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║ TERMINAL 2: Laravel (Backend)                                  ║" -ForegroundColor Cyan
Write-Host "║ ──────────────────────────────────────────────────────────────║" -ForegroundColor Cyan
Write-Host "║ php artisan serve                                              ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

Write-Host "🌐 URL: " -ForegroundColor Yellow -NoNewline
Write-Host "http://localhost:8000" -ForegroundColor Green
Write-Host ""

# Iniciar Vite
Write-Host "Iniciando Vite en puerto 5173..." -ForegroundColor Yellow
Start-Process -FilePath "cmd.exe" -ArgumentList "/k npm run dev" -WindowStyle Normal

Start-Sleep -Seconds 3

# Iniciar Laravel
Write-Host "Iniciando Laravel en puerto 8000..." -ForegroundColor Yellow
Start-Process -FilePath "cmd.exe" -ArgumentList "/k php artisan serve" -WindowStyle Normal

Write-Host "`n✓ Servidores iniciados en nuevas ventanas." -ForegroundColor Green
Write-Host "`nAbre en tu navegador: " -ForegroundColor Yellow -NoNewline
Write-Host "http://localhost:8000" -ForegroundColor Green
Write-Host ""
