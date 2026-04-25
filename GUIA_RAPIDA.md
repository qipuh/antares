# ANTARES RESOURCES - Guía Rápida de Inicio

## ⚡ Inicio Rápido (5 minutos)

### Paso 1: Instalar Dependencias

```bash
# En la carpeta del proyecto
composer install
npm install
```

### Paso 2: Configurar Entorno

```bash
# Copiar y configurar
cp .env.example .env

# Generar clave de aplicación
php artisan key:generate
```

### Paso 3: Ejecutar en Desarrollo

**Terminal 1 - Compilador Vite (comienza primero):**
```bash
npm run dev
```
El servidor estará en: **http://localhost:5173**

**Terminal 2 - Servidor PHP (en otra terminal):**
```bash
php artisan serve
```
El servidor estará en: **http://localhost:8000**

Abre tu navegador en: **http://localhost:8000**

(Vite compilará automáticamente los cambios)

---

## 📁 Estructura Rápida

```
antares/
├── resources/js/pages/        ← Páginas (Home, Services, About, Contact)
├── resources/js/components/   ← Componentes compartidos (Nav, Footer)
├── resources/views/           ← Vistas Laravel (Blade)
├── public/                    ← Archivos públicos
├── routes/web.php             ← Rutas
└── vite.config.js             ← Configuración Vite
```

---

## 🎨 Personalización Básica

### Cambiar Colores

Archivo: `resources/css/global.css`

```css
--primary-color: #1a5f8f;      /* Azul principal */
--secondary-color: #0fbac3;    /* Turquesa */
```

### Cambiar Información de Contacto

Archivo: `resources/js/components/FooterComponent.vue`

```vue
<p>📧 info@antaresresources.com</p>
<p>📞 +51 (1) XXXX-XXXX</p>
```

### Agregar Nuevo Servicio

Archivo: `resources/js/pages/Services.vue`

```javascript
{
  id: 'nuevo',
  number: '07',
  title: 'Mi Nuevo Servicio',
  description: 'Descripción...',
  items: ['Item 1', 'Item 2']
}
```

---

## 🚀 Compilar para Producción

```bash
npm run build
```

Los archivos compilados estarán en `public/build/`

---

## 📱 Páginas Disponibles

| URL | Descripción |
|-----|------------|
| `/` | Página principal |
| `/servicios` | Lista de servicios |
| `/nosotros` | Información de la empresa |
| `/contacto` | Formulario de contacto |

---

## 💾 Bases de Datos (Opcional)

Si necesitas base de datos en el futuro:

```bash
# Crear base de datos MySQL
# Nombre: antares_resources

# Ejecutar migraciones
php artisan migrate
```

---

## 🐛 Solucionar Problemas

### Error: "npm: command not found"
→ Instala Node.js desde nodejs.org

### Error: "composer: command not found"
→ Instala Composer desde getcomposer.org

### Puerto 8000 en uso
```bash
php artisan serve --port=8001
```

### Limpiar caché
```bash
php artisan cache:clear
php artisan view:clear
php artisan config:clear
```

---

## 📚 Recursos Útiles

- [Laravel Docs](https://laravel.com/docs)
- [Vue.js Docs](https://vuejs.org)
- [Vite Docs](https://vitejs.dev)

---

## 🎯 Próximos Pasos

1. ✅ Cambiar colores según identidad
2. ✅ Actualizar información de contacto
3. ✅ Agregar logo personalizado en `/public`
4. ✅ Conectar base de datos si es necesario
5. ✅ Desplegar en servidor

---

## 📞 Soporte

Para ayuda adicional, consulta `INSTRUCCIONES.md` o `README.md`

**¡Listo para comenzar! 🚀**
