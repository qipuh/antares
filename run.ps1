#!/usr/bin/env pwsh
# Script para iniciar Antares Resources automáticamente

Write-Host "`n" -ForegroundColor Green
Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                                                                ║" -ForegroundColor Cyan
Write-Host "║         ANTARES RESOURCES - INICIO AUTOMÁTICO                  ║" -ForegroundColor Cyan
Write-Host "║                                                                ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host "`n"

# Obtener carpeta actual
$projectPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectPath

Write-Host "📁 Proyecto: $projectPath" -ForegroundColor Yellow
Write-Host ""

# Verificar node_modules
Write-Host "[1/4] Verificando dependencias NPM..." -ForegroundColor Cyan
if (-not (Test-Path "node_modules")) {
    Write-Host "  ⚠️  node_modules no encontrado. Instalando..." -ForegroundColor Yellow
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "  ❌ Error instalando dependencias NPM" -ForegroundColor Red
        exit 1
    }
    Write-Host "  ✓ Dependencias NPM instaladas" -ForegroundColor Green
} else {
    Write-Host "  ✓ node_modules encontrado" -ForegroundColor Green
}
Write-Host ""

# Verificar vendor
Write-Host "[2/4] Verificando dependencias PHP..." -ForegroundColor Cyan
if (-not (Test-Path "vendor")) {
    Write-Host "  ⚠️  vendor no encontrado. Instalando..." -ForegroundColor Yellow
    composer install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "  ❌ Error instalando dependencias PHP" -ForegroundColor Red
        Write-Host "  💡 Asegúrate que Composer está instalado" -ForegroundColor Yellow
        exit 1
    }
    Write-Host "  ✓ Dependencias PHP instaladas" -ForegroundColor Green
} else {
    Write-Host "  ✓ vendor encontrado" -ForegroundColor Green
}
Write-Host ""

# Iniciar Vite
Write-Host "[3/4] Iniciando Vite (Frontend)..." -ForegroundColor Cyan
Write-Host "  🚀 npm run dev en puerto 5173" -ForegroundColor Yellow
Write-Host ""

Start-Process pwsh -ArgumentList "-NoExit -Command `"cd '$projectPath'; npm run dev`"" -WindowStyle Normal

# Esperar a que Vite inicie
Start-Sleep -Seconds 4

# Iniciar Laravel
Write-Host "[4/4] Iniciando Laravel (Backend)..." -ForegroundColor Cyan
Write-Host "  🚀 php artisan serve en puerto 8000" -ForegroundColor Yellow
Write-Host ""

Start-Process pwsh -ArgumentList "-NoExit -Command `"cd '$projectPath'; php artisan serve`"" -WindowStyle Normal

Write-Host ""
Write-Host "════════════════════════════════════════════════════════════════" -ForegroundColor Green
Write-Host ""
Write-Host "✅ Servidores iniciados" -ForegroundColor Green
Write-Host ""
Write-Host "   Frontend (Vite): http://localhost:5173" -ForegroundColor Cyan
Write-Host "   Backend (Laravel): http://localhost:8000" -ForegroundColor Cyan
Write-Host ""
Write-Host "🌐 ABRE EN TU NAVEGADOR: http://localhost:8000" -ForegroundColor Yellow
Write-Host ""
Write-Host "⚠️  Mantén ambas terminales abiertas mientras trabajas" -ForegroundColor Yellow
Write-Host "   Presiona Ctrl+C para detener cualquier servidor" -ForegroundColor Yellow
Write-Host ""
Write-Host "════════════════════════════════════════════════════════════════" -ForegroundColor Green
