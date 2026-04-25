<template>
  <main class="about">
    <section class="about-hero">
      <div class="container">
        <h1>Quiénes Somos</h1>
        <p>Profesionales comprometidos con la excelencia en ingeniería, HSE y gestión social</p>
      </div>
    </section>

    <section class="about-content">
      <div class="container">
        <div class="about-section">
          <h2>Sobre Antares Resources</h2>
          <p>Antares Resources SAC es una empresa consultora especializada en servicios de ingeniería, supervisión, auditoría, capacitación y gerenciamiento de proyectos a nivel nacional e internacional.</p>
          <p>Con especial énfasis en Seguridad, Salud Ocupacional y Medio Ambiente (HSE), así como en gestión social, relacionamiento comunitario y sostenibilidad, nos posicionamos como líderes en el sector minero, energético e industrial.</p>
        </div>

        <div class="mission-vision">
          <div class="card">
            <h3>Misión</h3>
            <p>Proveer soluciones integrales de ingeniería y consultoría de alta calidad, contribuyendo a la productividad y seguridad de nuestros clientes en proyectos mineros, energéticos y de infraestructura, con enfoque en sostenibilidad y responsabilidad social.</p>
          </div>
          <div class="card">
            <h3>Visión</h3>
            <p>Ser la empresa consultora líder en servicios de ingeniería y HSE en Perú y Latinoamérica, reconocida por la excelencia, innovación y compromiso con la seguridad y sostenibilidad.</p>
          </div>
        </div>

        <div class="values-section">
          <h2>Nuestros Valores</h2>
          <div class="values-grid">
            <div class="value" v-for="value in values" :key="value.id">
              <div class="value-icon">{{ value.icon }}</div>
              <h4>{{ value.title }}</h4>
              <p>{{ value.description }}</p>
            </div>
          </div>
        </div>

        <div class="team-section">
          <h2>Nuestro Equipo</h2>
          <p>Contamos con más de 50 profesionales altamente calificados con especialización en:</p>
          <div class="specialties">
            <div class="specialty" v-for="specialty in specialties" :key="specialty">{{ specialty }}</div>
          </div>
        </div>

        <div class="experience-section">
          <h2>Experiencia y Trayectoria</h2>
          <div class="experience-items">
            <div class="exp-item" v-for="item in experience" :key="item.id">
              <h4>{{ item.title }}</h4>
              <p>{{ item.content }}</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="alliances-section">
      <div class="container">
        <h2>Alianzas Estratégicas</h2>
        <p>Contamos con alianzas estratégicas con empresas líderes en el sector:</p>
        <div class="alliances-list">
          <div class="alliance" v-for="alliance in alliances" :key="alliance">{{ alliance }}</div>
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
          icon: '🎯',
          title: 'Excelencia',
          description: 'Comprometidos con la calidad en todos nuestros servicios y entregas.'
        },
        {
          id: 2,
          icon: '🤝',
          title: 'Integridad',
          description: 'Actuamos con honestidad, transparencia y responsabilidad en todas nuestras acciones.'
        },
        {
          id: 3,
          icon: '🛡️',
          title: 'Seguridad',
          description: 'La seguridad de nuestros colaboradores y clientes es nuestra prioridad absoluta.'
        },
        {
          id: 4,
          icon: '🌱',
          title: 'Sostenibilidad',
          description: 'Promovemos prácticas ambientales y sociales responsables en todos los proyectos.'
        },
        {
          id: 5,
          icon: '💡',
          title: 'Innovación',
          description: 'Buscamos constantemente mejores soluciones y nuevas metodologías.'
        },
        {
          id: 6,
          icon: '👥',
          title: 'Colaboración',
          description: 'Trabajamos en equipo, valorando las contribuciones de todos nuestros miembros.'
        }
      ],
      specialties: [
        'Ingeniería de Proyectos',
        'Seguridad Industrial',
        'Gestión Ambiental',
        'Ingeniería de Minas',
        'Gestión Social',
        'Gestión de Riesgos',
        'HSE Compliance',
        'Auditoría Técnica'
      ],
      experience: [
        {
          id: 1,
          title: 'Proyectos en Prospección y Exploración',
          content: 'Experiencia en evaluaciones y diagnósticos rápidos y precisos del desempeño de las operaciones mineras.'
        },
        {
          id: 2,
          title: 'Operaciones Mineras',
          content: 'Supervisión eficiente y soporte técnico especializado en operaciones mina, paradas de planta y mantenimiento.'
        },
        {
          id: 3,
          title: 'Evaluación de Maquinaria',
          content: 'Evaluamos modelos y tipos de maquinaria y equipos para exploración, apertura y cierre de proyectos.'
        },
        {
          id: 4,
          title: 'Gestión Técnica',
          content: 'Supervisión de empresas contratistas y componentes clave para cada etapa del proyecto.'
        }
      ],
      alliances: [
        'Kunan Solutions - Relacionamiento comunitario en Perú',
        'Kennedy Exploraciones - Perforación y exploración minera',
        'All Star Mining - Operaciones mineras Canadá',
        'Empresas líderes en consultoria de ingeniería'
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
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  color: white;
  padding: 60px 20px;
  text-align: center;
}

.about-hero h1 {
  font-size: 2.5rem;
  margin-bottom: 1rem;
}

.about-hero p {
  font-size: 1.1rem;
  opacity: 0.95;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.about-content {
  padding: 60px 20px;
  background-color: #f9f9f9;
}

.about-section {
  background: white;
  padding: 3rem;
  border-radius: 10px;
  margin-bottom: 3rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.about-section h2 {
  color: #1a5f8f;
  margin-bottom: 1.5rem;
  font-size: 2rem;
}

.about-section p {
  color: #666;
  font-size: 1rem;
  line-height: 1.8;
  margin-bottom: 1rem;
}

.mission-vision {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2rem;
  margin-bottom: 3rem;
}

.mission-vision .card {
  background: white;
  padding: 2.5rem;
  border-radius: 10px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  border-top: 4px solid #0fbac3;
}

.mission-vision .card h3 {
  color: #1a5f8f;
  margin-bottom: 1rem;
  font-size: 1.5rem;
}

.mission-vision .card p {
  color: #666;
  line-height: 1.8;
}

.values-section {
  background: white;
  padding: 3rem;
  border-radius: 10px;
  margin-bottom: 3rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.values-section h2 {
  color: #1a5f8f;
  margin-bottom: 2rem;
  font-size: 2rem;
}

.values-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 2rem;
}

.value {
  text-align: center;
  padding: 1.5rem;
  border-radius: 8px;
  background: #f5f5f5;
  transition: all 0.3s ease;
}

.value:hover {
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  color: white;
  transform: translateY(-5px);
}

.value-icon {
  font-size: 2.5rem;
  margin-bottom: 0.5rem;
}

.value h4 {
  color: inherit;
  margin-bottom: 0.5rem;
  font-size: 1.1rem;
}

.value p {
  color: inherit;
  font-size: 0.9rem;
  line-height: 1.5;
}

.team-section {
  background: white;
  padding: 3rem;
  border-radius: 10px;
  margin-bottom: 3rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.team-section h2 {
  color: #1a5f8f;
  margin-bottom: 1rem;
  font-size: 2rem;
}

.team-section p {
  color: #666;
  margin-bottom: 1.5rem;
}

.specialties {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
  gap: 1rem;
}

.specialty {
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  color: white;
  padding: 1rem;
  border-radius: 8px;
  text-align: center;
  font-weight: 500;
}

.experience-section {
  background: white;
  padding: 3rem;
  border-radius: 10px;
  margin-bottom: 3rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.experience-section h2 {
  color: #1a5f8f;
  margin-bottom: 2rem;
  font-size: 2rem;
}

.experience-items {
  display: grid;
  gap: 1.5rem;
}

.exp-item {
  padding: 1.5rem;
  background: #f5f5f5;
  border-left: 4px solid #0fbac3;
  border-radius: 4px;
}

.exp-item h4 {
  color: #1a5f8f;
  margin-bottom: 0.5rem;
  font-size: 1.1rem;
}

.exp-item p {
  color: #666;
}

.alliances-section {
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  color: white;
  padding: 60px 20px;
  text-align: center;
}

.alliances-section h2 {
  font-size: 2rem;
  margin-bottom: 1rem;
}

.alliances-section > .container > p {
  font-size: 1.1rem;
  margin-bottom: 2rem;
  opacity: 0.95;
}

.alliances-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 2rem;
  margin-top: 2rem;
}

.alliance {
  background: rgba(255, 255, 255, 0.1);
  padding: 1.5rem;
  border-radius: 8px;
  border: 1px solid rgba(255, 255, 255, 0.3);
  font-weight: 500;
}

@media (max-width: 768px) {
  .about-hero h1 {
    font-size: 2rem;
  }

  .about-section,
  .values-section,
  .team-section,
  .experience-section {
    padding: 2rem 1.5rem;
  }

  .alliances-section h2 {
    font-size: 1.5rem;
  }
}
</style>
