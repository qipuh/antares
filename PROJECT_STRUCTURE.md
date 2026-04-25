# Estructura del Proyecto Antares Resources

## 📂 Árbol de Directorios Completo

```
antares/
│
├── 📁 bootstrap/
│   └── app.php                 # Bootstrap de la aplicación Laravel
│
├── 📁 config/
│   └── app.php                 # Configuración general de la app
│
├── 📁 public/
│   └── index.php               # Punto de entrada de la aplicación
│
├── 📁 resources/
│   │
│   ├── 📁 css/
│   │   └── global.css          # Estilos globales (variables CSS, animaciones)
│   │
│   ├── 📁 js/
│   │   ├── app.js              # Punto de entrada de Vue.js
│   │   ├── bootstrap.js        # Configuración de Axios
│   │   ├── App.vue             # Componente raíz (layout)
│   │   │
│   │   ├── 📁 router/
│   │   │   └── index.js        # Configuración de rutas (Vue Router)
│   │   │
│   │   ├── 📁 components/
│   │   │   ├── NavigationBar.vue    # Barra de navegación responsiva
│   │   │   └── FooterComponent.vue  # Pie de página
│   │   │
│   │   └── 📁 pages/
│   │       ├── Home.vue        # Página de inicio
│   │       ├── Services.vue    # Listado de servicios
│   │       ├── About.vue       # Página "Nosotros"
│   │       └── Contact.vue     # Formulario de contacto
│   │
│   └── 📁 views/
│       └── app.blade.php       # Vista principal Blade (contiene <div id="app">)
│
├── 📁 routes/
│   ├── web.php                 # Rutas web (renderiza app.blade.php)
│   ├── api.php                 # Rutas API (para backend futuro)
│   └── console.php             # Comandos artisan
│
├── 📄 composer.json            # Dependencias PHP/Laravel
├── 📄 package.json             # Dependencias Node.js/npm
├── 📄 vite.config.js           # Configuración de Vite
│
├── 📄 .env.example             # Variables de entorno (ejemplo)
├── 📄 .gitignore               # Archivos ignorados por git
│
├── 📄 README.md                # Documentación completa
├── 📄 INSTRUCCIONES.md         # Guía de instalación detallada
├── 📄 GUIA_RAPIDA.md           # Inicio rápido en 5 minutos
└── 📄 PROJECT_STRUCTURE.md     # Este archivo
```

## 🎯 Componentes Clave

### 1. **App.vue** (Componente Raíz)
```
Estructura:
├── NavigationBar (encabezado)
├── RouterView (contenido dinámico)
└── FooterComponent (pie de página)
```

### 2. **NavigationBar.vue**
- Logo corporativo (A con gradiente)
- Menú de navegación (4 opciones)
- Menú mobile responsivo
- Botón "Contacto" destacado

### 3. **FooterComponent.vue**
- Información de la empresa
- Enlaces rápidos
- Información de contacto
- Enlaces a redes sociales

### 4. **Páginas (pages/)**

#### Home.vue
```
Secciones:
1. Hero Section
   - Título y descripción
   - Botones CTA
   - Logo visual

2. Servicios Preview
   - 4 servicios destacados
   - Tarjetas con iconos

3. Por Qué Elegirnos
   - 4 características (números + descripción)

4. Call-to-Action
   - Invitación a contactar
```

#### Services.vue
```
Secciones:
1. Hero con título
2. Detalle de 6 servicios
   - Número + Título
   - Descripción completa
   - Lista de incluye
3. Experiencia por sector
   - Grid de tarjetas
```

#### About.vue
```
Secciones:
1. Información general
2. Misión y Visión
3. Valores corporativos (6)
4. Equipo y especialidades
5. Experiencia y trayectoria
6. Alianzas estratégicas
```

#### Contact.vue
```
Secciones:
1. Información de contacto
   - Email
   - Teléfono
   - Ubicación
   - Horarios
   - Redes sociales

2. Formulario de contacto
   - 7 campos
   - Validación
   - Mensaje de envío
```

## 🔧 Flujo de Funcionamiento

```
1. Usuario abre http://localhost:8000
   ↓
2. Laravel renderiza resources/views/app.blade.php
   ↓
3. Vue.js monta en <div id="app">
   ↓
4. App.vue carga (contiene estructura base)
   ↓
5. Vue Router determina la página según URL
   ↓
6. Página correspondiente se renderiza dentro de <RouterView>
   ↓
7. NavigationBar y FooterComponent siempre visibles
```

## 📋 Datos y Variables

### Colores Corporativos
```javascript
PRIMARY: #1a5f8f (Azul corporativo)
SECONDARY: #0fbac3 (Turquesa)
DARK: #1a1a1a (Footer)
LIGHT: #f9f9f9 (Fondo)
```

### Servicios Principales (6)
1. Ingeniería y Consultoría Técnica
2. Seguridad, Salud y Ambiente
3. Gestión de Riesgos
4. Capacitación y Entrenamiento
5. Gestión Social
6. Operaciones Especiales

### Valores de la Empresa (6)
1. Excelencia
2. Integridad
3. Seguridad
4. Sostenibilidad
5. Innovación
6. Colaboración

## 🛠️ Tecnologías Utilizadas

```
Frontend:
├── Vue.js 3.3.0
├── Vue Router 4.x
├── Axios 1.6.0
└── Vite 5.0.0

Backend:
├── Laravel 11.x
├── PHP 8.1+
└── Composer

Build & Package Management:
├── npm (Node Package Manager)
├── Vite (Build tool)
└── Composer (PHP dependency manager)
```

## 📱 Breakpoints Responsivos

```css
Mobile: 320px - 767px
Tablet: 768px - 1024px
Desktop: 1025px+
```

## 🔄 Rutas Disponibles

| Ruta | Archivo | Descripción |
|------|---------|------------|
| `/` | pages/Home.vue | Página principal |
| `/servicios` | pages/Services.vue | Servicios |
| `/nosotros` | pages/About.vue | Sobre nosotros |
| `/contacto` | pages/Contact.vue | Contacto |

## 📦 Scripts NPM Disponibles

```bash
npm run dev      # Inicia Vite en modo desarrollo
npm run build    # Compila para producción
npm run preview  # Preview de build
```

## 🗂️ Datos de Ejemplo

Los datos están embebidos en cada componente como `data()`:

- **Home.vue**: 4 servicios + 4 características
- **Services.vue**: 6 servicios detallados + 4 sectores
- **About.vue**: 6 valores + 8 especialidades + 4 experiencias + 4 alianzas
- **Contact.vue**: Formulario con 7 campos

## 🚀 Pasos para Ejecutar

1. **Instalar dependencias**
   ```bash
   composer install
   npm install
   ```

2. **Configurar entorno**
   ```bash
   cp .env.example .env
   php artisan key:generate
   ```

3. **Compilar assets**
   ```bash
   npm run build
   ```

4. **Ejecutar servidor**
   ```bash
   php artisan serve
   ```

5. **Abrir navegador**
   ```
   http://localhost:8000
   ```

## 🎨 Personalización

### Cambiar Logo
1. Editar `NavigationBar.vue` componente `.logo-icon`
2. Reemplazar texto "A" con imagen/SVG

### Cambiar Colores
1. Editar `resources/css/global.css` variables CSS
2. O editar inline en cada componente

### Agregar Nueva Página
1. Crear `pages/NuevaPagina.vue`
2. Agregar ruta en `router/index.js`
3. Agregar enlace en `NavigationBar.vue`

## 📊 Estadísticas del Proyecto

- **Archivos Vue**: 8 (1 layout + 2 componentes + 4 páginas + 1 raíz)
- **Líneas de código**: ~3,000+
- **Componentes**: 6
- **Páginas**: 4
- **Rutas**: 4
- **Colores**: 4 principales + variaciones

---

## 📝 Notas Finales

- El proyecto usa **SPA (Single Page Application)** con Vue Router
- No hay recarga de página en navegación
- Los estilos son **CSS puro** sin frameworks
- La estructura es **modular y escalable**
- Listo para agregar **backend con Laravel**

¡El proyecto está completamente funcional y listo para personalizar! 🚀
