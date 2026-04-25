# 🚀 CÓMO EJECUTAR ANTARES RESOURCES

## Opción 1: Inicio Automático (Recomendado) ⭐

### En Windows (Batch)

**Haz doble clic en:**
```
start-dev.bat
```

O desde PowerShell:
```powershell
.\start-dev.bat
```

Esto automáticamente:
- ✅ Verifica dependencias
- ✅ Instala si falta node_modules o vendor
- ✅ Abre Terminal 1 con Vite (puerto 5173)
- ✅ Abre Terminal 2 con Laravel (puerto 8000)

Luego abre: **http://localhost:8000**

---

## Opción 2: Inicio Manual

### Paso 1: Terminal 1 (Compilador Frontend)

Abre una terminal en la carpeta del proyecto y ejecuta:

```bash
npm run dev
```

Deberías ver:
```
✓ VITE v5.4.21  ready in 1234 ms
  ➜  Local:   http://localhost:5173/
```

### Paso 2: Terminal 2 (Servidor Backend)

Abre OTRA terminal en la carpeta del proyecto y ejecuta:

```bash
php artisan serve
```

Deberías ver:
```
INFO  Server running on http://localhost:8000
```

### Paso 3: Abrir en Navegador

Abre tu navegador y ve a:
```
http://localhost:8000
```

---

## ✅ Verificación

Cuando todo esté funcionando, deberías ver:

1. **En terminal Vite:**
   ```
   VITE ready in XXX ms
   Local: http://localhost:5173/
   ```

2. **En terminal Laravel:**
   ```
   Server running on http://localhost:8000
   ```

3. **En navegador (http://localhost:8000):**
   - Logo "A" en el header
   - Navegación: Inicio, Servicios, Nosotros, Contacto
   - Contenido del home page

---

## 🛑 Detener los Servidores

### Opción 1: Click en stop-dev.bat
```
stop-dev.bat
```

### Opción 2: Manual
- **Terminal 1 (Vite):** Presiona `Ctrl+C`
- **Terminal 2 (Laravel):** Presiona `Ctrl+C`

---

## 🐛 Troubleshooting

### ❌ "npm: command not found"
**Solución:** Instala Node.js desde https://nodejs.org

### ❌ "composer: command not found"
**Solución:** Instala Composer desde https://getcomposer.org

### ❌ Puerto 5173 ocupado
**Solución:** 
```bash
npm run dev -- --port 5174
```

### ❌ Puerto 8000 ocupado
**Solución:**
```bash
php artisan serve --port 8001
```

### ❌ node_modules no se instaló
**Solución:**
```bash
npm install
```

### ❌ vendor no se instaló
**Solución:**
```bash
composer install
```

### ❌ Página en blanco en navegador
**Solución:**
1. Abre DevTools (F12)
2. Verifica la consola (Console tab)
3. Revisa que ambas terminales estén activas
4. Haz refresh (Ctrl+R)

### ❌ Cambios no se actualizan
**Solución:**
1. Verifica que `npm run dev` esté corriendo
2. Haz refresh en el navegador (Ctrl+R)
3. Si aún no funciona, detén y reinicia todo

---

## 📁 Archivos de Inicio

```
c:\laragon\www\antares\
├── start-dev.bat      ← Haz doble clic aquí (Windows)
├── stop-dev.bat       ← Para detener
├── start-dev.ps1      ← Versión PowerShell
└── EJECUTAR.md        ← Este archivo
```

---

## 💡 Tips

1. **Usa dos terminales siempre:** Una para Vite, otra para Laravel
2. **Deja los servidores corriendo:** No cierres las terminales
3. **Hot reload:** Los cambios en `.vue` se actualizan automáticamente
4. **DevTools:** Abre F12 para ver errores
5. **Git:** Haz commits regulares

---

## 🎯 URL Importantes

| Servicio | URL | Puerto |
|----------|-----|--------|
| Sitio Web | http://localhost:8000 | 8000 |
| Vite Dev | http://localhost:5173 | 5173 |
| API | http://localhost:8000/api | 8000 |

---

## 📞 Soporte

- Lee `INICIO.txt` para guía visual
- Lee `GUIA_RAPIDA.md` para inicio rápido
- Lee `DEV_SETUP.md` para desarrollo avanzado

---

**¡Listo para empezar! 🚀**

Haz doble clic en `start-dev.bat` y abre http://localhost:8000
