<template>
  <nav class="navbar" :class="{ scrolled: isScrolled }">
    <div class="container">
      <nav class="nav-container">
        <RouterLink to="/" class="logo">
          <img src="/img/logo2.png" alt="Antares Resources" class="logo-img" />
        </RouterLink>

        <button class="mobile-menu-btn" @click="toggleMenu" :class="{ active: isMenuOpen }">
          <span></span>
          <span></span>
          <span></span>
        </button>

        <div class="nav-links" :class="{ active: isMenuOpen }">
          <RouterLink to="/" @click="closeMenu">Inicio</RouterLink>
          
          <div class="nav-item-dropdown">
            <RouterLink to="/servicios" class="dropdown-trigger" @click="closeMenu">
              Servicios <ion-icon name="chevron-down-outline" class="dropdown-icon"></ion-icon>
            </RouterLink>
            <div class="dropdown-menu">
              <div class="dropdown-inner">
                <RouterLink 
                  v-for="service in services" 
                  :key="service.id" 
                  :to="`/servicios/${service.id}`" 
                  class="dropdown-item"
                  @click="closeMenu"
                >
                  <ion-icon :name="service.icon" class="item-icon"></ion-icon>
                  <span>{{ service.title }}</span>
                </RouterLink>
              </div>
            </div>
          </div>

          <RouterLink to="/nosotros" @click="closeMenu">Nosotros</RouterLink>
          <RouterLink to="/proyectos" @click="closeMenu">Proyectos</RouterLink>
          <RouterLink to="/contacto" class="nav-cta" @click="closeMenu">Contacto</RouterLink>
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
      services: [
        { id: 'ingenieria', title: 'Ingeniería Técnica', icon: 'construct-outline' },
        { id: 'hse', title: 'Seguridad y Salud (HSE)', icon: 'shield-checkmark-outline' },
        { id: 'riesgos', title: 'Gestión de Riesgos', icon: 'analytics-outline' },
        { id: 'capacitacion', title: 'Capacitación', icon: 'school-outline' },
        { id: 'gestion-social', title: 'Gestión Social', icon: 'people-circle-outline' },
        { id: 'operaciones', title: 'Soporte Técnico', icon: 'hardware-chip-outline' },
        { id: 'comercializacion', title: 'Comercialización', icon: 'cart-outline' },
        { id: 'alianzas', title: 'Alianzas', icon: 'git-network-outline' }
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
      this.isMenuOpen = !this.isMenuOpen
    },
    closeMenu() {
      this.isMenuOpen = false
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
  width: 100%;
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
  background: linear-gradient(135deg, #0b1c2c 0%, #12344d 100%);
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
    display: flex;
  }
}

.nav-links a {
  text-decoration: none;
  color: rgba(255, 255, 255, 0.95);
  font-weight: 500;
  transition: color 0.3s ease, text-shadow 0.3s ease;
  text-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
}

.navbar.scrolled .nav-links a {
  color: #1a2a3f;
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
}

.mobile-menu-btn span {
  width: 24px;
  height: 2.5px;
  background-color: rgba(255, 255, 255, 0.85);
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

@media (min-width: 768px) {
  .mobile-menu-btn {
    display: none;
  }
}

@media (max-width: 767px) {
  .nav-links {
    position: fixed;
    top: 70px;
    left: 0;
    right: 0;
    background-color: rgba(11, 28, 44, 0.95);
    backdrop-filter: blur(10px);
    flex-direction: column;
    padding: 20px;
    max-height: 0;
    overflow: hidden;
    transition: max-height 0.3s ease;
    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    gap: 1rem;
  }

  .nav-links.active {
    max-height: 400px;
  }

  .nav-links a {
    padding: 12px 0;
    width: 100%;
    text-align: center;
  }

  .nav-item-dropdown {
    width: 100%;
    text-align: center;
  }

  .dropdown-menu {
    position: static;
    transform: none;
    width: 100%;
    opacity: 1;
    visibility: visible;
    box-shadow: none;
    background: transparent;
    padding-top: 0;
    display: none; /* Hide on mobile by default, or show as accordion */
  }

  .nav-item-dropdown:hover .dropdown-menu {
    display: block;
    transform: none;
  }

  .dropdown-inner {
    border: none;
    background: rgba(255, 255, 255, 0.05);
    margin-top: 5px;
  }

  .dropdown-item {
    color: rgba(255, 255, 255, 0.8) !important;
    justify-content: center;
  }
}
</style>
