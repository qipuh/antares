<template>
  <div class="admin-layout">
    <!-- Sidebar -->
    <aside class="admin-sidebar">
      <div class="sidebar-header">
        <img src="/img/logo2.png" alt="Antares" class="admin-logo">
        <span>Admin Panel</span>
      </div>
      <nav class="sidebar-nav">
        <RouterLink to="/admin" class="nav-item" exact-active-class="active">
          <ion-icon name="grid-outline"></ion-icon>
          Dashboard
        </RouterLink>
        <RouterLink to="/admin/servicios" class="nav-item" active-class="active">
          <ion-icon name="construct-outline"></ion-icon>
          Servicios
        </RouterLink>
        <RouterLink to="/admin/proyectos" class="nav-item" active-class="active">
          <ion-icon name="briefcase-outline"></ion-icon>
          Proyectos
        </RouterLink>
        <RouterLink to="/admin/contactos" class="nav-item" active-class="active">
          <ion-icon name="mail-outline"></ion-icon>
          Contactos
        </RouterLink>
      </nav>
      <div class="sidebar-footer">
        <RouterLink to="/" class="btn-back-site">
          <ion-icon name="globe-outline"></ion-icon>
          Volver a la Web
        </RouterLink>
        <button @click="logout" class="btn-logout">
          <ion-icon name="log-out-outline"></ion-icon>
          Cerrar Sesión
        </button>
      </div>
    </aside>

    <!-- Main Content -->
    <main class="admin-main">
      <header class="admin-topbar">
        <div class="topbar-left">
          <h1>{{ currentPageTitle }}</h1>
        </div>
        <div class="topbar-right">
          <span class="user-name">Administrador</span>
          <div class="user-avatar">AD</div>
        </div>
      </header>

      <div class="admin-content-wrapper">
        <RouterView />
      </div>
    </main>
  </div>
</template>

<script>
export default {
  name: 'AdminLayout',
  computed: {
    currentPageTitle() {
      const path = this.$route.path
      if (path.includes('servicios')) return 'Gestión de Servicios'
      if (path.includes('proyectos')) return 'Gestión de Proyectos'
      if (path.includes('contactos')) return 'Mensajes de Contacto'
      return 'Panel de Control'
    }
  },
  methods: {
    logout() {
      // Basic logout logic
      localStorage.removeItem('admin_token')
      this.$router.push('/login')
    }
  }
}
</script>

<style scoped>
.admin-layout {
  display: flex;
  min-height: 100vh;
  background: #f8fafc;
  font-family: 'Inter', sans-serif;
  width: 100%;
}

.admin-sidebar {
  width: 280px;
  background: #0f172a;
  color: #ffffff;
  display: flex;
  flex-direction: column;
  position: fixed;
  height: 100vh;
  z-index: 100;
}

.sidebar-header {
  padding: 2.5rem 2rem;
  display: flex;
  align-items: center;
  gap: 1rem;
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
}

.admin-logo {
  height: 32px;
  filter: brightness(0) invert(1);
}

.sidebar-header span {
  font-weight: 800;
  letter-spacing: 1px;
  font-size: 0.9rem;
  color: #3b82f6;
  text-transform: uppercase;
}

.sidebar-nav {
  flex-grow: 1;
  padding: 2rem 1rem;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.nav-item {
  display: flex;
  align-items: center;
  gap: 1rem;
  padding: 1rem 1.5rem;
  color: #94a3b8;
  text-decoration: none;
  border-radius: 12px;
  font-weight: 600;
  transition: all 0.3s ease;
}

.nav-item ion-icon {
  font-size: 1.4rem;
}

.nav-item:hover {
  background: rgba(255, 255, 255, 0.05);
  color: #ffffff;
}

.nav-item.active {
  background: #2563eb;
  color: #ffffff;
  box-shadow: 0 10px 20px rgba(37, 99, 235, 0.2);
}

.sidebar-footer {
  padding: 2rem 1rem;
  display: flex;
  flex-direction: column;
  gap: 1rem;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
}

.btn-back-site {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.5rem;
  color: #94a3b8;
  text-decoration: none;
  font-size: 0.9rem;
  font-weight: 600;
  padding: 0.8rem;
  border-radius: 10px;
  transition: all 0.3s;
}

.btn-back-site:hover {
  color: #ffffff;
  background: rgba(255, 255, 255, 0.05);
}

.btn-logout {
  width: 100%;
  padding: 0.8rem;
  background: rgba(239, 68, 68, 0.1);
  border: 1px solid rgba(239, 68, 68, 0.2);
  color: #fca5a5;
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.5rem;
  cursor: pointer;
  font-weight: 700;
  transition: all 0.3s;
}

.btn-logout:hover {
  background: #ef4444;
  color: white;
  border-color: #ef4444;
}

.admin-main {
  flex-grow: 1;
  margin-left: 280px;
  display: flex;
  flex-direction: column;
}

.admin-topbar {
  background: #ffffff;
  padding: 1.5rem 3rem;
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-bottom: 1px solid #e2e8f0;
  position: sticky;
  top: 0;
  z-index: 90;
}

.admin-topbar h1 {
  font-size: 1.6rem;
  font-weight: 800;
  color: #0f172a;
  letter-spacing: -0.5px;
}

.topbar-right {
  display: flex;
  align-items: center;
  gap: 1rem;
}

.user-name {
  font-weight: 700;
  color: #475569;
}

.user-avatar {
  width: 44px;
  height: 44px;
  background: #2563eb;
  color: white;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 800;
  font-size: 1rem;
}

.admin-content-wrapper {
  padding: 3rem;
  max-width: 1600px;
}
</style>
