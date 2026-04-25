<template>
  <nav class="navbar" :class="{ scrolled: isScrolled }">
    <div class="container">
      <nav class="nav-container">
        <RouterLink to="/" class="logo">
          ANTARES<span style="font-weight: 400;">▲</span> RESOURCES
        </RouterLink>

        <button class="mobile-menu-btn" @click="toggleMenu" :class="{ active: isMenuOpen }">
          <span></span>
          <span></span>
          <span></span>
        </button>

        <div class="nav-links" :class="{ active: isMenuOpen }">
          <RouterLink to="/" @click="closeMenu">Inicio</RouterLink>
          <RouterLink to="/servicios" @click="closeMenu">Servicios</RouterLink>
          <RouterLink to="/nosotros" @click="closeMenu">Nosotros</RouterLink>
          <RouterLink to="/contacto" @click="closeMenu">Contacto</RouterLink>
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
      isScrolled: false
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
  background: linear-gradient(180deg, rgba(11, 28, 44, 0.95) 0%, rgba(11, 28, 44, 0.7) 50%, transparent 100%);
  backdrop-filter: blur(10px);
  border-bottom: 1px solid rgba(255, 255, 255, 0.05);
}

.gradient-bg {
  background: linear-gradient(135deg, #0b1c2c 0%, #12344d 100%);
}

.container {
  max-width: 1280px;
  margin: 0 auto;
  padding: 0 32px;
}

.nav-container {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px 0;
  flex-wrap: wrap;
  background: transparent !important;
}

.logo {
  font-size: 1.6rem;
  font-weight: 700;
  color: white;
  letter-spacing: -0.5px;
  text-decoration: none;
  text-shadow: 0 2px 8px rgba(0, 0, 0, 0.4);
  transition: all 0.3s ease;
}

.logo:hover {
  text-shadow: 0 2px 12px rgba(224, 157, 94, 0.6);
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
  transition: 0.2s;
  text-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
}

.nav-links a:hover {
  color: #e09d5e;
  text-shadow: 0 2px 6px rgba(0, 0, 0, 0.4);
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
  }
}
</style>
