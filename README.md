# ANTARES RESOURCES - Sitio Web Corporativo

## 🏢 Descripción

Sitio web corporativo profesional para **Antares Resources SAC**, empresa consultora especializada en servicios de ingeniería, HSE (Seguridad, Salud Ocupacional y Medio Ambiente) y gestión social para proyectos mineros, energéticos e industriales.

## 🎨 Diseño y Branding

### Logo Corporativo

El logo de ANTARES ha sido diseñado de manera **sobria y corporativa**, reflejando:

- **Forma:** Cuadrado redondeado con inicial "A"
- **Colores:**
  - Gradiente azul oscuro `#1a5f8f` a turquesa `#0fbac3`
  - Representa profesionalismo, confianza y tecnología
- **Tamaño:** 40x40px en navegación, escalable para otros usos

### Paleta de Colores

```css
Primario: #1a5f8f (Azul Corporativo)
Secundario: #0fbac3 (Turquesa Moderno)
Neutro: #333333 (Texto)
Footer: #1a1a1a (Gris Oscuro)
Fondo: #f9f9f9 (Blanco Roto)
```

### Tipografía

- **Fuente Principal:** Segoe UI, Tahoma, Geneva, sans-serif
- **Pesos:** 400 (Regular), 500 (Medium), 600 (Semibold), 700 (Bold)

## 🛠️ Stack Tecnológico

- **Backend:** Laravel 11
- **Frontend:** Vue.js 3
- **Build Tool:** Vite
- **Styling:** CSS3 (Sin framework, custom puro)
- **Routing:** Vue Router
- **HTTP Client:** Axios

## 📱 Características

### Secciones Principales

1. **Inicio**
   - Hero section impactante
   - Servicios principales en tarjetas
   - Razones para elegirnos
   - Call-to-action destacado

2. **Servicios** (6 servicios principales)
   - Ingeniería y Consultoría Técnica
   - Seguridad, Salud Ocupacional y HSE
   - Gestión de Riesgos y Cumplimiento Normativo
   - Capacitación y Entrenamiento
   - Gestión Social y Sostenibilidad
   - Operaciones Especiales y Soporte Técnico

3. **Nosotros**
   - Historia y descripción
   - Misión y Visión
   - Valores corporativos (6 valores)
   - Equipo y especialidades
   - Experiencia y trayectoria
   - Alianzas estratégicas

4. **Contacto**
   - Información de contacto
   - Formulario de contacto funcional
   - Integración de redes sociales
   - Horarios de atención

## 📊 Responsive Design

✅ **Mobile:** 320px - 767px
✅ **Tablet:** 768px - 1024px
✅ **Desktop:** 1025px+

Totalmente optimizado para dispositivos móviles con navegación adaptativa.

## 🚀 Rendimiento

- Carga rápida con Vite
- Imágenes optimizadas
- CSS criticales incrustados
- Rutas precargadas
- Lazy loading donde aplica

## 🔐 Seguridad

- CSRF Protection (Laravel)
- XSS Prevention
- SQL Injection Prevention (ORM Eloquent)
- Validación de formularios cliente y servidor

## ♿ Accesibilidad

- Semántica HTML5 correcta
- Contraste de colores adecuado
- Etiquetas ARIA donde es necesario
- Navegación por teclado soportada
- Alt text en imágenes

## 📈 SEO Optimizado

- Meta tags descriptivos
- Estructura HTML semántica
- Sitemap compatible
- URLs amigables con Vue Router
- Schema markup potencial

## 💾 Estructura de Archivos Clave

```
resources/js/
├── App.vue                 # Componente raíz
├── app.js                  # Entrada principal
├── bootstrap.js            # Axios config
├── router/
│   └── index.js           # Vue Router setup
├── components/
│   ├── NavigationBar.vue   # Header
│   └── FooterComponent.vue # Footer
└── pages/
    ├── Home.vue            # Página principal
    ├── Services.vue        # Servicios
    ├── About.vue          # Nosotros
    └── Contact.vue        # Contacto
```

## 🎯 Funcionalidades Implementadas

✅ SPA (Single Page Application) con Vue.js
✅ Navegación sin recarga de página
✅ Formulario de contacto con validación
✅ Componentes reutilizables
✅ Estilos CSS modularizados
✅ Animaciones y transiciones suaves
✅ Gradientes corporativos
✅ Cards con hover effects
✅ Formulario con estados de envío
✅ Menú mobile responsivo

## 📧 Formulario de Contacto

El formulario incluye:
- Campos: Nombre, Email, Teléfono, Empresa, Asunto, Servicio, Mensaje
- Validación en tiempo real
- Mensajes de éxito/error
- Checkbox de términos y condiciones
- Reseteo automático después de envío

## 🔗 Rutas API (Preparadas para backend)

```
POST /api/contact           # Enviar formulario de contacto
GET  /api/services          # Obtener servicios
GET  /api/company           # Info de la empresa
```

## 🎓 Instrucciones Detalladas

Ver `INSTRUCCIONES.md` para:
- Instalación completa
- Configuración inicial
- Cómo ejecutar en desarrollo
- Estructura del proyecto
- Personalización

## 📞 Información de Contacto

**ANTARES RESOURCES SAC**
- Email: info@antaresresources.com
- Ubicación: Lima, Perú
- Horario: Lunes a Viernes 9:00 AM - 6:00 PM

## © Derechos de Autor

© 2024 Antares Resources SAC. Todos los derechos reservados.

---

Desarrollado con ❤️ usando Laravel y Vue.js
