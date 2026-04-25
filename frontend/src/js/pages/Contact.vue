<template>
  <main class="contact">
    <section class="contact-hero">
      <h1>Ponte en Contacto</h1>
      <p>Estamos listos para ayudarte con tu proyecto</p>
    </section>

    <section class="contact-content">
      <div class="contact-wrapper">
        <div class="contact-info">
          <h2>Información de Contacto</h2>

          <div class="info-item">
            <div class="info-icon">
              <ion-icon name="mail-outline"></ion-icon>
            </div>
            <div class="info-text">
              <h4>Email</h4>
              <p><a href="mailto:info@antaresresources.com">info@antaresresources.com</a></p>
            </div>
          </div>

          <div class="info-item">
            <div class="info-icon">
              <ion-icon name="call-outline"></ion-icon>
            </div>
            <div class="info-text">
              <h4>Teléfono</h4>
              <p><a href="tel:+51">+51 (1) XXXX-XXXX</a></p>
            </div>
          </div>

          <div class="info-item">
            <div class="info-icon">
              <ion-icon name="location-outline"></ion-icon>
            </div>
            <div class="info-text">
              <h4>Ubicación</h4>
              <p>Lima, Perú</p>
            </div>
          </div>

          <div class="info-item">
            <div class="info-icon">
              <ion-icon name="time-outline"></ion-icon>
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

            <button type="submit" class="btn-submit">Enviar Mensaje</button>
            <p class="form-note" v-if="submitted">✓ Mensaje enviado exitosamente. Nos contactaremos pronto.</p>
          </form>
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
.contact {
  flex: 1;
}

.contact-hero {
  background: #ffffff;
  padding: 80px 20px;
  border-bottom: 1px solid #e0e0e0;
  text-align: center;
}

.contact-hero h1 {
  font-size: 3rem;
  font-weight: 300;
  color: #1a1a1a;
  margin-bottom: 1rem;
  letter-spacing: -0.5px;
}

.contact-hero p {
  font-size: 1.1rem;
  color: #666;
  font-weight: 400;
}

.contact-content {
  padding: 100px 20px;
  background: #ffffff;
}

.contact-wrapper {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 4rem;
}

.contact-info h2 {
  font-size: 2rem;
  font-weight: 600;
  color: #1a1a1a;
  margin-bottom: 2.5rem;
}

.info-item {
  display: flex;
  gap: 1.5rem;
  margin-bottom: 2.5rem;
}

.info-icon {
  font-size: 2rem;
  color: #d4af37;
  flex-shrink: 0;
  display: flex;
  align-items: flex-start;
  margin-top: 2px;
}

.info-icon ion-icon {
  font-size: 2rem;
}

.info-text h4 {
  font-size: 1.1rem;
  font-weight: 600;
  color: #1a1a1a;
  margin-bottom: 0.5rem;
}

.info-text p {
  color: #666;
  font-size: 0.95rem;
  line-height: 1.6;
}

.info-text a {
  color: #1a1a1a;
  text-decoration: none;
  transition: color 0.3s ease;
}

.info-text a:hover {
  color: #d4af37;
}

.contact-form h2 {
  font-size: 2rem;
  font-weight: 600;
  color: #1a1a1a;
  margin-bottom: 2.5rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  font-size: 0.95rem;
  font-weight: 500;
  color: #1a1a1a;
  margin-bottom: 0.7rem;
}

.form-group input,
.form-group select,
.form-group textarea {
  width: 100%;
  padding: 12px 16px;
  border: 1px solid #e0e0e0;
  border-radius: 4px;
  font-size: 0.95rem;
  font-family: inherit;
  transition: all 0.3s ease;
}

.form-group input:focus,
.form-group select:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #d4af37;
  box-shadow: 0 0 0 3px rgba(212, 175, 55, 0.1);
}

.form-group textarea {
  resize: vertical;
}

.form-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 1.5rem;
}

.btn-submit {
  background-color: #1a1a1a;
  color: white;
  padding: 14px 48px;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  width: 100%;
}

.btn-submit:hover {
  background-color: #333;
}

.form-note {
  margin-top: 1rem;
  color: #4caf50;
  font-size: 0.95rem;
  text-align: center;
}

@media (max-width: 768px) {
  .contact-hero h1 {
    font-size: 2rem;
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
}
</style>
