<template>
  <main class="contact">
    <!-- Hero Section -->
    <section class="hero gradient-bg">
      <div class="container">
        <h1>Ponte en Contacto</h1>
        <p>Estamos listos para ayudarte con tu proyecto</p>
      </div>
    </section>

    <!-- Contact Content -->
    <section class="section section-light">
      <div class="container">
        <div class="contact-wrapper">
          <div class="contact-info">
            <h2>Información de Contacto</h2>

            <div class="info-item">
              <div class="info-icon">
                <i class="fas fa-envelope"></i>
              </div>
              <div class="info-text">
                <h4>Email</h4>
                <p><a href="mailto:info@antaresresources.com">info@antaresresources.com</a></p>
              </div>
            </div>

            <div class="info-item">
              <div class="info-icon">
                <i class="fas fa-phone"></i>
              </div>
              <div class="info-text">
                <h4>Teléfono</h4>
                <p><a href="tel:+51">+51 (1) XXXX-XXXX</a></p>
              </div>
            </div>

            <div class="info-item">
              <div class="info-icon">
                <i class="fas fa-map-marker-alt"></i>
              </div>
              <div class="info-text">
                <h4>Ubicación</h4>
                <p>Lima, Perú</p>
              </div>
            </div>

            <div class="info-item">
              <div class="info-icon">
                <i class="fas fa-clock"></i>
              </div>
              <div class="info-text">
                <h4>Horario de Atención</h4>
                <p>Lunes a Viernes: 9:00 AM - 6:00 PM</p>
              </div>
            </div>
          </div>

          <div class="contact-form">
            <h2>Envíanos un Mensaje</h2>
            <form @submit.prevent="submitForm">
              <div class="form-group">
                <label for="name">Nombre Completo *</label>
                <input
                  type="text"
                  id="name"
                  v-model="form.name"
                  required
                  placeholder="Tu nombre"
                >
              </div>

              <div class="form-group">
                <label for="email">Correo Electrónico *</label>
                <input
                  type="email"
                  id="email"
                  v-model="form.email"
                  required
                  placeholder="tu@correo.com"
                >
              </div>

              <div class="form-row">
                <div class="form-group">
                  <label for="phone">Teléfono</label>
                  <input
                    type="tel"
                    id="phone"
                    v-model="form.phone"
                    placeholder="Tu teléfono"
                  >
                </div>

                <div class="form-group">
                  <label for="company">Empresa</label>
                  <input
                    type="text"
                    id="company"
                    v-model="form.company"
                    placeholder="Tu empresa"
                  >
                </div>
              </div>

              <div class="form-group">
                <label for="subject">Asunto *</label>
                <input
                  type="text"
                  id="subject"
                  v-model="form.subject"
                  required
                  placeholder="Asunto del mensaje"
                >
              </div>

              <div class="form-group">
                <label for="service">Servicio de Interés</label>
                <select id="service" v-model="form.service">
                  <option value="">Selecciona un servicio...</option>
                  <option value="ingenieria">Ingeniería y Consultoría Técnica</option>
                  <option value="hse">Sistemas de HSE</option>
                  <option value="riesgos">Gestión de Riesgos</option>
                  <option value="gestion-social">Gestión Social y Sostenibilidad</option>
                </select>
              </div>

              <div class="form-group">
                <label for="message">Mensaje *</label>
                <textarea
                  id="message"
                  v-model="form.message"
                  required
                  placeholder="Cuéntanos tu necesidad..."
                  rows="6"
                ></textarea>
              </div>

              <button type="submit" class="btn btn-primary">Enviar Mensaje</button>
              <p class="form-note" v-if="submitted">✓ Mensaje enviado exitosamente. Nos contactaremos pronto.</p>
            </form>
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
        subject: '',
        service: '',
        message: ''
      },
      submitted: false
    }
  },
  methods: {
    async submitForm() {
      try {
        await apiService.createContact(this.form)
        this.submitted = true
        this.form = {
          name: '',
          email: '',
          phone: '',
          company: '',
          subject: '',
          service: '',
          message: ''
        }
        setTimeout(() => {
          this.submitted = false
        }, 5000)
      } catch (error) {
        console.error('Error sending message:', error)
      }
    }
  }
}
</script>

<style scoped>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

.contact {
  font-family: 'Inter', sans-serif;
  color: #1a2a3f;
}

.gradient-bg {
  background: linear-gradient(135deg, #0b1c2c 0%, #12344d 100%);
  color: white;
}

.container {
  max-width: 1280px;
  margin: 0 auto;
  padding: 0 32px;
}

.hero {
  padding: 100px 0;
  text-align: center;
}

.hero h1 {
  font-size: 3.5rem;
  font-weight: 700;
  margin-bottom: 1rem;
}

.hero p {
  font-size: 1.1rem;
  opacity: 0.95;
}

.section {
  padding: 80px 0;
  position: relative;
}

.section-light {
  background: #ffffff;
}

.section-dark {
  background: #f0f4f8;
}

.contact-wrapper {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 4rem;
  max-width: 1200px;
  margin: 0 auto;
}

.contact-info h2 {
  font-size: 2rem;
  font-weight: 600;
  color: #1a2a3f;
  margin-bottom: 2.5rem;
}

.info-item {
  display: flex;
  gap: 1.5rem;
  margin-bottom: 2.5rem;
}

.info-icon {
  font-size: 1.5rem;
  color: #c97e3a;
  flex-shrink: 0;
  display: flex;
  align-items: flex-start;
  margin-top: 2px;
}

.info-text h4 {
  font-size: 1.1rem;
  font-weight: 600;
  color: #1a2a3f;
  margin-bottom: 0.5rem;
}

.info-text p {
  color: #4a627a;
  font-size: 0.95rem;
  line-height: 1.6;
}

.info-text a {
  color: #1a2a3f;
  text-decoration: none;
  transition: color 0.3s ease;
}

.info-text a:hover {
  color: #c97e3a;
}

.contact-form h2 {
  font-size: 2rem;
  font-weight: 600;
  color: #1a2a3f;
  margin-bottom: 2.5rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  font-size: 0.95rem;
  font-weight: 500;
  color: #1a2a3f;
  margin-bottom: 0.7rem;
}

.form-group input,
.form-group select,
.form-group textarea {
  width: 100%;
  padding: 12px 16px;
  border: 1.5px solid #e0e0e0;
  border-radius: 12px;
  font-size: 0.95rem;
  font-family: inherit;
  transition: all 0.3s ease;
  background: white;
  color: #1a2a3f;
}

.form-group input:focus,
.form-group select:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #c97e3a;
  box-shadow: 0 0 0 3px rgba(201, 126, 58, 0.1);
}

.form-group textarea {
  resize: vertical;
  font-family: 'Inter', sans-serif;
}

.form-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 1.5rem;
}

.btn {
  display: inline-block;
  padding: 12px 28px;
  border-radius: 40px;
  font-weight: 600;
  text-decoration: none;
  transition: all 0.3s ease;
  font-size: 0.95rem;
  cursor: pointer;
  border: none;
}

.btn-primary {
  background: linear-gradient(95deg, #c97e3a, #e09d5e);
  color: white;
  box-shadow: 0 8px 18px rgba(201, 126, 58, 0.25);
  width: 100%;
}

.btn-primary:hover {
  transform: translateY(-3px);
  box-shadow: 0 14px 26px rgba(201, 126, 58, 0.35);
  background: linear-gradient(95deg, #b56b2c, #d48c4a);
}

.form-note {
  margin-top: 1rem;
  color: #4caf50;
  font-size: 0.95rem;
  text-align: center;
}

@media (max-width: 900px) {
  .container {
    padding: 0 24px;
  }

  .hero h1 {
    font-size: 2.5rem;
  }

  .contact-wrapper {
    grid-template-columns: 1fr;
    gap: 3rem;
  }

  .contact-info h2,
  .contact-form h2 {
    font-size: 1.6rem;
  }

  .form-row {
    grid-template-columns: 1fr;
  }

  .section {
    padding: 60px 0;
  }
}

@media (max-width: 768px) {
  .hero h1 {
    font-size: 2rem;
  }
}
</style>
