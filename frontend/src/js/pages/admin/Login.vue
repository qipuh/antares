<template>
  <div class="login-page">
    <!-- Left Column: Immersive Brand Side -->
    <div class="brand-side">
      <div class="brand-overlay"></div>
      <div class="brand-content">
        <img src="/img/logo2.png" alt="Antares Logo" class="floating-logo">
        <div class="brand-text">
          <h1>Excelencia en Ingeniería y Gestión</h1>
          <p>Plataforma de administración centralizada para el control de operaciones y servicios estratégicos.</p>
        </div>
        <div class="brand-footer">
          <span>&copy; 2024 Antares Resources SAC. Todos los derechos reservados.</span>
        </div>
      </div>
    </div>

    <!-- Right Column: Login Form Side -->
    <div class="form-side">
      <div class="form-wrapper">
        <div class="form-header">
          <h2>Panel de Administración</h2>
          <p>Bienvenido de nuevo. Por favor, ingrese sus credenciales.</p>
        </div>

        <form @submit.prevent="handleLogin" class="admin-login-form">
          <div class="input-group">
            <label for="username">Usuario</label>
            <div class="input-field">
              <ion-icon name="person-outline"></ion-icon>
              <input 
                id="username" 
                v-model="username" 
                type="text" 
                placeholder="Nombre de usuario" 
                required
              >
            </div>
          </div>

          <div class="input-group">
            <label for="password">Contraseña</label>
            <div class="input-field">
              <ion-icon name="lock-closed-outline"></ion-icon>
              <input 
                id="password" 
                v-model="password" 
                type="password" 
                placeholder="••••••••" 
                required
              >
            </div>
          </div>

          <div v-if="error" class="login-error">
            <ion-icon name="alert-circle-outline"></ion-icon>
            {{ error }}
          </div>

          <button type="submit" class="btn-submit" :disabled="isLoading">
            <span v-if="!isLoading">Iniciar Sesión</span>
            <span v-else class="loading-spinner"></span>
          </button>
        </form>

        <div class="form-footer">
          <RouterLink to="/" class="btn-back">
            <ion-icon name="arrow-back-outline"></ion-icon>
            Volver al sitio principal
          </RouterLink>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'Login',
  data() {
    return {
      username: '',
      password: '',
      error: '',
      isLoading: false
    }
  },
  methods: {
    async handleLogin() {
      this.isLoading = true
      this.error = ''
      
      try {
        const response = await fetch('http://localhost:8000/api/login', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            username: this.username,
            password: this.password
          })
        })

        const data = await response.json()

        if (!response.ok) {
          throw new Error(data.detail || 'Credenciales inválidas')
        }

        localStorage.setItem('admin_token', data.access_token)
        this.$router.push('/admin')
      } catch (err) {
        this.error = err.message
      } finally {
        this.isLoading = false
      }
    }
  }
}
</script>

<style scoped>
.login-page {
  display: flex;
  min-height: 100vh;
  background: #ffffff;
  font-family: 'Inter', sans-serif;
}

/* Brand Side */
.brand-side {
  flex: 1.2;
  position: relative;
  background-image: url('https://images.unsplash.com/photo-1541888946425-d81bb19480c5?w=1200&auto=format');
  background-size: cover;
  background-position: center;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 4rem;
  overflow: hidden;
}

.brand-overlay {
  position: absolute;
  inset: 0;
  background: linear-gradient(135deg, rgba(15, 23, 42, 0.95) 0%, rgba(30, 41, 59, 0.8) 100%);
  z-index: 1;
}

.brand-content {
  position: relative;
  z-index: 2;
  max-width: 500px;
  color: #ffffff;
}

.floating-logo {
  height: 60px;
  margin-bottom: 3rem;
  filter: brightness(0) invert(1);
}

.brand-text h1 {
  font-size: 3rem;
  font-weight: 800;
  line-height: 1.1;
  margin-bottom: 1.5rem;
  letter-spacing: -1px;
}

.brand-text p {
  font-size: 1.1rem;
  color: rgba(255, 255, 255, 0.7);
  line-height: 1.6;
}

.brand-footer {
  position: absolute;
  bottom: 0;
  left: 0;
  font-size: 0.8rem;
  color: rgba(255, 255, 255, 0.4);
}

/* Form Side */
.form-side {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 4rem;
  background: #ffffff;
}

.form-wrapper {
  width: 100%;
  max-width: 400px;
}

.form-header {
  margin-bottom: 3rem;
}

.form-header h2 {
  font-size: 2.2rem;
  font-weight: 800;
  color: #0f172a;
  margin-bottom: 0.5rem;
  letter-spacing: -0.5px;
}

.form-header p {
  color: #64748b;
  font-size: 1rem;
}

.input-group {
  margin-bottom: 1.8rem;
}

.input-group label {
  display: block;
  font-weight: 700;
  font-size: 0.9rem;
  color: #334155;
  margin-bottom: 0.6rem;
}

.input-field {
  position: relative;
  display: flex;
  align-items: center;
}

.input-field ion-icon {
  position: absolute;
  left: 1.2rem;
  color: #94a3b8;
  font-size: 1.3rem;
}

.input-field input {
  width: 100%;
  padding: 1rem 1rem 1rem 3.5rem;
  background: #f8fafc;
  border: 2px solid #f1f5f9;
  border-radius: 14px;
  font-size: 1rem;
  color: #0f172a;
  transition: all 0.3s;
}

.input-field input:focus {
  background: #ffffff;
  border-color: #2563eb;
  outline: none;
  box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
}

.login-error {
  background: #fff1f2;
  color: #e11d48;
  padding: 1rem;
  border-radius: 12px;
  margin-bottom: 1.5rem;
  font-size: 0.9rem;
  font-weight: 600;
  display: flex;
  align-items: center;
  gap: 0.75rem;
  border: 1px solid #ffe4e6;
}

.btn-submit {
  width: 100%;
  padding: 1.1rem;
  background: #2563eb;
  color: #ffffff;
  border: none;
  border-radius: 14px;
  font-size: 1.1rem;
  font-weight: 700;
  cursor: pointer;
  transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
  display: flex;
  justify-content: center;
  align-items: center;
}

.btn-submit:hover:not(:disabled) {
  background: #1d4ed8;
  transform: translateY(-2px);
  box-shadow: 0 10px 20px rgba(37, 99, 235, 0.2);
}

.btn-submit:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.form-footer {
  margin-top: 3rem;
  text-align: center;
}

.btn-back {
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  color: #64748b;
  text-decoration: none;
  font-weight: 600;
  font-size: 0.95rem;
  transition: color 0.3s;
}

.btn-back:hover {
  color: #0f172a;
}

.loading-spinner {
  width: 22px;
  height: 22px;
  border: 3px solid rgba(255, 255, 255, 0.3);
  border-top-color: #ffffff;
  border-radius: 50%;
  animation: spin 1s linear infinite;
}

@keyframes spin {
  to { transform: rotate(360deg); }
}

@media (max-width: 1024px) {
  .brand-side { display: none; }
  .form-side { flex: 1; }
}
</style>
