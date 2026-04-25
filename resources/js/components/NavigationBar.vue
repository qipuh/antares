<template>
  <nav class="navbar">
    <div class="container">
      <div class="nav-content">
        <RouterLink to="/" class="logo">
          <div class="logo-icon">A</div>
          <span class="logo-text">ANTARES</span>
        </RouterLink>

        <button class="mobile-menu-btn" @click="toggleMenu">
          <span></span>
          <span></span>
          <span></span>
        </button>

        <ul class="nav-menu" :class="{ active: isMenuOpen }">
          <li>
            <RouterLink to="/" @click="closeMenu">Inicio</RouterLink>
          </li>
          <li>
            <RouterLink to="/servicios" @click="closeMenu">Servicios</RouterLink>
          </li>
          <li>
            <RouterLink to="/nosotros" @click="closeMenu">Nosotros</RouterLink>
          </li>
          <li>
            <RouterLink to="/contacto" @click="closeMenu" class="btn-contact">Contacto</RouterLink>
          </li>
        </ul>
      </div>
    </div>
  </nav>
</template>

<script>
export default {
  name: 'NavigationBar',
  data() {
    return {
      isMenuOpen: false
    }
  },
  methods: {
    toggleMenu() {
      this.isMenuOpen = !this.isMenuOpen
    },
    closeMenu() {
      this.isMenuOpen = false
    }
  }
}
</script>

<style scoped>
.navbar {
  background-color: #ffffff;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
  position: sticky;
  top: 0;
  z-index: 1000;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.nav-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 1rem 0;
}

.logo {
  display: flex;
  align-items: center;
  gap: 10px;
  text-decoration: none;
  color: #1a5f8f;
  font-weight: bold;
  font-size: 1.5rem;
}

.logo-icon {
  width: 40px;
  height: 40px;
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  border-radius: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-weight: bold;
  font-size: 1.2rem;
}

.logo-text {
  display: none;
}

@media (min-width: 768px) {
  .logo-text {
    display: inline;
  }
}

.nav-menu {
  display: none;
  list-style: none;
  gap: 2rem;
}

@media (min-width: 768px) {
  .nav-menu {
    display: flex;
  }
}

.nav-menu li a {
  text-decoration: none;
  color: #333;
  font-weight: 500;
  transition: color 0.3s ease;
}

.nav-menu li a:hover {
  color: #0fbac3;
}

.nav-menu li a.router-link-active {
  color: #1a5f8f;
  border-bottom: 2px solid #0fbac3;
  padding-bottom: 4px;
}

.btn-contact {
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  color: white !important;
  padding: 8px 20px !important;
  border-radius: 20px;
  transition: transform 0.3s ease;
}

.btn-contact:hover {
  transform: translateY(-2px);
}

.mobile-menu-btn {
  display: flex;
  flex-direction: column;
  gap: 5px;
  background: none;
  border: none;
  cursor: pointer;
}

.mobile-menu-btn span {
  width: 25px;
  height: 3px;
  background-color: #333;
  border-radius: 2px;
  transition: all 0.3s ease;
}

@media (min-width: 768px) {
  .mobile-menu-btn {
    display: none;
  }
}

@media (max-width: 767px) {
  .nav-menu {
    position: absolute;
    top: 70px;
    left: 0;
    right: 0;
    background-color: white;
    flex-direction: column;
    padding: 20px;
    display: flex;
    max-height: 0;
    overflow: hidden;
    transition: max-height 0.3s ease;
  }

  .nav-menu.active {
    max-height: 300px;
  }

  .nav-menu li {
    padding: 10px 0;
    border-bottom: 1px solid #eee;
  }
}
</style>
