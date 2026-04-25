<template>
  <main class="contact">
    <section class="contact-hero">
      <div class="container">
        <h1>Contacto</h1>
        <p>¡Nos gustaría escuchar de ti! Contacta con nosotros para cualquier consulta.</p>
      </div>
    </section>

    <section class="contact-content">
      <div class="container">
        <div class="contact-grid">
          <div class="contact-info">
            <h2>Información de Contacto</h2>

            <div class="info-item">
              <div class="info-icon">📧</div>
              <div class="info-text">
                <h4>Email</h4>
                <p><a href="mailto:info@antaresresources.com">info@antaresresources.com</a></p>
              </div>
            </div>

            <div class="info-item">
              <div class="info-icon">📞</div>
              <div class="info-text">
                <h4>Teléfono</h4>
                <p><a href="tel:+51">+51 (1) XXXX-XXXX</a></p>
              </div>
            </div>

            <div class="info-item">
              <div class="info-icon">📍</div>
              <div class="info-text">
                <h4>Ubicación</h4>
                <p>Lima, Perú</p>
              </div>
            </div>

            <div class="info-item">
              <div class="info-icon">🕐</div>
              <div class="info-text">
                <h4>Horario de Atención</h4>
                <p>Lunes a Viernes: 9:00 AM - 6:00 PM</p>
                <p>Sábado y Domingo: Cerrado</p>
              </div>
            </div>

            <div class="social-links">
              <h4>Síguenos</h4>
              <div class="social-icons">
                <a href="#" class="social-icon">LinkedIn</a>
                <a href="#" class="social-icon">Facebook</a>
                <a href="#" class="social-icon">Twitter</a>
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
                  <option value="">Selecciona un servicio</option>
                  <option value="ingenieria">Ingeniería Técnica</option>
                  <option value="hse">Seguridad y HSE</option>
                  <option value="gestion">Gestión Social</option>
                  <option value="capacitacion">Capacitación</option>
                  <option value="operaciones">Operaciones Especiales</option>
                  <option value="otro">Otro</option>
                </select>
              </div>

              <div class="form-group">
                <label for="message">Mensaje *</label>
                <textarea
                  id="message"
                  v-model="form.message"
                  required
                  rows="6"
                  placeholder="Tu mensaje aquí..."
                ></textarea>
              </div>

              <div class="form-group checkbox">
                <input
                  type="checkbox"
                  id="terms"
                  v-model="form.terms"
                  required
                >
                <label for="terms">Acepto la política de privacidad</label>
              </div>

              <button type="submit" class="btn-submit">Enviar Mensaje</button>

              <div v-if="submitMessage" :class="['message', submitStatus]">
                {{ submitMessage }}
              </div>
            </form>
          </div>
        </div>
      </div>
    </section>
  </main>
</template>

<script>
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
        message: '',
        terms: false
      },
      submitMessage: '',
      submitStatus: ''
    }
  },
  methods: {
    submitForm() {
      if (!this.form.name || !this.form.email || !this.form.subject || !this.form.message) {
        this.submitStatus = 'error'
        this.submitMessage = 'Por favor completa todos los campos requeridos.'
        return
      }

      if (!this.form.terms) {
        this.submitStatus = 'error'
        this.submitMessage = 'Debes aceptar la política de privacidad.'
        return
      }

      // En un proyecto real, aquí enviarías los datos al servidor
      console.log('Formulario enviado:', this.form)

      this.submitStatus = 'success'
      this.submitMessage = '¡Mensaje enviado exitosamente! Nos contactaremos pronto.'

      setTimeout(() => {
        this.resetForm()
      }, 3000)
    },
    resetForm() {
      this.form = {
        name: '',
        email: '',
        phone: '',
        company: '',
        subject: '',
        service: '',
        message: '',
        terms: false
      }
      this.submitMessage = ''
      this.submitStatus = ''
    }
  }
}
</script>

<style scoped>
.contact {
  flex: 1;
}

.contact-hero {
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  color: white;
  padding: 60px 20px;
  text-align: center;
}

.contact-hero h1 {
  font-size: 2.5rem;
  margin-bottom: 1rem;
}

.contact-hero p {
  font-size: 1.1rem;
  opacity: 0.95;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.contact-content {
  padding: 60px 20px;
  background-color: #f9f9f9;
}

.contact-grid {
  display: grid;
  grid-template-columns: 1fr 1.5fr;
  gap: 3rem;
}

.contact-info {
  background: white;
  padding: 2.5rem;
  border-radius: 10px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  height: fit-content;
}

.contact-info h2 {
  color: #1a5f8f;
  margin-bottom: 2rem;
  font-size: 1.8rem;
}

.info-item {
  display: flex;
  gap: 1.5rem;
  margin-bottom: 2rem;
}

.info-icon {
  font-size: 2rem;
  min-width: 50px;
}

.info-text h4 {
  color: #1a5f8f;
  margin-bottom: 0.5rem;
  font-size: 1rem;
}

.info-text p {
  color: #666;
  font-size: 0.95rem;
  line-height: 1.6;
}

.info-text a {
  color: #0fbac3;
  text-decoration: none;
  transition: color 0.3s ease;
}

.info-text a:hover {
  color: #1a5f8f;
}

.social-links {
  margin-top: 2rem;
  padding-top: 2rem;
  border-top: 1px solid #eee;
}

.social-links h4 {
  color: #1a5f8f;
  margin-bottom: 1rem;
}

.social-icons {
  display: flex;
  gap: 1rem;
  flex-wrap: wrap;
}

.social-icon {
  display: inline-block;
  padding: 8px 16px;
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  color: white;
  text-decoration: none;
  border-radius: 20px;
  font-size: 0.9rem;
  transition: all 0.3s ease;
}

.social-icon:hover {
  transform: translateY(-2px);
  box-shadow: 0 5px 15px rgba(26, 95, 143, 0.3);
}

.contact-form {
  background: white;
  padding: 2.5rem;
  border-radius: 10px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.contact-form h2 {
  color: #1a5f8f;
  margin-bottom: 2rem;
  font-size: 1.8rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  color: #1a5f8f;
  font-weight: 500;
  margin-bottom: 0.5rem;
  font-size: 0.95rem;
}

.form-group input[type="text"],
.form-group input[type="email"],
.form-group input[type="tel"],
.form-group select,
.form-group textarea {
  width: 100%;
  padding: 10px 15px;
  border: 1px solid #ddd;
  border-radius: 5px;
  font-family: inherit;
  font-size: 0.95rem;
  transition: border-color 0.3s ease;
}

.form-group input[type="text"]:focus,
.form-group input[type="email"]:focus,
.form-group input[type="tel"]:focus,
.form-group select:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #0fbac3;
  box-shadow: 0 0 0 3px rgba(15, 186, 195, 0.1);
}

.form-group textarea {
  resize: vertical;
}

.form-group.checkbox {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  margin-bottom: 2rem;
}

.form-group.checkbox input[type="checkbox"] {
  width: auto;
}

.form-group.checkbox label {
  margin: 0;
  font-weight: normal;
}

.btn-submit {
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  color: white;
  padding: 12px 40px;
  border: none;
  border-radius: 25px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  width: 100%;
}

.btn-submit:hover {
  transform: translateY(-2px);
  box-shadow: 0 5px 15px rgba(26, 95, 143, 0.3);
}

.btn-submit:active {
  transform: translateY(0);
}

.message {
  margin-top: 1.5rem;
  padding: 1rem;
  border-radius: 5px;
  text-align: center;
  font-weight: 500;
}

.message.success {
  background-color: #d4edda;
  color: #155724;
  border: 1px solid #c3e6cb;
}

.message.error {
  background-color: #f8d7da;
  color: #721c24;
  border: 1px solid #f5c6cb;
}

@media (max-width: 1024px) {
  .contact-grid {
    grid-template-columns: 1fr;
  }

  .contact-info {
    order: 2;
  }

  .contact-form {
    order: 1;
  }
}

@media (max-width: 768px) {
  .contact-hero h1 {
    font-size: 2rem;
  }

  .contact-info,
  .contact-form {
    padding: 2rem 1.5rem;
  }
}
</style>
