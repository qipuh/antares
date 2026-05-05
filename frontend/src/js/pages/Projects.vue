<template>
  <main class="projects-page">
    <!-- Hero Section -->
    <section class="projects-hero">
      <div class="process-glow"></div>
      <div class="container">
        <span class="projects-label">Portafolio de Éxito</span>
        <h1 class="projects-title">Nuestros <span class="text-highlight">Proyectos</span></h1>
        <p class="projects-subtitle">Experiencia comprobada en la ejecución y supervisión de proyectos estratégicos para la gran industria.</p>
      </div>
    </section>

    <!-- Projects Portfolio -->
    <section class="portfolio-section">
      <div class="container">
        <!-- Filter Tabs -->
        <div class="filter-tabs-wrapper">
          <div class="filter-tabs">
            <button 
              v-for="tab in tabs" 
              :key="tab" 
              @click="activeTab = tab"
              :class="{ active: activeTab === tab }"
              class="filter-btn"
            >
              {{ tab }}
            </button>
          </div>
        </div>

        <!-- Projects Grid V2 (Overlay Style) -->
        <div class="projects-grid-v2-archive">
          <div 
            v-for="project in filteredProjects" 
            :key="project.id" 
            class="project-card-v2-archive"
          >
            <div class="project-image-wrapper">
              <img :src="project.image" :alt="project.title" class="project-img-v2">
              <div class="project-overlay-v2">
                <span class="project-tag-v2">{{ project.category }}</span>
                <h3>{{ project.title }}</h3>
                <p>{{ project.description }}</p>
                <div class="project-meta-v2">
                  <span><ion-icon name="location-outline"></ion-icon> {{ project.location }}</span>
                  <span><ion-icon name="calendar-outline"></ion-icon> {{ project.year }}</span>
                </div>
                <RouterLink :to="'/proyectos/' + project.id" class="project-link-v2">
                  Ver detalles <ion-icon name="add-outline"></ion-icon>
                </RouterLink>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Experience Banner -->
    <section class="experience-banner">
      <div class="container">
        <div class="exp-grid">
          <div class="exp-stat">
            <span class="num">100+</span>
            <span class="label">Proyectos Completados</span>
          </div>
          <div class="exp-stat">
            <span class="num">15+</span>
            <span class="label">Años en el Mercado</span>
          </div>
          <div class="exp-stat">
            <span class="num">50+</span>
            <span class="label">Especialistas Senior</span>
          </div>
          <div class="exp-stat">
            <span class="num">4</span>
            <span class="label">Sedes Regionales</span>
          </div>
        </div>
      </div>
    </section>

    <!-- CTA Section -->
    <section class="projects-cta">
      <div class="container">
        <div class="cta-card">
          <h2>¿Tiene un proyecto en mente?</h2>
          <p>Permítanos aportar nuestra experiencia técnica y estratégica para asegurar su éxito.</p>
          <RouterLink to="/contacto" class="btn-primary-v2">
            Iniciar una Consulta
            <ion-icon name="chatbubbles-outline"></ion-icon>
          </RouterLink>
        </div>
      </div>
    </section>
  </main>
</template>

<script>
export default {
  name: 'Projects',
  data() {
    return {
      activeTab: 'Todos',
      tabs: ['Todos', 'Minería', 'HSE', 'Social', 'Ingeniería'],
      projects: [
        {
          id: 1,
          category: 'Minería',
          title: 'Supervisión Técnica Mina Cobre',
          location: 'Cusco, Perú',
          year: '2023',
          image: 'https://images.unsplash.com/photo-1578319439584-104c94d37305?w=1000&auto=format',
          description: 'Gestión integral de supervisión técnica y control de calidad en operaciones de tajo abierto.'
        },
        {
          id: 2,
          category: 'HSE',
          title: 'Implementación ISO 45001',
          location: 'Lima, Perú',
          year: '2022',
          image: 'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?w=1000&auto=format',
          description: 'Desarrollo y auditoría de sistemas de seguridad para planta de procesamiento industrial.'
        },
        {
          id: 3,
          category: 'Social',
          title: 'Programa de Gestión Comunitaria',
          location: 'Potosí, Bolivia',
          year: '2023',
          image: 'https://images.unsplash.com/photo-1531482615713-2afd69097998?w=1000&auto=format',
          description: 'Relacionamiento estratégico y prevención de conflictos en entorno de alta sensibilidad social.'
        },
        {
          id: 4,
          category: 'Ingeniería',
          title: 'Diseño de Infraestructura Fly Camp',
          location: 'Cajamarca, Perú',
          year: '2021',
          image: 'https://images.unsplash.com/photo-1503387762-592deb58ef4e?w=1000&auto=format',
          description: 'Ingeniería de detalle para campamentos temporales en zonas de difícil acceso.'
        },
        {
          id: 5,
          category: 'Minería',
          title: 'Auditoría de Procesos Críticos',
          location: 'Atacama, Chile',
          year: '2022',
          image: 'https://images.unsplash.com/photo-1579975096649-e773152b04cb?w=1000&auto=format',
          description: 'Evaluación técnica de riesgos en procesos de lixiviación y transporte de concentrados.'
        },
        {
          id: 6,
          category: 'HSE',
          title: 'Monitoreo Ambiental Estratégico',
          location: 'Iquitos, Perú',
          year: '2023',
          image: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=1000&auto=format',
          description: 'Implementación de sistemas de monitoreo en tiempo real para control de efluentes.'
        },
        {
          id: 7,
          category: 'Minería',
          title: 'Optimización de Planta Concentradora',
          location: 'Moquegua, Perú',
          year: '2023',
          image: 'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=1000&auto=format',
          description: 'Estudio de eficiencia energética y mejora de procesos en molienda y flotación.'
        },
        {
          id: 8,
          category: 'Social',
          title: 'Mesa de Diálogo Multinacional',
          location: 'Bogotá, Colombia',
          year: '2022',
          image: 'https://images.unsplash.com/photo-1573164713714-d95e436ab8d6?w=1000&auto=format',
          description: 'Coordinación de mesas técnicas para el desarrollo sostenible regional.'
        }
      ]
    }
  },
  computed: {
    filteredProjects() {
      if (this.activeTab === 'Todos') return this.projects
      return this.projects.filter(p => p.category === this.activeTab)
    }
  }
}
</script>

<style scoped>
.projects-page {
  background: #ffffff;
}

.container {
  max-width: 1440px;
  margin: 0 auto;
  padding: 0 40px;
}

/* Hero Section */
.projects-hero {
  position: relative;
  background: linear-gradient(135deg, #060b18 0%, #0c1e3d 100%);
  padding: 140px 0 100px;
  text-align: center;
  overflow: hidden;
}

.process-glow {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 100%;
  height: 100%;
  background: radial-gradient(circle at center, rgba(37, 99, 235, 0.15) 0%, transparent 70%);
  pointer-events: none;
}

.projects-label {
  display: inline-block;
  font-size: 0.85rem;
  font-weight: 700;
  color: #3b82f6;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin-bottom: 1rem;
}

.projects-title {
  font-size: 4rem;
  font-weight: 800;
  color: #ffffff;
  margin-bottom: 1.5rem;
  letter-spacing: -0.04em;
}

.projects-subtitle {
  font-size: 1.25rem;
  color: #94a3b8;
  max-width: 750px;
  margin: 0 auto;
  line-height: 1.6;
}

.text-highlight { color: #3b82f6; }

/* Portfolio Section */
.portfolio-section {
  padding: 100px 0;
}

.filter-tabs-wrapper {
  margin-bottom: 5rem;
  display: flex;
  justify-content: center;
}

.filter-tabs {
  display: flex;
  gap: 0.5rem;
  background: #f1f5f9;
  padding: 0.5rem;
  border-radius: 100px;
  border: 1px solid #e2e8f0;
}

.filter-btn {
  padding: 0.8rem 1.8rem;
  border: none;
  background: transparent;
  border-radius: 100px;
  font-weight: 700;
  color: #64748b;
  cursor: pointer;
  transition: all 0.3s ease;
  font-size: 0.95rem;
}

.filter-btn:hover {
  color: #0f172a;
}

.filter-btn.active {
  background: #ffffff;
  color: #2563eb;
  box-shadow: 0 4px 15px rgba(15, 23, 42, 0.08);
}

/* Projects Grid (Home Style Replicated) */
.projects-grid-v2-archive {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 2.5rem;
}

.project-card-v2-archive {
  position: relative;
  border-radius: 32px;
  overflow: hidden;
  height: 550px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
  transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
}

.project-image-wrapper {
  position: relative;
  width: 100%;
  height: 100%;
}

.project-img-v2 {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.6s ease;
}

.project-overlay-v2 {
  position: absolute;
  inset: 0;
  background: linear-gradient(to top, rgba(11, 17, 33, 0.95) 0%, rgba(11, 17, 33, 0.4) 50%, transparent 100%);
  padding: 3rem;
  display: flex;
  flex-direction: column;
  justify-content: flex-end;
  color: #ffffff;
}

.project-tag-v2 {
  display: inline-block;
  align-self: flex-start;
  padding: 6px 14px;
  background: #2563eb;
  color: #ffffff;
  border-radius: 8px;
  font-size: 0.75rem;
  font-weight: 700;
  text-transform: uppercase;
  margin-bottom: 1.2rem;
}

.project-card-v2-archive h3 {
  font-size: 1.8rem;
  font-weight: 800;
  margin-bottom: 0.75rem;
  line-height: 1.2;
}

.project-card-v2-archive p {
  font-size: 1.05rem;
  color: #cbd5e1;
  margin-bottom: 1.5rem;
  opacity: 0;
  transform: translateY(20px);
  transition: all 0.4s ease;
}

.project-meta-v2 {
  display: flex;
  gap: 1.5rem;
  margin-bottom: 1.5rem;
  font-size: 0.85rem;
  color: #94a3b8;
  font-weight: 600;
  opacity: 0;
  transform: translateY(20px);
  transition: all 0.4s ease 0.05s;
}

.project-meta-v2 span {
  display: flex;
  align-items: center;
  gap: 0.4rem;
}

.project-meta-v2 ion-icon {
  color: #2563eb;
  font-size: 1rem;
}

.project-link-v2 {
  color: #ffffff;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  font-weight: 700;
  font-size: 1rem;
  opacity: 0;
  transform: translateY(20px);
  transition: all 0.4s ease 0.1s;
}

.project-card-v2-archive:hover .project-img-v2 {
  transform: scale(1.1);
}

.project-card-v2-archive:hover p,
.project-card-v2-archive:hover .project-meta-v2,
.project-card-v2-archive:hover .project-link-v2 {
  opacity: 1;
  transform: translateY(0);
}

/* Experience Banner */
.experience-banner {
  background: #0f172a;
  padding: 100px 0;
}

.exp-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 3rem;
  text-align: center;
}

.exp-stat .num {
  display: block;
  font-size: 3.5rem;
  font-weight: 800;
  color: #3b82f6;
  margin-bottom: 0.5rem;
}

.exp-stat .label {
  color: #94a3b8;
  font-size: 0.9rem;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 1.5px;
}

/* CTA */
.projects-cta {
  padding: 120px 0;
}

.cta-card {
  background: linear-gradient(135deg, #060b18 0%, #0c1e3d 100%);
  padding: 6rem;
  border-radius: 48px;
  text-align: center;
  color: #ffffff;
}

.cta-card h2 {
  font-size: 3.5rem;
  font-weight: 800;
  margin-bottom: 1.5rem;
}

.cta-card p {
  font-size: 1.3rem;
  color: #94a3b8;
  margin-bottom: 3.5rem;
  max-width: 650px;
  margin-left: auto;
  margin-right: auto;
}

.btn-primary-v2 {
  display: inline-flex;
  align-items: center;
  gap: 1rem;
  background: #2563eb;
  color: #ffffff;
  padding: 1.5rem 3.5rem;
  border-radius: 100px;
  font-weight: 800;
  text-decoration: none;
  transition: all 0.3s ease;
  box-shadow: 0 10px 25px rgba(37, 99, 235, 0.3);
}

.btn-primary-v2:hover {
  background: #1d4ed8;
  transform: translateY(-5px);
  box-shadow: 0 15px 35px rgba(37, 99, 235, 0.4);
}

/* Responsive */
@media (max-width: 1200px) {
  .projects-grid-v2-archive {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 768px) {
  .projects-grid-v2-archive {
    grid-template-columns: 1fr;
  }
  .exp-grid {
    grid-template-columns: 1fr;
  }
  .projects-title { font-size: 3rem; }
  .cta-card { padding: 4rem 2rem; }
  .cta-card h2 { font-size: 2.25rem; }
}
</style>
