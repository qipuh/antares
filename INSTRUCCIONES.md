# Antares Resources - Guía de Instalación y Ejecución

## 📋 Requisitos Previos

- PHP 8.1 o superior
- Composer
- Node.js 18+ y npm
- Laravel 11.x
- Vue.js 3.x

## 🚀 Instalación

### 1. Instalar Dependencias PHP

```bash
composer install
```

### 2. Configurar Variables de Entorno

```bash
# Copiar archivo de ejemplo
cp .env.example .env

# Generar clave de aplicación
php artisan key:generate
```

### 3. Instalar Dependencias JavaScript

```bash
npm install
```

### 4. Compilar Assets (Vue.js + Tailwind)

**Modo Desarrollo:**
```bash
npm run dev
```

**Modo Producción:**
```bash
npm run build
```

## 🎯 Ejecutar la Aplicación

**Paso 1 - Compilador Vite (primero):**
```bash
npm run dev
```
Estará disponible en: `http://localhost:5173`

**Paso 2 - Servidor Laravel (en otra terminal):**
```bash
php artisan serve
```
Estará disponible en: `http://localhost:8000`

**Abre en el navegador:**
```
http://localhost:8000
```

Vite compilará automáticamente los cambios en tiempo real.

## 📁 Estructura del Proyecto

```
antares/
├── app/                          # Aplicación Laravel
├── bootstrap/                    # Bootstrap de Laravel
├── config/                       # Configuración
├── public/                       # Archivos públicos
├── resources/
│   ├── js/
│   │   ├── app.js              # Entrada principal
│   │   ├── App.vue             # Componente raíz
│   │   ├── bootstrap.js        # Bootstrap
│   │   ├── router/
│   │   │   └── index.js        # Configuración de rutas
│   │   ├── components/         # Componentes compartidos
│   │   │   ├── NavigationBar.vue
│   │   │   └── FooterComponent.vue
│   │   └── pages/              # Páginas principales
│   │       ├── Home.vue
│   │       ├── Services.vue
│   │       ├── About.vue
│   │       └── Contact.vue
│   └── views/
│       └── app.blade.php       # Vista principal
├── routes/
│   └── web.php                 # Rutas web
├── vite.config.js              # Configuración Vite
├── package.json                # Dependencias NPM
├── composer.json               # Dependencias Composer
└── .env.example                # Variables de entorno
```

## 📄 Rutas Disponibles

- `/` - Página de inicio
- `/servicios` - Servicios principales
- `/nosotros` - Información sobre la empresa
- `/contacto` - Formulario de contacto

## 🎨 Colores Corporativos

- **Azul Oscuro:** `#1a5f8f` (Primario)
- **Turquesa:** `#0fbac3` (Secundario)
- **Gris Oscuro:** `#1a1a1a` (Footer)
- **Blanco:** `#ffffff` (Fondo)

## 💻 Funcionalidades

✅ Diseño responsivo (Mobile, Tablet, Desktop)
✅ Navegación fluida con Vue Router
✅ Formulario de contacto funcional
✅ Componentes reutilizables
✅ Estilos corporativos consistentes
✅ SEO friendly
✅ Performance optimizado

## 🔧 Personalización

### Cambiar Información de Contacto

Editar archivo: `resources/js/components/FooterComponent.vue`

```vue
<p>📧 info@antaresresources.com</p>
<p>📞 +51 (1) XXXX-XXXX</p>
```

### Agregar Nuevas Páginas

1. Crear archivo en `resources/js/pages/NuevaPagina.vue`
2. Agregar ruta en `resources/js/router/index.js`
3. Agregar enlace en `NavigationBar.vue`

### Modificar Servicios

Editar el array `services` en `resources/js/pages/Services.vue`

## 📞 Soporte

Para soporte técnico, contacta con el equipo de desarrollo.

## 📝 Licencia

Todos los derechos reservados © 2024 Antares Resources SAC
