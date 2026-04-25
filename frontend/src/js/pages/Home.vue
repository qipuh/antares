<template>
  <main class="home">
    <!-- Hero Section -->
    <section class="hero" style="background-image: url('https://images.unsplash.com/photo-1581091226033-d5c48150dbaa?w=1200&auto=format'); background-size: cover; background-position: center;">
      <div class="hero-overlay"></div>
      <div class="container hero-container">
        <div class="hero-content">
          <h1>Consultoría de <span class="hero-highlight">Ingeniería</span> y Gestión Integral</h1>
          <p class="hero-description">Soluciones estratégicas para proyectos mineros, energéticos e infraestructurales.</p>
          <div class="hero-buttons">
            <RouterLink to="/servicios" class="btn btn-primary">Explorar Servicios <i class="fas fa-arrow-right"></i></RouterLink>
            <RouterLink to="/contacto" class="btn btn-outline">Solicitar Consulta</RouterLink>
          </div>
        </div>
      </div>
    </section>

    <!-- Value Proposition Section -->
    <section class="section section-light">
      <div class="container">
        <div class="value-grid">
          <div class="value-item">
            <div class="value-icon">
              <i class="fas fa-chart-line"></i>
            </div>
            <h3>15+ Años de Experiencia</h3>
            <p>Líderes en consultoría de ingeniería y gestión integral en Latinoamérica</p>
          </div>
          <div class="value-item">
            <div class="value-icon">
              <i class="fas fa-users"></i>
            </div>
            <h3>Equipo Especializado</h3>
            <p>50+ profesionales altamente calificados en múltiples disciplinas</p>
          </div>
          <div class="value-item">
            <div class="value-icon">
              <i class="fas fa-trophy"></i>
            </div>
            <h3>100+ Proyectos</h3>
            <p>Exitosas implementaciones en sectores minero, energético e industrial</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Services Overview -->
    <section class="section section-light services-section">
      <div class="container">
        <div class="section-header">
          <h2>Nuestros Servicios Principales</h2>
          <p>Cobertura completa de soluciones integrales</p>
        </div>
        <div class="services-showcase">
          <div class="service-showcase-card" v-for="service in mainServices.slice(0, 4)" :key="service.id">
            <div class="service-number">{{ service.number }}</div>
            <h3>{{ service.title }}</h3>
            <p>{{ service.description }}</p>
            <RouterLink :to="`/servicios#${service.id}`" class="service-link">Ver más <i class="fas fa-arrow-right"></i></RouterLink>
          </div>
        </div>
        <div class="services-cta">
          <p>¿Necesitas más información sobre nuestros servicios?</p>
          <RouterLink to="/servicios" class="btn btn-secondary">Ver todos los servicios <i class="fas fa-arrow-right"></i></RouterLink>
        </div>
      </div>
    </section>

    <!-- How We Work Section -->
    <section class="section section-light">
      <div class="container">
        <div class="section-header">
          <h2>Cómo Trabajamos</h2>
          <p>Proceso integral y transparente</p>
        </div>
        <div class="process-grid">
          <div class="process-step">
            <div class="step-number">01</div>
            <h3>Diagnóstico</h3>
            <p>Evaluamos tu situación actual y necesidades específicas</p>
          </div>
          <div class="process-step">
            <div class="step-number">02</div>
            <h3>Planificación</h3>
            <p>Diseñamos una estrategia personalizada para tu proyecto</p>
          </div>
          <div class="process-step">
            <div class="step-number">03</div>
            <h3>Implementación</h3>
            <p>Ejecutamos con supervisión técnica especializada</p>
          </div>
          <div class="process-step">
            <div class="step-number">04</div>
            <h3>Evaluación</h3>
            <p>Medimos resultados y garantizamos calidad continua</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Why Choose Us Section -->
    <section class="section section-dark">
      <div class="container">
        <div class="section-header">
          <h2>Por Qué Elegir Antares</h2>
          <p>Diferencial competitivo demostrado</p>
        </div>
        <div class="why-grid">
          <div class="why-card">
            <i class="fas fa-shield-alt"></i>
            <h4>Seguridad y Cumplimiento</h4>
            <p>Expertos en normas ISO, HSE y regulaciones internacionales</p>
          </div>
          <div class="why-card">
            <i class="fas fa-headset"></i>
            <h4>Soporte Técnico</h4>
            <p>Equipo disponible en terreno en Perú y LATAM</p>
          </div>
          <div class="why-card">
            <i class="fas fa-cogs"></i>
            <h4>Soluciones Personalizadas</h4>
            <p>Adaptamos nuestros servicios a tus requerimientos específicos</p>
          </div>
          <div class="why-card">
            <i class="fas fa-chart-bar"></i>
            <h4>Resultados Medibles</h4>
            <p>Métricas claras y ROI demostrable en cada proyecto</p>
          </div>
          <div class="why-card">
            <i class="fas fa-handshake"></i>
            <h4>Alianzas Estratégicas</h4>
            <p>Red de partners especializados para máxima cobertura</p>
          </div>
          <div class="why-card">
            <i class="fas fa-star"></i>
            <h4>99.8% Satisfacción</h4>
            <p>Clientes satisfechos en múltiples sectores industriales</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Projects/Results Section -->
    <section class="section section-light">
      <div class="container">
        <div class="section-header">
          <h2>Proyectos Destacados</h2>
          <p>Casos de éxito en diferentes industrias</p>
        </div>
        <div class="projects-grid">
          <div class="project-card">
            <div class="project-image" style="background: linear-gradient(135deg, #c97e3a 0%, #e09d5e 100%);"></div>
            <h3>Exploración Minera</h3>
            <p>Supervisión técnica integral en proyecto greenfield</p>
            <span class="project-tag">Minería</span>
          </div>
          <div class="project-card">
            <div class="project-image" style="background: linear-gradient(135deg, #0b1c2c 0%, #12344d 100%);"></div>
            <h3>Sistema HSE</h3>
            <p>Implementación de gestión de seguridad ISO 45001</p>
            <span class="project-tag">HSE</span>
          </div>
          <div class="project-card">
            <div class="project-image" style="background: linear-gradient(135deg, #1a2a3f 0%, #4a627a 100%);"></div>
            <h3>Gestión Social</h3>
            <p>Relacionamiento comunitario en operaciones mineras</p>
            <span class="project-tag">Sostenibilidad</span>
          </div>
        </div>
      </div>
    </section>

    <!-- Team Section -->
    <section class="section section-light team-section">
      <div class="container">
        <div class="section-header">
          <h2>Nuestro Equipo</h2>
          <p>Profesionales especializados y comprometidos</p>
        </div>
        <div class="team-intro">
          <p>Contamos con más de 50 profesionales altamente calificados con especialización en:</p>
        </div>
        <div class="team-specialties">
          <div class="specialty-tag" v-for="specialty in specialties" :key="specialty">
            <i class="fas fa-check-circle"></i>
            {{ specialty }}
          </div>
        </div>
      </div>
    </section>

    <!-- Testimonials Section -->
    <section class="section section-light">
      <div class="container">
        <div class="section-header">
          <h2>Lo Que Dicen Nuestros Clientes</h2>
          <p>Testimonios de empresas líderes</p>
        </div>
        <div class="testimonials-grid">
          <div class="testimonial-card" v-for="(testimonial, index) in testimonials" :key="index">
            <div class="testimonial-header">
              <div class="stars">
                <i class="fas fa-star" v-for="i in 5" :key="i"></i>
              </div>
            </div>
            <p class="testimonial-text">"{{ testimonial.quote }}"</p>
            <div class="testimonial-author">
              <h4>{{ testimonial.name }}</h4>
              <p>{{ testimonial.role }}</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- FAQ Section -->
    <section class="section section-light faq-section">
      <div class="container">
        <div class="section-header">
          <h2>Preguntas Frecuentes</h2>
          <p>Responde a tus dudas</p>
        </div>
        <div class="faq-grid">
          <div class="faq-item">
            <h4>¿Qué sectores atienden?</h4>
            <p>Minería, energía, hidrocarburos, construcción, industria e infraestructura a nivel nacional e internacional.</p>
          </div>
          <div class="faq-item">
            <h4>¿Cómo es el proceso inicial?</h4>
            <p>Comenzamos con una consulta gratuita para evaluar tus necesidades y proponer soluciones personalizadas.</p>
          </div>
          <div class="faq-item">
            <h4>¿Tienen presencia en LATAM?</h4>
            <p>Sí, tenemos operaciones y proyectos en Perú, Bolivia, Colombia y otros países de Latinoamérica.</p>
          </div>
          <div class="faq-item">
            <h4>¿Qué estándares cumplen?</h4>
            <p>Cumplimos con ISO 45001, ISO 14001, ISO 9001 y regulaciones internacionales de seguridad.</p>
          </div>
        </div>
      </div>
    </section>

    <!-- CTA Final Section -->
    <section class="section section-light">
      <div class="container">
        <div class="final-cta">
          <h2>¿Listo para potenciar tu proyecto?</h2>
          <p>Contáctanos hoy y descubre cómo podemos ayudarte</p>
          <RouterLink to="/contacto" class="btn btn-primary btn-large">Solicitar Consulta Gratuita <i class="fas fa-arrow-right"></i></RouterLink>
        </div>
      </div>
    </section>
  </main>
</template>

<script>
export default {
  name: 'Home',
  data() {
    return {
      mainServices: [
        {
          id: 'ingenieria',
          number: '01',
          title: 'Ingeniería y Consultoría Técnica',
          description: 'Diseño integral, evaluación y gestión de proyectos complejos en sectores minero, energético e infraestructural.'
        },
        {
          id: 'hse',
          number: '02',
          title: 'Seguridad, Salud Ocupacional y Medio Ambiente',
          description: 'Implementación de sistemas de gestión de Seguridad, Salud Ocupacional y Medio Ambiente conforme a normas internacionales.'
        },
        {
          id: 'riesgos',
          number: '03',
          title: 'Gestión de Riesgos y Cumplimiento Normativo',
          description: 'Evaluación de riesgos críticos, matrices IPERC y controles operacionales especializados.'
        },
        {
          id: 'gestion-social',
          number: '04',
          title: 'Gestión Social y Sostenibilidad',
          description: 'Relacionamiento comunitario, gestión de stakeholders y programas de inversión social sostenible.'
        }
      ],
      specialties: [
        'Ingeniería de Proyectos',
        'Gestión de HSE',
        'Evaluación de Riesgos',
        'Auditoría Técnica',
        'Gestión Social',
        'Consultoría Ambiental',
        'Capacitación Especializada',
        'Supervisión de Obras'
      ],
      testimonials: [
        {
          quote: 'Antares ha sido fundamental para mejorar nuestros estándares de seguridad. Su equipo es profesional y comprometido.',
          name: 'Ing. Carlos Mendoza',
          role: 'Gerente General, Empresa Minera'
        },
        {
          quote: 'La supervisión técnica y el apoyo en terreno han sido clave para el éxito de nuestro proyecto.',
          name: 'Dra. María García',
          role: 'Directora de Proyectos, Sector Energético'
        },
        {
          quote: 'Antares entiende nuestras necesidades específicas y ofrece soluciones reales y medibles.',
          name: 'Arq. Roberto Silva',
          role: 'Jefe de Operaciones, Infraestructura'
        }
      ]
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

.home {
  font-family: 'Inter', sans-serif;
  color: #1a2a3f;
  line-height: 1.4;
  scroll-behavior: smooth;
}

.container {
  max-width: 1280px;
  margin: 0 auto;
  padding: 0 32px;
}

.section {
  padding: 100px 0;
  position: relative;
}

.section-light {
  background: #ffffff;
}

.section-dark {
  background: #f5f5f7;
}

.section-header {
  text-align: center;
  margin-bottom: 4rem;
}

.section-header h2 {
  font-size: 2.8rem;
  margin-bottom: 1rem;
  font-weight: 700;
  color: #1a2a3f;
}

.section-header p {
  color: #4a627a;
  font-size: 1.1rem;
}

/* Hero */
.hero {
  height: 80vh;
  min-height: 600px;
  position: relative;
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
  background-attachment: fixed;
  background-position: center;
  background-repeat: no-repeat;
  background-size: cover;
}

.hero-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(135deg, rgba(11, 28, 44, 0.75) 0%, rgba(18, 52, 77, 0.65) 100%);
  z-index: 1;
}

.hero-container {
  position: relative;
  z-index: 2;
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 100%;
}

.hero-content {
  text-align: center;
  max-width: 800px;
  color: white;
}

.hero-content h1 {
  font-size: 4.5rem;
  line-height: 1.2;
  margin-bottom: 1.5rem;
  font-weight: 700;
  letter-spacing: -0.02em;
}

.hero-highlight {
  color: #e09d5e;
  display: block;
}

.hero-description {
  font-size: 1.4rem;
  color: rgba(255, 255, 255, 0.9);
  margin: 1.5rem 0 2.5rem;
  font-weight: 400;
  line-height: 1.6;
}

.hero-buttons {
  display: flex;
  gap: 1.5rem;
  margin-top: 2rem;
  flex-wrap: wrap;
  justify-content: center;
}

/* Buttons */
.btn {
  display: inline-block;
  padding: 14px 32px;
  border-radius: 40px;
  font-weight: 600;
  text-decoration: none;
  transition: all 0.3s ease;
  font-size: 1rem;
  cursor: pointer;
  border: none;
}

.btn-primary {
  background: linear-gradient(95deg, #c97e3a, #e09d5e);
  color: white;
  box-shadow: 0 8px 18px rgba(201, 126, 58, 0.35);
}

.btn-primary:hover {
  transform: translateY(-3px);
  box-shadow: 0 14px 28px rgba(201, 126, 58, 0.45);
  background: linear-gradient(95deg, #b56b2c, #d48c4a);
}

.btn-outline {
  border: 2px solid rgba(255, 255, 255, 0.8);
  background: transparent;
  color: white;
}

.btn-outline:hover {
  background: rgba(255, 255, 255, 0.15);
  transform: translateY(-3px);
  border-color: white;
}

.btn-secondary {
  background: white;
  color: #c97e3a;
  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.1);
}

.btn-secondary:hover {
  background: #f5f5f5;
  transform: translateY(-3px);
}

.btn-large {
  padding: 16px 48px;
  font-size: 1.05rem;
}

/* Value Proposition */
.value-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 3rem;
}

.value-item {
  text-align: center;
}

.value-icon {
  font-size: 3.5rem;
  color: #c97e3a;
  margin-bottom: 1.5rem;
}

.value-item h3 {
  font-size: 1.5rem;
  margin-bottom: 1rem;
  color: #1a2a3f;
}

.value-item p {
  color: #4a627a;
  font-size: 1rem;
}

/* Services Section */
.services-section {
  background: linear-gradient(180deg, #f9f9f9 0%, #ffffff 100%) !important;
  padding: 120px 0 80px;
}

.services-section .service-showcase-card {
  background: white;
  border: 1px solid #e8e8e8;
}

.services-section .service-showcase-card h3,
.services-section .service-showcase-card p {
  color: #1a2a3f;
}

.services-section .service-showcase-card:hover {
  background: white;
  border-color: #c97e3a;
  box-shadow: 0 15px 40px rgba(201, 126, 58, 0.2);
}

.services-section .section-header h2 {
  background: linear-gradient(135deg, #1e3c4c, #c97e3a);
  background-clip: text;
  -webkit-background-clip: text;
  color: transparent;
}

/* Services Showcase */
.services-showcase {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
  gap: 2rem;
  margin-bottom: 3rem;
}

.service-showcase-card {
  background: white;
  padding: 2.5rem;
  border-radius: 16px;
  border: 1px solid #e8e8e8;
  transition: all 0.3s ease;
}

.service-showcase-card:hover {
  background: white;
  transform: translateY(-5px);
  border-color: #c97e3a;
  box-shadow: 0 15px 40px rgba(201, 126, 58, 0.2);
}

.service-number {
  font-size: 2.2rem;
  font-weight: 800;
  color: #c97e3a;
  margin-bottom: 1rem;
}

.service-showcase-card h3 {
  color: #1a2a3f;
  font-size: 1.3rem;
  margin-bottom: 1rem;
}

.service-showcase-card p {
  color: #4a627a;
  font-size: 0.95rem;
  line-height: 1.6;
  margin-bottom: 1.5rem;
}

.service-link {
  color: #e09d5e;
  text-decoration: none;
  font-weight: 600;
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  transition: all 0.3s ease;
}

.service-link:hover {
  gap: 1rem;
}

.services-cta {
  text-align: center;
  padding: 2rem;
  background: rgba(201, 126, 58, 0.08);
  border-radius: 16px;
  border: 1px solid rgba(201, 126, 58, 0.15);
}

.services-cta p {
  color: #4a627a;
  margin-bottom: 1.5rem;
  font-size: 1.1rem;
}

/* Process */
.process-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
  gap: 2.5rem;
}

.process-step {
  background: white;
  padding: 2.5rem;
  border-radius: 16px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
  text-align: center;
  transition: all 0.3s ease;
}

.process-step:hover {
  transform: translateY(-8px);
  box-shadow: 0 20px 40px rgba(201, 126, 58, 0.15);
}

.step-number {
  font-size: 3rem;
  font-weight: 800;
  color: #c97e3a;
  margin-bottom: 1rem;
}

.process-step h3 {
  font-size: 1.3rem;
  color: #1a2a3f;
  margin-bottom: 1rem;
}

.process-step p {
  color: #4a627a;
  font-size: 0.95rem;
}

/* Why Us Grid */
.why-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 2rem;
}

.why-card {
  background: white;
  padding: 2rem;
  border-radius: 16px;
  text-align: center;
  transition: all 0.3s ease;
  border: 1px solid #f0f0f0;
}

.why-card:hover {
  background: #f9f9f9;
  transform: translateY(-5px);
}

.why-card i {
  font-size: 2.5rem;
  color: #c97e3a;
  margin-bottom: 1rem;
  display: block;
}

.why-card h4 {
  font-size: 1.2rem;
  color: #1a2a3f;
  margin-bottom: 0.75rem;
}

.why-card p {
  color: #4a627a;
  font-size: 0.95rem;
}

/* Projects */
.projects-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2rem;
}

.project-card {
  background: white;
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
  transition: all 0.3s ease;
}

.project-card:hover {
  transform: translateY(-8px);
  box-shadow: 0 20px 40px rgba(201, 126, 58, 0.15);
}

.project-image {
  height: 200px;
  width: 100%;
}

.project-card h3 {
  font-size: 1.3rem;
  color: #1a2a3f;
  padding: 1.5rem 1.5rem 0.5rem;
}

.project-card p {
  color: #4a627a;
  font-size: 0.95rem;
  padding: 0 1.5rem 1rem;
}

.project-tag {
  display: inline-block;
  background: #c97e3a;
  color: white;
  padding: 0.5rem 1rem;
  border-radius: 20px;
  font-size: 0.85rem;
  margin: 0 1.5rem 1.5rem;
  font-weight: 600;
}

/* Team Section */
.team-section {
  background: #f5f5f7;
}

.team-section .section-header h2 {
  color: #1a2a3f;
}

.team-section .section-header p {
  color: #4a627a;
}

/* Team */
.team-intro {
  text-align: center;
  margin-bottom: 2.5rem;
}

.team-intro p {
  color: #4a627a;
  font-size: 1.1rem;
}

.team-specialties {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.5rem;
}

.specialty-tag {
  background: rgba(201, 126, 58, 0.12);
  color: #1a2a3f;
  padding: 1rem 1.5rem;
  border-radius: 12px;
  border: 1px solid rgba(201, 126, 58, 0.25);
  display: flex;
  align-items: center;
  gap: 0.75rem;
  font-size: 0.95rem;
  font-weight: 600;
  transition: all 0.3s ease;
}

.specialty-tag:hover {
  background: rgba(201, 126, 58, 0.2);
  border-color: rgba(201, 126, 58, 0.5);
}

.specialty-tag i {
  color: #c97e3a;
}

/* Testimonials */
.testimonials-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2rem;
}

.testimonial-card {
  background: white;
  padding: 2rem;
  border-radius: 16px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
  transition: all 0.3s ease;
}

.testimonial-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 15px 35px rgba(201, 126, 58, 0.15);
}

.stars {
  display: flex;
  gap: 0.25rem;
  margin-bottom: 1rem;
}

.stars i {
  color: #c97e3a;
  font-size: 1.1rem;
}

.testimonial-text {
  color: #4a627a;
  font-size: 1rem;
  line-height: 1.7;
  margin-bottom: 1.5rem;
  font-style: italic;
}

.testimonial-author h4 {
  color: #1a2a3f;
  font-size: 1rem;
  margin-bottom: 0.25rem;
}

.testimonial-author p {
  color: #c97e3a;
  font-size: 0.85rem;
}

/* FAQ Section */
.faq-section {
  background: #f5f5f7;
}

.faq-section .section-header h2 {
  color: #1a2a3f;
}

.faq-section .section-header p {
  color: #4a627a;
}

/* FAQ */
.faq-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2rem;
}

.faq-item {
  background: rgba(201, 126, 58, 0.08);
  padding: 2rem;
  border-radius: 16px;
  border: 1px solid rgba(201, 126, 58, 0.15);
  transition: all 0.3s ease;
}

.faq-item:hover {
  background: rgba(201, 126, 58, 0.12);
  border-color: rgba(201, 126, 58, 0.25);
}

.faq-item h4 {
  color: #1a2a3f;
  font-size: 1.1rem;
  margin-bottom: 1rem;
}

.faq-item p {
  color: #4a627a;
  font-size: 0.95rem;
  line-height: 1.6;
}

/* Final CTA */
.final-cta {
  background: linear-gradient(135deg, #0b1c2c 0%, #12344d 100%);
  border-radius: 20px;
  padding: 4rem;
  text-align: center;
  color: white;
  max-width: 900px;
  margin: 0 auto;
}

.final-cta h2 {
  font-size: 2.5rem;
  margin-bottom: 1rem;
  color: white;
}

.final-cta p {
  font-size: 1.2rem;
  color: rgba(255, 255, 255, 0.9);
  margin-bottom: 2.5rem;
}

/* Responsive */
@media (max-width: 1024px) {
  .hero-content h1 {
    font-size: 3.5rem;
  }

  .hero-description {
    font-size: 1.2rem;
  }
}

@media (max-width: 768px) {
  .container {
    padding: 0 24px;
  }

  .section {
    padding: 60px 0;
  }

  .hero {
    height: 70vh;
    min-height: 500px;
  }

  .hero-content h1 {
    font-size: 2.5rem;
  }

  .hero-description {
    font-size: 1.1rem;
  }

  .hero-buttons {
    flex-direction: column;
    gap: 1rem;
  }

  .btn {
    width: 100%;
    text-align: center;
  }

  .section-header h2 {
    font-size: 2rem;
  }

  .final-cta {
    padding: 2.5rem;
  }

  .final-cta h2 {
    font-size: 1.8rem;
  }
}

@media (max-width: 480px) {
  .container {
    padding: 0 16px;
  }

  .hero {
    height: 60vh;
    min-height: 400px;
  }

  .hero-content h1 {
    font-size: 1.8rem;
  }

  .hero-description {
    font-size: 1rem;
  }

  .value-grid {
    gap: 2rem;
  }

  .services-showcase {
    grid-template-columns: 1fr;
  }

  .process-grid {
    grid-template-columns: 1fr;
  }

  .why-grid {
    grid-template-columns: 1fr;
    gap: 1.5rem;
  }

  .projects-grid {
    grid-template-columns: 1fr;
  }

  .team-specialties {
    grid-template-columns: 1fr;
  }

  .testimonials-grid {
    grid-template-columns: 1fr;
  }

  .faq-grid {
    grid-template-columns: 1fr;
  }
}
</style>
