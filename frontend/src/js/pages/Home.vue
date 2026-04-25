<template>
  <main class="home">
    <!-- Hero Section -->
    <section class="hero gradient-bg">
      <div class="container">
        <div class="hero-grid">
          <div class="hero-content">
            <h1>Consultoría de <span class="hero-highlight">Ingeniería</span> y Gestión Integral</h1>
            <p class="hero-description">Soluciones estratégicas para proyectos mineros, energéticos e infraestructurales.</p>
            <div class="hero-buttons">
              <RouterLink to="/servicios" class="btn btn-primary">Explorar Servicios <i class="fas fa-arrow-right"></i></RouterLink>
              <RouterLink to="/contacto" class="btn btn-outline">Solicitar Consulta</RouterLink>
            </div>
          </div>
          <div class="hero-image">
            <img src="https://images.unsplash.com/photo-1581091226033-d5c48150dbaa?w=600&auto=format" alt="equipo de ingenieros en terreno" style="object-fit: cover;">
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
  padding: 100px 0 120px;
  position: relative;
  overflow: hidden;
}

.hero-grid {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 3rem;
  flex-wrap: wrap;
}

.hero-content {
  flex: 1.2;
}

.hero-content h1 {
  font-size: 3.5rem;
  line-height: 1.2;
  margin-bottom: 1rem;
}

.hero-highlight {
  color: #e09d5e;
}

.hero-description {
  font-size: 1.2rem;
  color: rgba(255, 255, 255, 0.85);
  margin: 1rem 0 1.5rem;
}

.hero-buttons {
  display: flex;
  gap: 1rem;
  margin-top: 2rem;
  flex-wrap: wrap;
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
}

.btn-primary:hover {
  transform: translateY(-3px);
  box-shadow: 0 14px 26px rgba(201, 126, 58, 0.35);
  background: linear-gradient(95deg, #b56b2c, #d48c4a);
}

.btn-outline {
  border: 1.5px solid #c97e3a;
  background: transparent;
  color: #c97e3a;
}

.btn-outline:hover {
  background: rgba(201, 126, 58, 0.08);
  transform: translateY(-2px);
}

.btn-cta {
  background: white;
  color: #1a2a3f;
  box-shadow: none;
}

.btn-cta:hover {
  background: #f5f5f5;
}

.hero-image {
  flex: 0.9;
  background: radial-gradient(circle at 30% 20%, rgba(201, 126, 58, 0.15), transparent);
  border-radius: 40px;
  padding: 10px;
}

.hero-image img {
  width: 100%;
  border-radius: 32px;
  box-shadow: 0 25px 40px -12px rgba(0, 0, 0, 0.3);
  transition: transform 0.4s ease;
}

.hero-image img:hover {
  transform: scale(1.01);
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
@media (max-width: 900px) {
  .container {
    padding: 0 24px;
  }

  .hero-content h1 {
    font-size: 2.5rem;
  }

  .stats-grid {
    flex-direction: column;
    gap: 1.5rem;
  }

  .section {
    padding: 60px 0;
  }
}

@media (max-width: 768px) {
  .hero-content h1 {
    font-size: 2rem;
  }

  .hero-image {
    display: none;
  }

  .hero-grid {
    flex-direction: column;
  }

  .hero-content {
    flex: 1;
  }
}
</style>
