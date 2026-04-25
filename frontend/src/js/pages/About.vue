<template>
  <main class="about">
    <section class="about-hero">
      <h1>Sobre Nosotros</h1>
      <p>Consultoría especializada en soluciones estratégicas de ingeniería y gestión integral</p>
    </section>

    <section class="about-intro">
      <div class="about-wrapper">
        <div class="intro-text">
          <h2>Antares Resources</h2>
          <p>Somos una firma consultora especializada en servicios de ingeniería, supervisión, auditoría y gerenciamiento de proyectos complejos a nivel nacional e internacional.</p>
          <p>Con énfasis en Seguridad, Salud Ocupacional y Medio Ambiente (HSE), gestión social y sostenibilidad, nos posicionamos como referentes en los sectores minero, energético e industrial.</p>
        </div>
        <div class="intro-image">
          <div class="image-placeholder"></div>
        </div>
      </div>
    </section>

    <section class="mission-vision">
      <div class="mission-wrapper">
        <div class="mv-card">
          <h3>Misión</h3>
          <p>Proveer soluciones integrales de consultoría de alta calidad, contribuyendo a la productividad, seguridad y sostenibilidad de nuestros clientes en proyectos estratégicos.</p>
        </div>
        <div class="mv-card">
          <h3>Visión</h3>
          <p>Ser la firma consultora líder en servicios de ingeniería y HSE en Perú y Latinoamérica, reconocida por excelencia, innovación y compromiso con la seguridad.</p>
        </div>
      </div>
    </section>

    <section class="values-section">
      <div class="section-header">
        <h2>Nuestros Valores</h2>
        <p>Principios que guían nuestras acciones</p>
      </div>
      <div class="values-grid">
        <div class="value-card" v-for="value in values" :key="value.id">
          <div class="value-icon">
            <ion-icon :name="value.icon"></ion-icon>
          </div>
          <h4>{{ value.title }}</h4>
          <p>{{ value.description }}</p>
        </div>
      </div>
    </section>

    <section class="team-section">
      <div class="section-header">
        <h2>Nuestro Equipo</h2>
        <p>Profesionales especializados y comprometidos</p>
      </div>
      <div class="team-content">
        <p class="team-intro">Contamos con más de 50 profesionales altamente calificados con especialización en:</p>
        <div class="specialties-grid">
          <div class="specialty-item" v-for="specialty in specialties" :key="specialty">
            <ion-icon name="checkmark-circle-outline"></ion-icon>
            {{ specialty }}
          </div>
        </div>
      </div>
    </section>

    <section class="experience-section">
      <div class="section-header">
        <h2>Experiencia y Trayectoria</h2>
        <p>Más de 15 años sirviendo a la industria</p>
      </div>
      <div class="experience-grid">
        <div class="exp-card" v-for="item in experience" :key="item.id">
          <h4>{{ item.title }}</h4>
          <p>{{ item.content }}</p>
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
          icon: 'star-outline',
          title: 'Excelencia',
          description: 'Comprometidos con la máxima calidad en todos nuestros servicios y entregas.'
        },
        {
          id: 2,
          icon: 'handshake-outline',
          title: 'Integridad',
          description: 'Actuamos con honestidad, transparencia y responsabilidad en todas nuestras acciones.'
        },
        {
          id: 3,
          icon: 'shield-checkmark-outline',
          title: 'Seguridad',
          description: 'La seguridad es nuestra prioridad absoluta en colaboradores y clientes.'
        },
        {
          id: 4,
          icon: 'leaf-outline',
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
.about {
  flex: 1;
}

.about-hero {
  background: #ffffff;
  padding: 80px 20px;
  border-bottom: 1px solid #e0e0e0;
  text-align: center;
}

.about-hero h1 {
  font-size: 3rem;
  font-weight: 300;
  color: #1a1a1a;
  margin-bottom: 1rem;
  letter-spacing: -0.5px;
}

.about-hero p {
  font-size: 1.1rem;
  color: #666;
  font-weight: 400;
}

.about-intro {
  padding: 100px 20px;
  background-color: #ffffff;
}

.about-wrapper {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 4rem;
  align-items: center;
}

.intro-text h2 {
  font-size: 2.2rem;
  font-weight: 600;
  color: #1a1a1a;
  margin-bottom: 1.5rem;
}

.intro-text p {
  font-size: 1.05rem;
  color: #666;
  line-height: 1.8;
  margin-bottom: 1.5rem;
}

.intro-image {
  height: 400px;
}

.image-placeholder {
  width: 100%;
  height: 100%;
  background: linear-gradient(135deg, #f0f0f0 0%, #e0e0e0 100%);
  border-radius: 8px;
}

.mission-vision {
  padding: 80px 20px;
  background: #f9f9f9;
}

.mission-wrapper {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 3rem;
}

.mv-card {
  background: white;
  padding: 3rem;
  border-radius: 8px;
  border: 1px solid #e0e0e0;
}

.mv-card h3 {
  font-size: 1.6rem;
  font-weight: 600;
  color: #1a1a1a;
  margin-bottom: 1.5rem;
}

.mv-card p {
  font-size: 1rem;
  color: #666;
  line-height: 1.8;
}

.values-section {
  padding: 100px 20px;
  background: white;
}

.section-header {
  max-width: 1400px;
  margin: 0 auto 3rem;
  text-align: center;
}

.section-header h2 {
  font-size: 2.8rem;
  font-weight: 300;
  color: #1a1a1a;
  margin-bottom: 1rem;
  letter-spacing: -0.3px;
}

.section-header p {
  font-size: 1.1rem;
  color: #666;
  font-weight: 400;
}

.values-grid {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 2.5rem;
}

.value-card {
  background: white;
  padding: 2.5rem;
  border-radius: 8px;
  border: 1px solid #e0e0e0;
  text-align: center;
  transition: all 0.3s ease;
}

.value-card:hover {
  border-color: #d4af37;
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
}

.value-icon {
  font-size: 2.5rem;
  color: #d4af37;
  margin-bottom: 1.5rem;
}

.value-icon ion-icon {
  font-size: 2.5rem;
}

.value-card h4 {
  font-size: 1.2rem;
  font-weight: 600;
  color: #1a1a1a;
  margin-bottom: 0.8rem;
}

.value-card p {
  font-size: 0.95rem;
  color: #666;
  line-height: 1.6;
}

.team-section {
  padding: 100px 20px;
  background: #f9f9f9;
}

.team-content {
  max-width: 1400px;
  margin: 0 auto;
}

.team-intro {
  font-size: 1.05rem;
  color: #666;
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
  border-radius: 8px;
  display: flex;
  align-items: center;
  gap: 1rem;
  font-size: 0.95rem;
  color: #666;
  border: 1px solid #e0e0e0;
  transition: all 0.3s ease;
}

.specialty-item:hover {
  border-color: #d4af37;
  background: #fafaf8;
}

.specialty-item ion-icon {
  font-size: 1.5rem;
  color: #d4af37;
  flex-shrink: 0;
}

.experience-section {
  padding: 100px 20px;
  background: white;
}

.experience-grid {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2.5rem;
}

.exp-card {
  background: white;
  padding: 3rem;
  border-radius: 8px;
  border: 1px solid #e0e0e0;
  transition: all 0.3s ease;
}

.exp-card:hover {
  border-color: #d4af37;
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
}

.exp-card h4 {
  font-size: 1.3rem;
  font-weight: 600;
  color: #1a1a1a;
  margin-bottom: 1rem;
}

.exp-card p {
  font-size: 0.95rem;
  color: #666;
  line-height: 1.7;
}

@media (max-width: 768px) {
  .about-hero h1 {
    font-size: 2rem;
  }

  .about-wrapper {
    grid-template-columns: 1fr;
    gap: 2rem;
  }

  .intro-text h2 {
    font-size: 1.6rem;
  }

  .intro-image {
    height: 300px;
  }

  .mission-wrapper {
    grid-template-columns: 1fr;
  }

  .section-header h2 {
    font-size: 2rem;
  }

  .values-grid {
    grid-template-columns: 1fr;
  }

  .specialties-grid {
    grid-template-columns: 1fr;
  }

  .experience-grid {
    grid-template-columns: 1fr;
  }
}
</style>
