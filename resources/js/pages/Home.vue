<template>
  <main class="home">
    <!-- Hero Section -->
    <section class="hero">
      <div class="hero-content">
        <div class="hero-text">
          <h1>ANTARES RESOURCES</h1>
          <p class="subtitle">Ingenieros Consultores</p>
          <p class="description">Especialistas en servicios de ingeniería, HSE y gestión social para proyectos de prospección, exploración y operaciones mineras.</p>
          <div class="hero-buttons">
            <RouterLink to="/servicios" class="btn btn-primary">Nuestros Servicios</RouterLink>
            <RouterLink to="/contacto" class="btn btn-secondary">Contáctanos</RouterLink>
          </div>
        </div>
        <div class="hero-visual">
          <div class="logo-large">A</div>
        </div>
      </div>
    </section>

    <!-- Services Preview Section -->
    <section class="services-preview">
      <div class="container">
        <h2>Nuestros Servicios Principales</h2>
        <div class="services-grid">
          <div class="service-card" v-for="service in mainServices" :key="service.id">
            <div class="service-icon">{{ service.icon }}</div>
            <h3>{{ service.title }}</h3>
            <p>{{ service.description }}</p>
            <RouterLink :to="`/servicios#${service.id}`" class="link">Ver más →</RouterLink>
          </div>
        </div>
      </div>
    </section>

    <!-- Why Choose Us Section -->
    <section class="why-choose">
      <div class="container">
        <h2>Por Qué Elegirnos</h2>
        <div class="features-grid">
          <div class="feature" v-for="feature in features" :key="feature.id">
            <div class="feature-number">{{ feature.number }}</div>
            <h3>{{ feature.title }}</h3>
            <p>{{ feature.description }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- CTA Section -->
    <section class="cta-section">
      <div class="container">
        <h2>¿Necesitas Servicios de Ingeniería y Consultoría?</h2>
        <p>Contáctanos hoy para discutir tu proyecto</p>
        <RouterLink to="/contacto" class="btn btn-large">Solicitar Cotización</RouterLink>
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
          icon: '🏗️',
          title: 'Ingeniería y Consultoría Técnica',
          description: 'Diseño, desarrollo, evaluación y gestión de proyectos en sectores minero, energético e infraestructura.'
        },
        {
          id: 'hse',
          icon: '🛡️',
          title: 'Seguridad, Salud y Ambiente',
          description: 'Sistemas de gestión de HSE, auditorías, cumplimiento normativo y supervisión técnica especializada.'
        },
        {
          id: 'gestion',
          icon: '👥',
          title: 'Gestión Social',
          description: 'Gestión de riesgos sociales, relacionamiento comunitario y sostenibilidad en proyectos.'
        },
        {
          id: 'operaciones',
          icon: '⚙️',
          title: 'Operaciones Especiales',
          description: 'Asesoría en prospección minera, exploración, perforación y operaciones de paradas de planta.'
        }
      ],
      features: [
        {
          id: 1,
          number: '15+',
          title: 'Años de Experiencia',
          description: 'Trayectoria comprobada en proyectos mineros y energéticos en Perú y Latinoamérica.'
        },
        {
          id: 2,
          number: '100+',
          title: 'Proyectos Exitosos',
          description: 'Hemos completado exitosamente más de 100 proyectos para clientes nacionales e internacionales.'
        },
        {
          id: 3,
          number: '50+',
          title: 'Profesionales Calificados',
          description: 'Equipo multidisciplinario con especialización en ingeniería, HSE y gestión social.'
        },
        {
          id: 4,
          number: '24/7',
          title: 'Soporte Técnico',
          description: 'Disponibilidad permanente para supervisión técnica y soporte en operaciones críticas.'
        }
      ]
    }
  }
}
</script>

<style scoped>
.home {
  flex: 1;
}

.hero {
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  color: white;
  padding: 80px 20px;
  text-align: center;
}

.hero-content {
  max-width: 1200px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 3rem;
  align-items: center;
}

.hero-text {
  text-align: left;
}

.hero-text h1 {
  font-size: 3.5rem;
  margin-bottom: 0.5rem;
  font-weight: bold;
  letter-spacing: 2px;
}

.subtitle {
  font-size: 1.3rem;
  margin-bottom: 1.5rem;
  opacity: 0.9;
  letter-spacing: 1px;
}

.description {
  font-size: 1.1rem;
  margin-bottom: 2rem;
  line-height: 1.7;
  opacity: 0.95;
}

.hero-buttons {
  display: flex;
  gap: 1rem;
  flex-wrap: wrap;
}

.hero-visual {
  display: none;
}

@media (min-width: 768px) {
  .hero-visual {
    display: flex;
    justify-content: center;
    align-items: center;
  }
}

.logo-large {
  width: 200px;
  height: 200px;
  background: rgba(255, 255, 255, 0.1);
  border-radius: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 6rem;
  font-weight: bold;
  color: white;
  border: 3px solid rgba(255, 255, 255, 0.3);
}

.btn {
  display: inline-block;
  padding: 12px 30px;
  border-radius: 25px;
  text-decoration: none;
  font-weight: 600;
  transition: all 0.3s ease;
  text-align: center;
}

.btn-primary {
  background-color: white;
  color: #1a5f8f;
}

.btn-primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
}

.btn-secondary {
  border: 2px solid white;
  color: white;
  background: transparent;
}

.btn-secondary:hover {
  background-color: white;
  color: #1a5f8f;
}

.services-preview {
  padding: 60px 20px;
  background-color: #f9f9f9;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
}

.services-preview h2 {
  font-size: 2.5rem;
  text-align: center;
  margin-bottom: 3rem;
  color: #1a5f8f;
}

.services-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 2rem;
}

.service-card {
  background: white;
  padding: 2rem;
  border-radius: 10px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  transition: all 0.3s ease;
  border-top: 4px solid #0fbac3;
}

.service-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 5px 20px rgba(0, 0, 0, 0.15);
}

.service-icon {
  font-size: 2.5rem;
  margin-bottom: 1rem;
}

.service-card h3 {
  color: #1a5f8f;
  margin-bottom: 1rem;
  font-size: 1.2rem;
}

.service-card p {
  color: #666;
  margin-bottom: 1rem;
  font-size: 0.95rem;
  line-height: 1.6;
}

.link {
  color: #0fbac3;
  text-decoration: none;
  font-weight: 600;
  transition: color 0.3s ease;
}

.link:hover {
  color: #1a5f8f;
}

.why-choose {
  padding: 60px 20px;
  background-color: white;
}

.why-choose h2 {
  font-size: 2.5rem;
  text-align: center;
  margin-bottom: 3rem;
  color: #1a5f8f;
}

.features-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 2rem;
}

.feature {
  text-align: center;
  padding: 2rem;
}

.feature-number {
  font-size: 2.5rem;
  font-weight: bold;
  color: #0fbac3;
  margin-bottom: 0.5rem;
}

.feature h3 {
  color: #1a5f8f;
  margin-bottom: 0.5rem;
  font-size: 1.2rem;
}

.feature p {
  color: #666;
  font-size: 0.95rem;
  line-height: 1.6;
}

.cta-section {
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  color: white;
  padding: 60px 20px;
  text-align: center;
}

.cta-section h2 {
  font-size: 2rem;
  margin-bottom: 1rem;
}

.cta-section p {
  font-size: 1.1rem;
  margin-bottom: 2rem;
  opacity: 0.95;
}

.btn-large {
  background-color: white;
  color: #1a5f8f;
  padding: 15px 40px;
  font-size: 1.1rem;
}

@media (max-width: 768px) {
  .hero-content {
    grid-template-columns: 1fr;
  }

  .hero-text h1 {
    font-size: 2rem;
  }

  .services-preview h2,
  .why-choose h2 {
    font-size: 1.8rem;
  }

  .cta-section h2 {
    font-size: 1.5rem;
  }
}
</style>
