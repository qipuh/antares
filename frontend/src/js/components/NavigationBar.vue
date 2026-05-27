<template>
  <nav class="navbar" :class="{ scrolled: isScrolled }">
    <div class="container">
      <nav class="nav-container">
        <RouterLink to="/" class="logo">
          <img src="/img/logo3.png" alt="Antares Resources" class="logo-img" />
        </RouterLink>

        <button type="button" class="mobile-menu-btn" @click="toggleMenu" :class="{ active: isMenuOpen }" aria-label="Toggle menu">
          <span></span>
          <span></span>
          <span></span>
        </button>

        <div class="nav-links" :class="{ active: isMenuOpen }">
          <div class="menu-header">
            <img src="/img/logo2.png" alt="Antares Resources" class="menu-logo" />
            <button class="menu-close-btn" @click="closeMenu" aria-label="Close menu">
              ✕
            </button>
          </div>

          <div class="menu-content">
            <RouterLink to="/" @click="closeMenu" class="menu-item">Inicio</RouterLink>

            <div class="nav-item-dropdown" :class="{ open: openDropdown === 'services' }">
              <a href="#" class="menu-item dropdown-trigger" @click="toggleDropdown">
                Servicios
                <span class="dropdown-icon">▼</span>
              </a>
              <div class="dropdown-menu">
                <div class="dropdown-inner">
                  <RouterLink
                    v-for="service in services"
                    :key="service.id"
                    :to="`/servicios/${service.id}`"
                    class="dropdown-item"
                    @click="closeMenu"
                  >
                    <span class="item-icon">{{ service.icon }}</span>
                    <span>{{ service.title }}</span>
                  </RouterLink>
                </div>
              </div>
            </div>

            <RouterLink to="/nosotros" @click="closeMenu" class="menu-item">Nosotros</RouterLink>
            <RouterLink to="/proyectos" @click="closeMenu" class="menu-item">Proyectos</RouterLink>
            <RouterLink to="/contacto" @click="closeMenu" class="menu-item">Contacto</RouterLink>
          </div>
        </div>
      </nav>
    </div>
  </nav>
</template>

<script>
export default {
  name: 'NavigationBar',
  data() {
    return {
      isMenuOpen: false,
      isScrolled: false,
      openDropdown: null,
      services: [
        { id: 'ingenieria', title: 'Ingeniería y Consultoría Técnica', icon: '→' },
        { id: 'hse', title: 'Seguridad, Salud Ocupacional y Medio Ambiente', icon: '→' },
        { id: 'riesgos', title: 'Gestión de Riesgos y Cumplimiento Normativo', icon: '→' },
        { id: 'capacitacion', title: 'Capacitación y Entrenamiento', icon: '→' },
        { id: 'gestion-social', title: 'Gestión Social, Relacionamiento Comunitario y Sostenibilidad', icon: '→' },
        { id: 'operaciones', title: 'Operaciones Especiales y Soporte Técnico', icon: '→' },
        { id: 'comercializacion', title: 'Comercialización', icon: '→' },
        { id: 'comercializacion', title: 'Comercialización y Tecnología', icon: '→' },
        { id: 'alianzas', title: 'Alianzas y Contratación', icon: '→' }
      ]
    }
  },
  mounted() {
    window.addEventListener('scroll', this.handleScroll)
  },
  beforeUnmount() {
    window.removeEventListener('scroll', this.handleScroll)
  },
  methods: {
    toggleMenu() {
      console.log('Menu toggled. isMenuOpen:', !this.isMenuOpen)
      this.isMenuOpen = !this.isMenuOpen
    },
    closeMenu() {
      this.isMenuOpen = false
      this.openDropdown = null
    },
    toggleDropdown(e) {
      e.preventDefault()
      this.openDropdown = this.openDropdown === 'services' ? null : 'services'
    },
    handleScroll() {
      this.isScrolled = window.scrollY > 50
    }
  }
}
</script>

<style scoped>
.navbar {
  position: fixed;
  top: 0;
  z-index: 1000;
  width: 100vw;
  left: 0;
  right: 0;
  background: transparent;
  backdrop-filter: none;
  border-bottom: none;
  transition: all 0.4s ease;
}

.navbar.scrolled {
  background: #ffffff;
  backdrop-filter: none;
  box-shadow: 0 2px 20px rgba(0, 0, 0, 0.08);
  border-bottom: 1px solid #e8edf4;
}

.gradient-bg {
  background: linear-gradient(135deg, #00327a 0%, #12344d 100%);
}

.container {
  max-width: 1440px;
  margin: 0 auto;
  padding: 0 40px;
}

.nav-container {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 0;
  flex-wrap: wrap;
  background: transparent !important;
}

.logo {
  text-decoration: none;
  display: flex;
  align-items: center;
  transition: opacity 0.3s ease;
}

.logo:hover {
  opacity: 0.85;
}

.logo-img {
  height: 54px;
  width: auto;
  filter: brightness(0) invert(1);
  transition: filter 0.4s ease;
}

/* Scrolled: show real logo colors */
.navbar.scrolled .logo-img {
  filter: none;
}

.nav-links {
  display: none;
  gap: 2rem;
  align-items: center;
  margin: 0;
  list-style: none;
}

@media (min-width: 768px) {
  .nav-links {
    display: flex !important;
    position: static !important;
    visibility: visible !important;
    transform: none !important;
    width: auto !important;
    height: auto !important;
    background: transparent !important;
    z-index: auto !important;
  }

  .menu-header {
    display: none !important;
  }

  .menu-content {
    display: flex !important;
    flex-direction: row !important;
    padding: 0 !important;
    gap: 2rem !important;
  }

  .menu-item {
    padding: 0 !important;
    border-bottom: none !important;
    color: rgba(255, 255, 255, 0.95) !important;
    font-size: 1rem !important;
  }

  .dropdown-trigger {
    padding: 0 !important;
    border-bottom: none !important;
  }

  .dropdown-menu {
    position: absolute !important;
    top: 100% !important;
    left: 50% !important;
    transform: translateX(-50%) translateY(10px) !important;
    width: 280px !important;
    background: #ffffff !important;
    border-radius: 12px !important;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15) !important;
    opacity: 0 !important;
    visibility: hidden !important;
    transition: all 0.3s cubic-bezier(0.68, -0.55, 0.265, 1.55) !important;
    padding-top: 15px !important;
    display: block !important;
  }

  .nav-item-dropdown:hover .dropdown-menu {
    opacity: 1 !important;
    visibility: visible !important;
    transform: translateX(-50%) translateY(0) !important;
  }

  .dropdown-inner {
    background: #ffffff !important;
    border-radius: 12px !important;
    overflow: hidden !important;
    border: 1px solid #e8edf4 !important;
  }

  .dropdown-item {
    display: flex !important;
    align-items: center !important;
    gap: 12px !important;
    padding: 12px 20px !important;
    color: #1a2a3f !important;
    text-shadow: none !important;
    font-size: 0.9rem !important;
    text-align: left !important;
    transition: all 0.2s ease !important;
    border-bottom: none !important;
  }

  .dropdown-item:hover {
    background: #f8fafc !important;
    color: #1d4ed8 !important;
    padding-left: 25px !important;
  }

  .item-icon {
    font-size: 1.2rem !important;
    color: #1d4ed8 !important;
  }
}

.nav-links a {
  text-decoration: none;
  color: rgba(255, 255, 255, 0.95);
  font-weight: 500;
  transition: color 0.3s ease, text-shadow 0.3s ease;
  text-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
}

.navbar.scrolled .nav-links a,
.navbar.scrolled .menu-item,
.navbar.scrolled .dropdown-trigger {
  color: #083581 !important;
  text-shadow: none;
}

.nav-links a:hover {
  color: #e09d5e;
  text-shadow: 0 2px 6px rgba(0, 0, 0, 0.4);
}

/* Dropdown Styles */
.nav-item-dropdown {
  position: relative;
}

.dropdown-trigger {
  display: flex;
  align-items: center;
  gap: 4px;
}

.dropdown-icon {
  font-size: 0.9rem;
  transition: transform 0.3s ease;
}

.nav-item-dropdown:hover .dropdown-icon {
  transform: rotate(180deg);
}

.dropdown-menu {
  position: absolute;
  top: 100%;
  left: 50%;
  transform: translateX(-50%) translateY(10px);
  width: 280px;
  background: #ffffff;
  border-radius: 12px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
  opacity: 0;
  visibility: hidden;
  transition: all 0.3s cubic-bezier(0.68, -0.55, 0.265, 1.55);
  padding-top: 15px;
  z-index: 1001;
}

.nav-item-dropdown:hover .dropdown-menu {
  opacity: 1;
  visibility: visible;
  transform: translateX(-50%) translateY(0);
}

.dropdown-inner {
  background: #ffffff;
  border-radius: 12px;
  overflow: hidden;
  border: 1px solid #e8edf4;
}

.dropdown-item {
  display: flex !important;
  align-items: center !important;
  gap: 12px !important;
  padding: 12px 20px !important;
  color: #1a2a3f !important;
  text-shadow: none !important;
  font-size: 0.9rem !important;
  text-align: left !important;
  transition: all 0.2s ease !important;
}

.dropdown-item:hover {
  background: #f8fafc !important;
  color: #1d4ed8 !important;
  padding-left: 25px !important;
}

.item-icon {
  font-size: 1.2rem;
  color: #1d4ed8;
}

/* Contacto CTA button */
.nav-cta {
  background: rgba(255, 255, 255, 0.15) !important;
  border: 1px solid rgba(255, 255, 255, 0.5) !important;
  padding: 8px 20px !important;
  border-radius: 8px !important;
  color: #ffffff !important;
  font-weight: 600 !important;
  text-shadow: none !important;
  backdrop-filter: blur(4px);
  transition: background 0.3s ease, border-color 0.3s ease, color 0.3s ease !important;
}

.nav-cta:hover {
  background: rgba(255, 255, 255, 0.25) !important;
  border-color: rgba(255, 255, 255, 0.8) !important;
  color: #ffffff !important;
  text-shadow: none !important;
}

/* Scrolled state for CTA */
.navbar.scrolled .nav-cta {
  background: #1d4ed8 !important;
  border-color: #1d4ed8 !important;
  color: #ffffff !important;
}

.navbar.scrolled .nav-cta:hover {
  background: #1e3a8a !important;
  border-color: #1e3a8a !important;
}

.mobile-menu-btn {
  display: flex;
  flex-direction: column;
  gap: 6px;
  background: none;
  border: none;
  cursor: pointer;
  padding: 0;
  width: 30px;
  height: 30px;
  justify-content: center;
  transition: all 0.3s ease;
}

.mobile-menu-btn:hover {
  opacity: 0.7;
  transform: scale(1.1);
}

.mobile-menu-btn span {
  width: 24px;
  height: 2.5px;
  background-color: rgba(255, 255, 255, 0.95);
  border-radius: 1px;
  transition: all 0.3s ease;
}

.mobile-menu-btn.active span:nth-child(1) {
  transform: rotate(45deg) translate(8px, 8px);
}

.mobile-menu-btn.active span:nth-child(2) {
  opacity: 0;
}

.mobile-menu-btn.active span:nth-child(3) {
  transform: rotate(-45deg) translate(7px, -7px);
}

.navbar.scrolled .mobile-menu-btn span {
  background-color: rgba(26, 42, 63, 0.85);
}

.navbar.scrolled .mobile-menu-btn:hover {
  opacity: 0.7;
}

@media (min-width: 768px) {
  .mobile-menu-btn {
    display: none;
  }
}

@media (max-width: 767px) {
  .nav-links {
    display: flex !important;
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    width: 100vw !important;
    height: 100vh !important;
    background: #00327a !important;
    flex-direction: column;
    padding: 0 !important;
    margin: 0 !important;
    transform: translateX(100%);
    overflow-y: auto;
    transition: transform 0.5s cubic-bezier(0.68, -0.55, 0.265, 1.55);
    z-index: 998;
    gap: 0 !important;
    visibility: hidden;
  }

  .nav-links.active {
    transform: translateX(0);
    visibility: visible;
  }

  .menu-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px 25px;
    background: #001f4d;
    border-bottom: 1px solid rgba(255, 255, 255, 0.15);
  }

  .menu-logo {
    height: 40px;
    width: auto;
    filter: brightness(0) invert(1);
  }

  .menu-close-btn {
    background: none;
    border: none;
    color: #ffffff;
    font-size: 1.8rem;
    cursor: pointer;
    padding: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 40px;
    height: 40px;
  }

  .menu-content {
    display: flex;
    flex-direction: column;
    padding: 0;
    gap: 0;
  }

  .menu-item {
    padding: 16px 25px;
    color: rgba(255, 255, 255, 0.95) !important;
    text-shadow: none !important;
    font-weight: 500;
    font-size: 1rem;
    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    transition: all 0.2s ease;
    text-align: left !important;
    display: flex !important;
    justify-content: space-between !important;
    align-items: center !important;
    text-decoration: none !important;
    background: transparent;
  }

  .menu-item:hover {
    background: rgba(255, 255, 255, 0.08);
    color: #ffffff !important;
  }

  .nav-item-dropdown {
    width: 100%;
    margin: 0;
    padding: 0;
  }

  .dropdown-trigger {
    padding: 16px 25px !important;
    color: rgba(255, 255, 255, 0.95) !important;
    font-weight: 500 !important;
    font-size: 1rem !important;
    border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;
    text-decoration: none !important;
    background: transparent !important;
    cursor: pointer;
    transition: all 0.2s ease;
    display: flex !important;
    justify-content: space-between !important;
    align-items: center !important;
  }

  .dropdown-trigger:hover {
    background: rgba(255, 255, 255, 0.08);
    color: #ffffff !important;
  }

  .dropdown-icon {
    font-size: 0.9rem;
    transition: transform 0.3s ease;
    color: rgba(255, 255, 255, 0.6);
    margin-left: 10px;
  }

  .nav-item-dropdown.open .dropdown-icon {
    transform: rotate(180deg);
  }

  .dropdown-menu {
    position: static !important;
    transform: none !important;
    width: 100% !important;
    opacity: 1 !important;
    visibility: visible !important;
    box-shadow: none !important;
    background: rgba(0, 0, 0, 0.3) !important;
    padding: 0 !important;
    display: none !important;
    max-height: 0;
    overflow: hidden;
    transition: max-height 0.4s ease;
    margin: 0 !important;
  }

  .nav-item-dropdown.open .dropdown-menu {
    display: block !important;
    max-height: 600px;
  }

  .dropdown-inner {
    border: none;
    background: rgba(0, 0, 0, 0.3);
    margin: 0;
    padding: 0;
  }

  .dropdown-item {
    display: flex !important;
    align-items: center !important;
    gap: 12px !important;
    color: rgba(255, 255, 255, 0.85) !important;
    justify-content: flex-start !important;
    padding: 14px 25px 14px 50px !important;
    border-bottom: 1px solid rgba(255, 255, 255, 0.05) !important;
    text-decoration: none !important;
    font-size: 0.95rem;
    font-weight: 400;
    transition: all 0.2s ease !important;
    background: transparent !important;
  }

  .dropdown-item:hover {
    background: rgba(255, 255, 255, 0.08) !important;
    color: #ffffff !important;
  }

  .item-icon {
    font-size: 1.2rem !important;
    color: rgba(255, 255, 255, 0.8) !important;
    flex-shrink: 0;
  }
}
</style>
