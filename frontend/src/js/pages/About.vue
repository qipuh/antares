<template>
  <main class="about">
    <!-- Hero Section -->
    <section class="hero gradient-bg">
      <div class="container">
        <h1>Sobre Nosotros</h1>
        <p>Consultoría especializada en soluciones estratégicas de ingeniería y gestión integral</p>
      </div>
    </section>

    <!-- Intro Section -->
    <section class="section section-light">
      <div class="container">
        <div class="intro-wrapper">
          <div class="intro-text">
            <h2>Antares Resources</h2>
            <p>Somos una firma consultora especializada en servicios de ingeniería, supervisión, auditoría y gerenciamiento de proyectos complejos a nivel nacional e internacional.</p>
            <p>Con énfasis en Seguridad, Salud Ocupacional y Medio Ambiente (HSE), gestión social y sostenibilidad, nos posicionamos como referentes en los sectores minero, energético e industrial.</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Mission & Vision -->
    <section class="section section-dark">
      <div class="container">
        <div class="mv-wrapper">
          <div class="mv-card">
            <h3>Misión</h3>
            <p>Proveer soluciones integrales de consultoría de alta calidad, contribuyendo a la productividad, seguridad y sostenibilidad de nuestros clientes en proyectos estratégicos.</p>
          </div>
          <div class="mv-card">
            <h3>Visión</h3>
            <p>Ser la firma consultora líder en servicios de ingeniería y HSE en Perú y Latinoamérica, reconocida por excelencia, innovación y compromiso con la seguridad.</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Values -->
    <section class="section section-light">
      <div class="container">
        <div class="section-title">
          <h2>Nuestros Valores</h2>
          <p>Principios que guían nuestras acciones</p>
        </div>
        <div class="values-grid">
          <div class="value-card" v-for="value in values" :key="value.id">
            <i :class="`fas ${value.icon}`"></i>
            <h4>{{ value.title }}</h4>
            <p>{{ value.description }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Team -->
    <section class="section section-dark">
      <div class="container">
        <div class="section-title">
          <h2>Nuestro Equipo</h2>
          <p>Profesionales especializados y comprometidos</p>
        </div>
        <div class="team-content">
          <p class="team-intro">Contamos con más de 50 profesionales altamente calificados con especialización en:</p>
          <div class="specialties-grid">
            <div class="specialty-item" v-for="specialty in specialties" :key="specialty">
              <i class="fas fa-check-circle"></i>
              {{ specialty }}
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Experience -->
    <section class="section section-light">
      <div class="container">
        <div class="section-title">
          <h2>Experiencia y Trayectoria</h2>
          <p>Más de 15 años sirviendo a la industria</p>
        </div>
        <div class="experience-grid">
          <div class="exp-card" v-for="item in experience" :key="item.id">
            <h4>{{ item.title }}</h4>
            <p>{{ item.content }}</p>
          </div>
        </div>
      </div>
    </section>
  </main>
</template>

<script>
export default {
  name: 'About',
  data() {
    return {
      values: [
        {
          id: 1,
          icon: 'fa-star',
          title: 'Excelencia',
          description: 'Comprometidos con la máxima calidad en todos nuestros servicios y entregas.'
        },
        {
          id: 2,
          icon: 'fa-handshake',
          title: 'Integridad',
          description: 'Actuamos con honestidad, transparencia y responsabilidad en todas nuestras acciones.'
        },
        {
          id: 3,
          icon: 'fa-shield-alt',
          title: 'Seguridad',
          description: 'La seguridad es nuestra prioridad absoluta en colaboradores y clientes.'
        },
        {
          id: 4,
          icon: 'fa-leaf',
          title: 'Sostenibilidad',
          description: 'Promovemos prácticas ambientales y sociales responsables en proyectos.'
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
      experience: [
        {
          id: 1,
          title: '100+ Proyectos Completados',
          content: 'Experiencia exitosa en proyectos mineros, energéticos e infraestructurales.'
        },
        {
          id: 2,
          title: 'Presencia Internacional',
          content: 'Operaciones y proyectos en Perú, Bolivia, Colombia y otros países de Latinoamérica.'
        },
        {
          id: 3,
          title: 'Certificaciones Internacionales',
          content: 'Cumplimiento de normas ISO, OHSAS y estándares internacionales de calidad.'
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

.about {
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

.section-title {
  text-align: center;
  margin-bottom: 3rem;
}

.section-title h2 {
  font-size: 2.5rem;
  margin-bottom: 1rem;
  background: linear-gradient(135deg, #1e3c4c, #c97e3a);
  background-clip: text;
  -webkit-background-clip: text;
  color: transparent;
}

.section-title p {
  color: #4a627a;
  font-size: 1.1rem;
}

/* Intro */
.intro-wrapper {
  max-width: 800px;
  margin: 0 auto;
}

.intro-text h2 {
  font-size: 2.5rem;
  font-weight: 600;
  margin-bottom: 1.5rem;
  color: #1a2a3f;
}

.intro-text p {
  font-size: 1.05rem;
  color: #4a627a;
  line-height: 1.8;
  margin-bottom: 1.5rem;
}

/* Mission & Vision */
.mv-wrapper {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 3rem;
}

.mv-card {
  background: white;
  padding: 3rem;
  border-radius: 32px;
  box-shadow: 0 15px 35px -12px rgba(0, 0, 0, 0.08);
}

.mv-card h3 {
  font-size: 1.8rem;
  font-weight: 600;
  color: #1a2a3f;
  margin-bottom: 1.5rem;
}

.mv-card p {
  font-size: 1rem;
  color: #4a627a;
  line-height: 1.8;
}

/* Values */
.values-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
  gap: 2rem;
}

.value-card {
  background: white;
  border-radius: 32px;
  padding: 1.8rem;
  box-shadow: 0 10px 25px -10px rgba(0, 0, 0, 0.05);
  transition: all 0.3s;
  text-align: center;
}

.value-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 15px 35px -10px rgba(201, 126, 58, 0.15);
}

.value-card i {
  font-size: 2.2rem;
  color: #c97e3a;
  margin-bottom: 1rem;
}

.value-card h4 {
  font-size: 1.3rem;
  font-weight: 600;
  color: #1a2a3f;
  margin-bottom: 0.75rem;
}

.value-card p {
  color: #4a627a;
  font-size: 0.95rem;
}

/* Team */
.team-content {
  max-width: 1000px;
  margin: 0 auto;
}

.team-intro {
  font-size: 1.05rem;
  color: #1a2a3f;
  margin-bottom: 2.5rem;
  text-align: center;
}

.specialties-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 2rem;
}

.specialty-item {
  background: white;
  padding: 1.5rem;
  border-radius: 32px;
  display: flex;
  align-items: center;
  gap: 1rem;
  font-size: 0.95rem;
  color: #4a627a;
  box-shadow: 0 10px 25px -10px rgba(0, 0, 0, 0.05);
}

.specialty-item i {
  font-size: 1.5rem;
  color: #c97e3a;
  flex-shrink: 0;
}

/* Experience */
.experience-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2.5rem;
}

.exp-card {
  background: white;
  padding: 3rem;
  border-radius: 32px;
  box-shadow: 0 15px 35px -12px rgba(0, 0, 0, 0.08);
  transition: all 0.3s;
}

.exp-card:hover {
  transform: translateY(-8px);
  box-shadow: 0 25px 45px -12px rgba(201, 126, 58, 0.2);
}

.exp-card h4 {
  font-size: 1.3rem;
  font-weight: 600;
  color: #1a2a3f;
  margin-bottom: 1rem;
}

.exp-card p {
  font-size: 0.95rem;
  color: #4a627a;
  line-height: 1.7;
}

@media (max-width: 900px) {
  .container {
    padding: 0 24px;
  }

  .hero h1 {
    font-size: 2.5rem;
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
