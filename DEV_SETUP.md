# Configuración de Desarrollo - Antares Resources

## 🚀 Setup Rápido (Windows)

### Opción 1: Usar Batch Scripts (Recomendado)

Crea estos archivos en la raíz del proyecto:

#### `dev-start.bat`
```batch
@echo off
echo Iniciando Antares Resources en modo desarrollo...
echo.
echo Terminal 1 - Compilador Vite...
start cmd /k npm run dev
timeout /t 3
echo.
echo Terminal 2 - Servidor Laravel...
start cmd /k php artisan serve
echo.
echo Abre en tu navegador: http://localhost:8000
```

#### `dev-stop.bat`
```batch
@echo off
echo Deteniendo servidores...
taskkill /IM cmd.exe /F
echo Hecho!
```

**Uso:**
```bash
# Para iniciar
dev-start.bat

# Para detener
dev-stop.bat
```

---

### Opción 2: Iniciar Manualmente

**Terminal 1:**
```bash
npm run dev
# Verás: VITE v5.4.21  ready in XXX ms
#        ➜  Local:   http://localhost:5173/
```

**Terminal 2:**
```bash
php artisan serve
# Verás: INFO  Server running on http://localhost:8000
```

---

## ✅ Verificar que Todo Funciona

1. Abre: http://localhost:8000
2. Deberías ver:
   - Logo "A" con gradiente en el header
   - Navegación: Inicio, Servicios, Nosotros, Contacto
   - Contenido principal
   - Footer con información

3. Prueba los enlaces de navegación (no debe recargar la página)

---

## 🔧 Troubleshooting

### Puerto 5173 en uso
```bash
npm run dev -- --port 5174
```

### Puerto 8000 en uso
```bash
php artisan serve --port 8001
```

### Actualizar vista en desarrollo
Los cambios en `.vue` se actualizan automáticamente. Si no funciona:

1. Revisa que `npm run dev` esté corriendo
2. Revisa la consola del navegador (F12)
3. Haz un refresh manual (Ctrl+R)

### CSS no se aplica
- Verifica que Vite está compilando (Terminal con npm run dev)
- Limpia el caché: Ctrl+Shift+Delete y refr esh

---

## 📁 Archivos Clave para Desarrollo

```
resources/js/
├── app.js                    ← Punto de entrada
├── App.vue                   ← Componente raíz (EDITAR AQUÍ)
├── components/               ← Componentes reutilizables
│   ├── NavigationBar.vue
│   └── FooterComponent.vue
├── pages/                    ← Páginas (EDITAR AQUÍ)
│   ├── Home.vue
│   ├── Services.vue
│   ├── About.vue
│   └── Contact.vue
└── router/index.js           ← Rutas (EDITAR AQUÍ)

resources/css/
└── global.css                ← Estilos globales (EDITAR AQUÍ)

resources/views/
└── app.blade.php             ← Vista principal (NO EDITAR)
```

---

## 🎨 Cómo Editar

### Cambiar Colores

**Archivo:** `resources/css/global.css`

```css
:root {
  --primary-color: #1a5f8f;      ← Edita aquí
  --secondary-color: #0fbac3;    ← Edita aquí
  --dark-color: #1a1a1a;
  --light-color: #f9f9f9;
}
```

### Agregar Nueva Página

1. Crear `resources/js/pages/Nueva.vue`
2. Editar `resources/js/router/index.js`:
```javascript
{
  path: '/nueva',
  name: 'nueva',
  component: Nueva
}
```
3. Editar `NavigationBar.vue` para agregar enlace

### Cambiar Logo

**Archivo:** `resources/js/components/NavigationBar.vue`

Busca:
```vue
<div class="logo-icon">A</div>
```

Reemplaza con tu logo o imagen.

---

## 🔍 Hot Module Replacement (HMR)

Vite actualiza automáticamente los cambios:

✅ Cambias un `.vue` → Se actualiza en el navegador
✅ Cambias CSS → Se actualiza sin recargar
✅ Cambias JavaScript → Se actualiza sin perder estado

**Si no funciona:**
1. Verifica conexión WebSocket (F12 > Network)
2. Revisa que `npm run dev` está corriendo
3. Prueba en incógnito/privado

---

## 📊 Estadísticas de Build

### Desarrollo
- **Tiempo de inicio:** ~1 segundo
- **Tamaño:** No compilado (archivos individuales)
- **Refresh:** Automático en cambios

### Producción (npm run build)
- **Tiempo:** ~3 segundos
- **Tamaño:** ~150KB (gzipped)
- **Output:** `public/build/`

---

## 🐛 Debugging

### Ver logs en consola
```javascript
// En cualquier .vue
console.log('Mi variable:', variable)
```

### Vue DevTools
Instala la extensión en Chrome/Firefox para inspeccionar componentes.

### Network Tab
- F12 > Network
- Verifica que los assets se cargan de `localhost:5173`

---

## 📱 Probar Responsiveness

### Chrome DevTools
- F12 > Ctrl+Shift+M
- Selecciona dispositivo

### Diferentes tamaños
- Mobile: 375px
- Tablet: 768px
- Desktop: 1920px

---

## 🚀 Compilar para Producción

```bash
npm run build
```

Genera:
- `/public/build/manifest.json`
- `/public/build/assets/` (CSS, JS compilados)
- Optimizado para producción

---

## 📞 Soporte Desarrollo

| Problema | Solución |
|----------|----------|
| Vite no inicia | `npm install` nuevamente |
| Cambios no aparecen | Refresh (Ctrl+R) + revisa console |
| Página en blanco | Verifica console (F12) por errores |
| Puerto en uso | Usa `--port` para especificar otro |
| Slow performance | Cierra tabs, limpia caché |

---

## ✨ Tips Pro

1. **Abre DevTools desde el inicio:** F12
2. **Usa Vue DevTools para debugging** de componentes
3. **Valida HTML periódicamente:** F12 > Elements
4. **Monitorea Network:** F12 > Network (evita cargas innecesarias)
5. **Usa terminal separadas:** Facilita ver logs

---

**¡Listo para desarrollar! 🚀**
