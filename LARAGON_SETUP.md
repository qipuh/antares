# 🚀 Configuración para Laragon

## El Problema

Si ejecutaste `start-dev.bat` y **"sigue sin levantar"**, probablemente es porque:

1. **Falta instalar dependencias** (node_modules o vendor)
2. **PHP no está en el PATH** (Laragon usa PHP local)
3. **Puerto ocupado** (5173 o 8000)

## ✅ Solución Paso a Paso

### Paso 0: Verifica tu instalación

Haz doble clic en:
```
diagnostico.bat
```

Este script verifica:
- ✓ Si npm está instalado
- ✓ Si PHP está en Laragon
- ✓ Si node_modules existe
- ✓ Si vendor existe

### Paso 1: Instala Dependencias

Si falta `node_modules` o `vendor`, haz doble clic en:
```
instalar.bat
```

Este script automáticamente:
- ✓ Instala node_modules (npm install)
- ✓ Encuentra PHP en Laragon
- ✓ Instala vendor (composer install)
- ✓ Te dice cuándo termina

**Espera a que termine (puede tomar 2-5 minutos)**

### Paso 2: Inicia los Servidores

Una vez instaladas las dependencias, haz doble clic en:
```
start-dev.bat
```

Deberías ver:
- Terminal 1: "VITE v5.4.21 ready in XXX ms"
- Terminal 2: "Server running on http://localhost:8000"

### Paso 3: Abre en Navegador

```
http://localhost:8000
```

## 🐛 Si aún no funciona

### ❌ "npm: command not found"

**Problema:** Node.js no está instalado

**Solución:**
1. Descarga: https://nodejs.org (versión LTS)
2. Instala con valores por defecto
3. Cierra y abre terminal nuevamente
4. Intenta de nuevo

### ❌ "PHP no encontrado en Laragon"

**Problema:** Laragon no está en C:\laragon o versión diferente

**Solución:**
1. Verifica dónde está Laragon instalado
2. Ve a: `C:\laragon\bin\php\`
3. Copia la ruta exacta de la carpeta PHP (ej: php-8.2.0-Win32-vs16-x64)
4. Edita `start-dev.bat` línea 8 y actualiza la ruta
5. Guarda y vuelve a intentar

### ❌ "Puerto 5173 ya está en uso"

**Problema:** Otro proceso usa el puerto

**Solución:**
1. Abre `start-dev.bat` con un editor
2. Busca: `npm run dev`
3. Reemplaza con: `npm run dev -- --port 5174`
4. Guarda y ejecuta nuevamente

### ❌ "Puerto 8000 ya está en uso"

**Problema:** Otro servidor usa el puerto

**Solución:**
1. Abre `start-dev.bat` con un editor
2. Busca: `artisan serve`
3. Reemplaza con: `artisan serve --port 8001`
4. Abre: `http://localhost:8001`

### ❌ "Página en blanco / 404"

**Problema:** Laravel no se sirve correctamente

**Solución:**
1. Verifica que ambas terminales están abiertas
2. Abre F12 (DevTools) > Console
3. Busca errores rojos
4. Haz Ctrl+R (refresh)
5. Si persiste, cierra todo y reinicia

### ❌ "Los cambios no se actualizan"

**Problema:** Hot reload no funciona

**Solución:**
1. Verifica que `npm run dev` esté corriendo
2. Haz F5 (refresh)
3. Cierra DevTools y vuelve a abrir
4. Si aún no funciona, reinicia todo

## 📊 Estructura de Laragon

```
C:\laragon\
├── bin\
│   ├── php\
│   │   ├── php-8.2.0-Win32-vs16-x64\  ← PHP aquí
│   │   └── php.exe (symlink)
│   ├── composer.phar                   ← Composer aquí
│   └── ...
├── www\
│   └── antares\                        ← TÚ ESTÁS AQUÍ
├── laragon.exe
└── ...
```

## ✅ Checklist Final

Antes de iniciar, verifica que tienes:

- [ ] Node.js instalado (`npm -v`)
- [ ] Laragon instalado en C:\laragon
- [ ] node_modules existe (o ejecutaste instalar.bat)
- [ ] vendor existe (o ejecutaste instalar.bat)
- [ ] start-dev.bat es ejecutable

## 🎯 Orden Correcto

1. **diagnostico.bat** - Verifica todo
2. **instalar.bat** - Instala dependencias (si falta)
3. **start-dev.bat** - Inicia los servidores
4. Abre http://localhost:8000

## 💡 Tips

- Mantén ambas terminales abiertas
- No edites `start-dev.bat` a menos que sea necesario
- Los cambios en .vue se actualizan automáticamente
- Abre F12 si tienes problemas
- Lee la consola de la terminal para errores

## 🆘 Si nada funciona

1. Abre `diagnostico.bat` y toma una captura
2. Verifica la carpeta: `C:\laragon\bin\php\`
3. Usa la ruta exacta en `start-dev.bat`
4. Intenta instalar nuevamente con `instalar.bat`

## 📞 Archivos de Ayuda

- **INICIO.txt** - Guía visual rápida
- **EJECUTAR.md** - Guía de ejecución
- **DEV_SETUP.md** - Desarrollo avanzado
- **diagnostico.bat** - Verifica tu instalación ← COMIENZA AQUÍ
- **instalar.bat** - Instala dependencias
- **start-dev.bat** - Inicia servidores

---

**¡Sigue estos pasos en orden y funcionará! 🚀**
