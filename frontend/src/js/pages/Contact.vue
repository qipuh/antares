<template>
  <main class="contact-page">
    <!-- Hero Section -->
    <section class="contact-hero">
      <div class="process-glow"></div>
      <div class="container">
        <span class="contact-label">Conectemos</span>
        <h1 class="contact-title">Ponte en <span class="text-highlight">Contacto</span></h1>
        <p class="contact-subtitle">Estamos listos para asesorarle y potenciar la seguridad y eficiencia de sus proyectos.</p>
      </div>
    </section>

    <!-- Contact Content -->
    <section class="contact-content-section">
      <div class="container">
        <div class="contact-grid">
          <!-- Contact Info -->
          <div class="contact-info-panel">
            <h2 class="panel-title">Información de <span class="text-highlight">Contacto</span></h2>
            <p class="panel-desc">Utilice cualquiera de nuestros canales oficiales para una atención inmediata.</p>

            <div class="info-cards-stack">
              <div class="info-card-v2">
                <div class="card-icon-wrapper">
                  <ion-icon name="mail-outline"></ion-icon>
                </div>
                <div class="card-details">
                  <h4>Correo Electrónico</h4>
                  <a href="mailto:info@antaresresources.com">info@antaresresources.com</a>
                </div>
              </div>

              <div class="info-card-v2">
                <div class="card-icon-wrapper">
                  <ion-icon name="call-outline"></ion-icon>
                </div>
                <div class="card-details">
                  <h4>Teléfono Directo</h4>
                  <a href="tel:+511234567">+51 (1) 234-5678</a>
                </div>
              </div>

              <div class="info-card-v2">
                <div class="card-icon-wrapper">
                  <ion-icon name="location-outline"></ion-icon>
                </div>
                <div class="card-details">
                  <h4>Ubicación Central</h4>
                  <p>Lima, Perú - Cobertura Nacional e Internacional</p>
                </div>
              </div>

              <div class="info-card-v2">
                <div class="card-icon-wrapper">
                  <ion-icon name="time-outline"></ion-icon>
                </div>
                <div class="card-details">
                  <h4>Horario Operativo</h4>
                  <p>Lunes a Viernes: 9:00 AM - 6:00 PM</p>
                </div>
              </div>
            </div>

            <div class="social-connect">
              <span>Síguenos en redes:</span>
              <div class="social-links">
                <a href="#"><ion-icon name="logo-linkedin"></ion-icon></a>
                <a href="#"><ion-icon name="logo-facebook"></ion-icon></a>
                <a href="#"><ion-icon name="logo-instagram"></ion-icon></a>
              </div>
            </div>
          </div>

          <!-- Contact Form -->
          <div class="contact-form-panel">
            <div class="form-container-v2">
              <h2 class="form-title">Envíanos un <span class="text-highlight">Mensaje</span></h2>
              <form @submit.prevent="submitForm" class="modern-form">
                <div class="form-grid-v2">
                  <div class="form-group-v2">
                    <label>Nombre Completo *</label>
                    <input type="text" v-model="form.name" required placeholder="Ej. Juan Pérez">
                  </div>
                  <div class="form-group-v2">
                    <label>Empresa</label>
                    <input type="text" v-model="form.company" placeholder="Nombre de su organización">
                  </div>
                </div>

                <div class="form-grid-v2">
                  <div class="form-group-v2">
                    <label>Correo Electrónico *</label>
                    <input type="email" v-model="form.email" required placeholder="correo@empresa.com">
                  </div>
                  <div class="form-group-v2">
                    <label>Teléfono</label>
                    <input type="tel" v-model="form.phone" placeholder="+51 999 999 999">
                  </div>
                </div>

                <div class="form-group-v2">
                  <label>Servicio de Interés</label>
                  <select v-model="form.service">
                    <option value="">Seleccione una opción...</option>
                    <option value="ingenieria">Ingeniería y Consultoría</option>
                    <option value="hse">Sistemas HSE / Seguridad</option>
                    <option value="gestion-social">Gestión Social</option>
                    <option value="capacitacion">Capacitación y Entrenamiento</option>
                  </select>
                </div>

                <div class="form-group-v2">
                  <label>Mensaje *</label>
                  <textarea v-model="form.message" required placeholder="Describa brevemente su requerimiento..." rows="5"></textarea>
                </div>

                <button type="submit" class="btn-submit-v2" :disabled="isSubmitting">
                  <span v-if="!isSubmitting">Enviar Requerimiento <ion-icon name="send-outline"></ion-icon></span>
                  <span v-else>Enviando...</span>
                </button>

                <p class="success-msg-v2" v-if="submitted">
                  <ion-icon name="checkmark-circle"></ion-icon>
                  ¡Mensaje enviado con éxito! Nos contactaremos pronto.
                </p>
              </form>
            </div>
          </div>
        </div>
      </div>
    </section>
  </main>
</template>

<script>
import { apiService } from '../services/api'

export default {
  name: 'Contact',
  data() {
    return {
      form: {
        name: '',
        email: '',
        phone: '',
        company: '',
        subject: 'Consulta desde Web',
        service: '',
        message: ''
      },
      submitted: false,
      isSubmitting: false
    }
  },
  methods: {
    async submitForm() {
      this.isSubmitting = true
      try {
        await apiService.createContact(this.form)
        this.submitted = true
        this.form = {
          name: '',
          email: '',
          phone: '',
          company: '',
          subject: 'Consulta desde Web',
          service: '',
          message: ''
        }
        setTimeout(() => {
          this.submitted = false
        }, 5000)
      } catch (error) {
        console.error('Error sending message:', error)
      } finally {
        this.isSubmitting = false
      }
    }
  }
}
</script>

<style scoped>
.contact-page {
  background: #ffffff;
}

.container {
  max-width: 1440px;
  margin: 0 auto;
  padding: 0 40px;
}

/* Hero */
.contact-hero {
  position: relative;
  background: linear-gradient(135deg, #060b18 0%, #0c1e3d 100%);
  padding: 140px 0 100px;
  text-align: center;
  overflow: hidden;
}

.process-glow {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 100%;
  height: 100%;
  background: radial-gradient(circle at center, rgba(37, 99, 235, 0.15) 0%, transparent 70%);
  pointer-events: none;
  box-shadow: inset 0 0 150px rgba(37, 99, 235, 0.1);
}

.contact-label {
  display: inline-block;
  font-size: 0.85rem;
  font-weight: 700;
  color: #3b82f6;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin-bottom: 1rem;
}

.contact-title {
  font-size: 4rem;
  font-weight: 800;
  color: #ffffff;
  margin-bottom: 1.5rem;
  letter-spacing: -0.04em;
}

.contact-subtitle {
  font-size: 1.25rem;
  color: #94a3b8;
  max-width: 700px;
  margin: 0 auto;
  line-height: 1.6;
}

.text-highlight { color: #3b82f6; }

/* Contact Grid */
.contact-content-section {
  padding: 100px 0;
}

.contact-grid {
  display: grid;
  grid-template-columns: 1fr 1.2fr;
  gap: 6rem;
  align-items: start;
}

.panel-title {
  font-size: 2.5rem;
  font-weight: 800;
  color: #0f172a;
  margin-bottom: 1rem;
}

.panel-desc {
  color: #64748b;
  font-size: 1.1rem;
  line-height: 1.6;
  margin-bottom: 3rem;
}

.info-cards-stack {
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
  margin-bottom: 3rem;
}

.info-card-v2 {
  display: flex;
  align-items: center;
  gap: 1.5rem;
  padding: 1.5rem;
  background: #f8fafc;
  border-radius: 20px;
  border: 1px solid #e2e8f0;
  transition: all 0.3s ease;
}

.info-card-v2:hover {
  background: #ffffff;
  border-color: #3b82f6;
  box-shadow: 0 10px 25px rgba(15, 23, 42, 0.05);
  transform: translateX(10px);
}

.card-icon-wrapper {
  width: 50px;
  height: 50px;
  background: #ffffff;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.5rem;
  color: #2563eb;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
}

.card-details h4 {
  font-size: 0.9rem;
  font-weight: 700;
  color: #94a3b8;
  text-transform: uppercase;
  margin-bottom: 0.25rem;
}

.card-details p, .card-details a {
  font-size: 1.1rem;
  font-weight: 600;
  color: #0f172a;
  text-decoration: none;
}

.social-connect {
  border-top: 1px solid #e2e8f0;
  padding-top: 2rem;
}

.social-connect span {
  display: block;
  font-weight: 700;
  color: #64748b;
  margin-bottom: 1rem;
}

.social-links {
  display: flex;
  gap: 1rem;
}

.social-links a {
  width: 40px;
  height: 40px;
  background: #0f172a;
  color: #ffffff;
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.25rem;
  transition: all 0.3s ease;
}

.social-links a:hover {
  background: #2563eb;
  transform: translateY(-3px);
}

/* Form Panel */
.form-container-v2 {
  background: #ffffff;
  padding: 3.5rem;
  border-radius: 40px;
  border: 1px solid #e2e8f0;
  box-shadow: 0 25px 50px rgba(15, 23, 42, 0.08);
}

.form-title {
  font-size: 2rem;
  font-weight: 800;
  color: #0f172a;
  margin-bottom: 2.5rem;
}

.form-grid-v2 {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 1.5rem;
  margin-bottom: 1.5rem;
}

.form-group-v2 {
  margin-bottom: 1.5rem;
}

.form-group-v2 label {
  display: block;
  font-size: 0.9rem;
  font-weight: 700;
  color: #0f172a;
  margin-bottom: 0.75rem;
}

.form-group-v2 input,
.form-group-v2 select,
.form-group-v2 textarea {
  width: 100%;
  padding: 1rem 1.25rem;
  background: #f8fafc;
  border: 1px solid #e2e8f0;
  border-radius: 16px;
  font-size: 1rem;
  font-family: inherit;
  color: #0f172a;
  transition: all 0.3s ease;
}

.form-group-v2 input:focus,
.form-group-v2 select:focus,
.form-group-v2 textarea:focus {
  outline: none;
  background: #ffffff;
  border-color: #2563eb;
  box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
}

.btn-submit-v2 {
  width: 100%;
  padding: 1.25rem;
  background: #2563eb;
  color: #ffffff;
  border: none;
  border-radius: 16px;
  font-size: 1.1rem;
  font-weight: 700;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.75rem;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 10px 20px rgba(37, 99, 235, 0.2);
}

.btn-submit-v2:hover:not(:disabled) {
  background: #1d4ed8;
  transform: translateY(-3px);
  box-shadow: 0 15px 30px rgba(37, 99, 235, 0.3);
}

.btn-submit-v2:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.success-msg-v2 {
  margin-top: 1.5rem;
  padding: 1rem;
  background: #f0fdf4;
  border: 1px solid #bbf7d0;
  border-radius: 12px;
  color: #166534;
  font-weight: 600;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.5rem;
}

/* Responsive */
@media (max-width: 1024px) {
  .contact-grid {
    grid-template-columns: 1fr;
    gap: 4rem;
  }
  .form-container-v2 {
    padding: 2.5rem;
  }
  .contact-title { font-size: 3rem; }
}

@media (max-width: 640px) {
  .form-grid-v2 {
    grid-template-columns: 1fr;
  }
  .contact-title { font-size: 2.5rem; }
}
</style>
