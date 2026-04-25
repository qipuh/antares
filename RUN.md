# 🚀 CÓMO EJECUTAR - VERSIÓN SIMPLE

## Opción 1: PowerShell (Más Fácil) ⭐

Haz clic derecho en la carpeta `C:\laragon\www\antares` y selecciona:
```
"Abrir PowerShell aquí"
```

Luego copia y pega:
```powershell
.\run.ps1
```

**¡Eso es todo!** Se abrirán automáticamente:
- Terminal 1: Vite (5173)
- Terminal 2: Laravel (8000)

Abre: `http://localhost:8000`

---

## Opción 2: CMD/Terminal Manual

Abre una terminal en `C:\laragon\www\antares` y ejecuta:

**Terminal 1:**
```bash
npm run dev
```

Espera a ver: `VITE v5.4.21 ready in XXX ms`

**Terminal 2 (abre otra):**
```bash
php artisan serve
```

Espera a ver: `Server running on http://localhost:8000`

Abre: `http://localhost:8000`

---

## Opción 3: Scripts Batch (Windows)

Haz doble clic en:
- `start-dev.bat` (inicia todo)
- `stop-dev.bat` (detiene todo)

---

## ✅ Verificar que funciona

Cuando todo esté corriendo deberías ver:

**Terminal 1 (Vite):**
```
✓ VITE v5.4.21  ready in 1234 ms

  ➜  Local:   http://localhost:5173/
```

**Terminal 2 (Laravel):**
```
INFO  Server running on http://localhost:8000
```

**Navegador:**
```
http://localhost:8000
✓ Logo "A" visible
✓ Navegación funcionando
✓ Contenido cargado
```

---

## 🛑 Para detener

Presiona `Ctrl+C` en cada terminal

---

## 🐛 Si no funciona

**Puerto ocupado:**
```
npm run dev -- --port 5174
php artisan serve --port 8001
```

**Dependencias faltando:**
```
npm install
composer install
```

**Todo roto:**
```
npm cache clean --force
rm -r node_modules
npm install
```

---

## 📞 Archivos de ayuda

- `COMANDOS.txt` - Comandos exactos
- `LARAGON_SETUP.md` - Troubleshooting completo
- `DEV_SETUP.md` - Desarrollo avanzado

---

**¡Listo! 🎉**

Usa la **Opción 1 (PowerShell)** si quieres lo más fácil.
