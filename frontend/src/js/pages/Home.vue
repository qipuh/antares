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

    <!-- Servicios -->
    <section class="section section-light" id="servicios">
      <div class="container">
        <div class="section-title">
          <h2>Nuestros Servicios</h2>
          <p>Experiencia en soluciones integrales de ingeniería, HSE y gestión social.</p>
        </div>
        <div class="services-grid">
          <div class="service-card" v-for="service in mainServices.slice(0, 4)" :key="service.id">
            <div class="card-number">{{ service.number }}</div>
            <h3>{{ service.title }}</h3>
            <p>{{ service.description }}</p>
            <RouterLink :to="`/servicios#${service.id}`" class="service-link">Conocer más <i class="fas fa-arrow-right"></i></RouterLink>
          </div>
        </div>
      </div>
    </section>

    <!-- Stats -->
    <section class="section section-dark">
      <div class="container">
        <div class="stats-grid">
          <div class="stat-item">
            <h3>15+</h3>
            <p>AÑOS DE EXPERIENCIA</p>
          </div>
          <div class="stat-item">
            <h3>100+</h3>
            <p>PROYECTOS COMPLETADOS</p>
          </div>
          <div class="stat-item">
            <h3>50+</h3>
            <p>PROFESIONALES ESPECIALIZADOS</p>
          </div>
          <div class="stat-item">
            <h3>99.8%</h3>
            <p>TASA DE SATISFACCIÓN</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Por qué Antares -->
    <section class="section section-light" id="nosotros">
      <div class="container">
        <div class="section-title">
          <h2>Por Qué Antares Resources</h2>
          <p>Nuestro diferencial competitivo</p>
        </div>
        <div class="features-grid">
          <div class="feature">
            <i class="fas fa-chart-line"></i>
            <h4>Expertise Comprobada</h4>
            <p>Equipo multidisciplinario con experiencia en proyectos de alto impacto.</p>
          </div>
          <div class="feature">
            <i class="fas fa-gavel"></i>
            <h4>Cumplimiento Normativo</h4>
            <p>Aseguramos la eficacia de nuestros productos y servicios.</p>
          </div>
          <div class="feature">
            <i class="fas fa-chart-simple"></i>
            <h4>Resultados Medibles</h4>
            <p>Enfoque basado en datos con métricas claras de desempeño y ROI.</p>
          </div>
          <div class="feature">
            <i class="fas fa-handshake"></i>
            <h4>Relaciones a Largo Plazo</h4>
            <p>Partnerships estratégicos con clientes que valoran la excelencia operacional.</p>
          </div>
        </div>
      </div>
    </section>

    <!-- CTA final -->
    <section class="section" style="padding-bottom: 40px;">
      <div class="container">
        <div class="cta-section">
          <h3>Inicia tu Proyecto Hoy</h3>
          <p>Cuéntanos sobre tu necesidad y conoce cómo podemos ayudarte.</p>
          <RouterLink to="/contacto" class="btn btn-primary btn-cta">Contactar Ahora <i class="fas fa-comment"></i></RouterLink>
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
          title: 'Sistemas de HSE',
          description: 'Implementación de sistemas de gestión de Seguridad, Salud Ocupacional y Medio Ambiente conforme a normas internacionales.'
        },
        {
          id: 'riesgos',
          number: '03',
          title: 'Gestión de Riesgos',
          description: 'Evaluación de riesgos críticos, matrices IPERC y controles operacionales especializados.'
        },
        {
          id: 'gestion-social',
          number: '04',
          title: 'Gestión Social y Sostenibilidad',
          description: 'Relacionamiento comunitario, mapeo de clima social y programas de inversión social sostenible.'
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

.gradient-bg {
  background: linear-gradient(135deg, #0b1c2c 0%, #12344d 100%);
  color: white;
  position: relative;
  z-index: 1;
}

.container {
  max-width: 1280px;
  margin: 0 auto;
  padding: 0 32px;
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

h1, h2, h3 {
  font-weight: 600;
  letter-spacing: -0.02em;
}

h2 {
  font-size: 2.5rem;
  margin-bottom: 1rem;
}

.section-title {
  text-align: center;
  margin-bottom: 3rem;
}

.section-title h2 {
  background: linear-gradient(135deg, #1e3c4c, #c97e3a);
  background-clip: text;
  -webkit-background-clip: text;
  color: transparent;
}

.section-title p {
  color: #4a627a;
  font-size: 1.1rem;
  max-width: 650px;
  margin: 0.5rem auto 0;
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

.btn-cta {
  background: white;
  color: #1a2a3f;
  box-shadow: 0 8px 18px rgba(0, 0, 0, 0.2);
}

.btn-cta:hover {
  background: #f5f5f5;
}

/* Services */
.services-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
  gap: 2rem;
  margin-top: 2rem;
}

.service-card {
  background: white;
  padding: 2rem 1.5rem;
  border-radius: 28px;
  box-shadow: 0 15px 35px -12px rgba(0, 0, 0, 0.08);
  transition: all 0.35s ease;
  border: 1px solid rgba(0, 0, 0, 0.02);
  position: relative;
  z-index: 1;
}

.service-card:hover {
  transform: translateY(-10px);
  box-shadow: 0 28px 40px -15px rgba(0, 0, 0, 0.2);
  border-color: rgba(201, 126, 58, 0.3);
}

.card-number {
  font-size: 2.8rem;
  font-weight: 800;
  color: rgba(201, 126, 58, 0.25);
  line-height: 1;
  margin-bottom: 1rem;
}

.service-card h3 {
  margin: 0.5rem 0 1rem;
  font-size: 1.5rem;
}

.service-card p {
  color: #4a627a;
  font-size: 0.95rem;
}

.service-link {
  display: inline-block;
  margin-top: 1.2rem;
  color: #c97e3a;
  font-weight: 600;
  text-decoration: none;
  transition: 0.2s;
}

.service-link i {
  transition: transform 0.2s;
  margin-left: 0.5rem;
}

.service-link:hover i {
  transform: translateX(5px);
}

/* Stats */
.stats-grid {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  gap: 2rem;
  text-align: center;
  background: linear-gradient(115deg, #11212e, #0b1a24);
  border-radius: 60px;
  padding: 3rem 2rem;
  margin-top: 1rem;
  box-shadow: 0 20px 35px -10px rgba(0, 0, 0, 0.2);
}

.stat-item h3 {
  font-size: 2.6rem;
  color: #e09d5e;
  margin-bottom: 0.25rem;
}

.stat-item p {
  color: #cddfe7;
  font-weight: 500;
}

/* Features */
.features-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
  gap: 2rem;
  margin-top: 2rem;
}

.feature {
  background: white;
  border-radius: 32px;
  padding: 1.8rem;
  box-shadow: 0 10px 25px -10px rgba(0, 0, 0, 0.05);
  transition: all 0.3s;
}

.feature i {
  font-size: 2.2rem;
  color: #c97e3a;
  margin-bottom: 1rem;
}

.feature h4 {
  font-size: 1.4rem;
  margin-bottom: 0.75rem;
  color: #1a2a3f;
}

.feature p {
  color: #4a627a;
  font-size: 0.95rem;
}

/* CTA */
.cta-section {
  background: linear-gradient(105deg, #0f2c3b, #1b434f);
  border-radius: 40px;
  padding: 4rem 3rem;
  text-align: center;
  color: white;
}

.cta-section h3 {
  font-size: 2rem;
  margin-bottom: 0.75rem;
}

.cta-section p {
  font-size: 1.1rem;
  max-width: 550px;
  margin: 0 auto;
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

  .stats-grid {
    flex-direction: column;
    gap: 1.5rem;
  }

  .section {
    padding: 60px 0;
  }

  .section-title h2 {
    font-size: 2rem;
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

  .btn {
    padding: 12px 24px;
    font-size: 0.9rem;
  }
}
</style>
