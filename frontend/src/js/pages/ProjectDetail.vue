<template>
  <main class="project-detail-page" v-if="project">
    <!-- Hero Section -->
    <section class="project-hero-v2" :style="{ backgroundImage: 'url(' + project.image + ')' }">
      <div class="hero-overlay-v3"></div>
      <div class="container">
        <div class="hero-content-v3">
          <RouterLink to="/proyectos" class="back-link">
            <ion-icon name="arrow-back-outline"></ion-icon>
            Volver a Portafolio
          </RouterLink>
          <span class="project-category-badge">{{ project.category }}</span>
          <h1 class="project-detail-title">{{ project.title }}</h1>
          <div class="project-quick-info">
            <div class="q-item">
              <ion-icon name="location-outline"></ion-icon>
              <span>{{ project.location }}</span>
            </div>
            <div class="q-item">
              <ion-icon name="calendar-outline"></ion-icon>
              <span>{{ project.year }}</span>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Main Content Grid -->
    <section class="project-main-content">
      <div class="container">
        <div class="detail-grid">
          <!-- Left Column: Content -->
          <div class="detail-article">
            <div class="content-block">
              <h2 class="block-title">Descripción del Proyecto</h2>
              <p>{{ project.longDescription || project.description }}</p>
            </div>

            <div class="content-block">
              <h2 class="block-title">El Desafío</h2>
              <p>{{ project.challenge }}</p>
            </div>

            <div class="content-block">
              <h2 class="block-title">Nuestra Solución</h2>
              <p>{{ project.solution }}</p>
              <ul class="solution-list">
                <li v-for="(item, i) in project.keyActions" :key="i">
                  <ion-icon name="checkmark-done-outline"></ion-icon>
                  {{ item }}
                </li>
              </ul>
            </div>

            <div class="content-block results-block">
              <h2 class="block-title">Resultados e Impacto</h2>
              <div class="results-grid">
                <div class="result-card" v-for="(res, i) in project.results" :key="i">
                  <span class="res-val">{{ res.value }}</span>
                  <span class="res-lbl">{{ res.label }}</span>
                </div>
              </div>
            </div>
          </div>

          <!-- Right Column: Sidebar -->
          <aside class="detail-sidebar">
            <div class="sidebar-box info-box">
              <h3>Ficha Técnica</h3>
              <div class="info-line">
                <span class="label">Cliente:</span>
                <span class="value">{{ project.client }}</span>
              </div>
              <div class="info-line">
                <span class="label">Ubicación:</span>
                <span class="value">{{ project.location }}</span>
              </div>
              <div class="info-line">
                <span class="label">Categoría:</span>
                <span class="value">{{ project.category }}</span>
              </div>
              <div class="info-line">
                <span class="label">Año:</span>
                <span class="value">{{ project.year }}</span>
              </div>
            </div>

            <div class="sidebar-box services-box">
              <h3>Servicios Aplicados</h3>
              <ul class="tag-list">
                <li v-for="tag in project.tags" :key="tag">{{ tag }}</li>
              </ul>
            </div>

            <div class="sidebar-box share-box">
              <h3>Compartir Proyecto</h3>
              <div class="social-row">
                <button class="social-btn"><ion-icon name="logo-linkedin"></ion-icon></button>
                <button class="social-btn"><ion-icon name="logo-facebook"></ion-icon></button>
                <button class="social-btn"><ion-icon name="copy-outline"></ion-icon></button>
              </div>
            </div>
          </aside>
        </div>
      </div>
    </section>

    <!-- Project Gallery -->
    <section class="project-gallery">
      <div class="container">
        <h2 class="section-title-v3">Registro Fotográfico</h2>
        <div class="gallery-grid-v2">
          <div class="gallery-item-v2" v-for="(img, i) in project.gallery" :key="i">
            <img :src="img" alt="Gallery image" class="gallery-img">
          </div>
        </div>
      </div>
    </section>

    <!-- CTA Section -->
    <section class="detail-cta">
      <div class="container">
        <div class="cta-banner-v3">
          <div class="cta-text">
            <h2>¿Desea resultados similares?</h2>
            <p>Hablemos sobre su próximo desafío estratégico.</p>
          </div>
          <RouterLink to="/contacto" class="btn-cta-v3">
            Contactar Ahora
            <ion-icon name="chevron-forward-outline"></ion-icon>
          </RouterLink>
        </div>
      </div>
    </section>
  </main>
  <div v-else class="not-found container">
    <p>Proyecto no encontrado.</p>
    <RouterLink to="/proyectos">Volver al portafolio</RouterLink>
  </div>
</template>

<script>
export default {
  name: 'ProjectDetail',
  data() {
    return {
      project: null,
      // Mock database of projects
      projectsDB: [
        {
          id: 1,
          category: 'Minería',
          title: 'Supervisión Técnica Mina Cobre',
          client: 'Consorcio Minero del Sur',
          location: 'Cusco, Perú',
          year: '2023',
          image: 'https://images.unsplash.com/photo-1578319439584-104c94d37305?w=1600&auto=format',
          description: 'Gestión integral de supervisión técnica y control de calidad en operaciones de tajo abierto.',
          longDescription: 'Este proyecto consistió en la supervisión integral de las operaciones de extracción en una de las minas de cobre más importantes del país. Nuestro equipo desplegó una red de 15 ingenieros senior para garantizar que cada fase de la operación cumpliera con los estándares internacionales de seguridad y eficiencia.',
          challenge: 'La operación presentaba desafíos geográficos extremos a más de 4,500 msnm y una necesidad urgente de optimizar el ciclo de acarreo para reducir costos operativos en un 10%.',
          solution: 'Implementamos un sistema de monitoreo técnico en tiempo real y re-diseñamos los protocolos de mantenimiento preventivo de la flota pesada.',
          keyActions: [
            'Instalación de sensores de telemetría en flota crítica.',
            'Auditoría semanal de protocolos de seguridad.',
            'Capacitación técnica para 200 operadores de maquinaria pesada.',
            'Optimización de rutas de acarreo mediante modelado 3D.'
          ],
          results: [
            { value: '12%', label: 'Aumento en Productividad' },
            { value: '0', label: 'Incidentes con Tiempo Perdido' },
            { value: '15%', label: 'Ahorro en Combustible' }
          ],
          tags: ['Supervisión Técnica', 'Control de Calidad', 'Gestión de Activos'],
          gallery: [
            'https://images.unsplash.com/photo-1516937622548-a9962f232491?w=800&auto=format',
            'https://images.unsplash.com/photo-1528238646472-f2366160b6c1?w=800&auto=format',
            'https://images.unsplash.com/photo-1541888946425-d81bb19480c5?w=800&auto=format'
          ]
        }
      ]
    }
  },
  mounted() {
    const id = parseInt(this.$route.params.id)
    this.project = this.projectsDB.find(p => p.id === id) || this.projectsDB[0] // Fallback to first for demo
  }
}
</script>

<style scoped>
.project-detail-page {
  background: #ffffff;
}

.container {
  max-width: 1440px;
  margin: 0 auto;
  padding: 0 40px;
}

/* Hero Section */
.project-hero-v2 {
  position: relative;
  height: 60vh;
  min-height: 500px;
  background-size: cover;
  background-position: center;
  display: flex;
  align-items: center;
  color: #ffffff;
}

.hero-overlay-v3 {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: linear-gradient(to bottom, rgba(15, 23, 42, 0.4), rgba(15, 23, 42, 0.9));
}

.hero-content-v3 {
  position: relative;
  z-index: 1;
  max-width: 900px;
}

.back-link {
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  color: #cbd5e1;
  text-decoration: none;
  font-weight: 600;
  margin-bottom: 2rem;
  transition: color 0.3s ease;
}

.back-link:hover {
  color: #ffffff;
}

.project-category-badge {
  display: inline-block;
  padding: 0.5rem 1rem;
  background: #2563eb;
  border-radius: 8px;
  font-weight: 800;
  font-size: 0.8rem;
  text-transform: uppercase;
  letter-spacing: 1px;
  margin-bottom: 1rem;
}

.project-detail-title {
  font-size: 4rem;
  font-weight: 800;
  margin-bottom: 1.5rem;
  line-height: 1.1;
  letter-spacing: -0.04em;
}

.project-quick-info {
  display: flex;
  gap: 2.5rem;
}

.q-item {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  font-size: 1.1rem;
  font-weight: 500;
}

.q-item ion-icon {
  font-size: 1.4rem;
  color: #3b82f6;
}

/* Main Content */
.project-main-content {
  padding: 100px 0;
}

.detail-grid {
  display: grid;
  grid-template-columns: 1fr 380px;
  gap: 6rem;
}

.content-block {
  margin-bottom: 4rem;
}

.block-title {
  font-size: 2rem;
  font-weight: 800;
  color: #0f172a;
  margin-bottom: 1.5rem;
  position: relative;
}

.block-title::after {
  content: "";
  display: block;
  width: 50px;
  height: 4px;
  background: #2563eb;
  margin-top: 0.5rem;
  border-radius: 2px;
}

.content-block p {
  font-size: 1.15rem;
  line-height: 1.8;
  color: #475569;
}

.solution-list {
  list-style: none;
  padding: 0;
  margin-top: 1.5rem;
}

.solution-list li {
  display: flex;
  align-items: flex-start;
  gap: 1rem;
  font-size: 1.1rem;
  color: #475569;
  margin-bottom: 1rem;
}

.solution-list ion-icon {
  color: #22c55e;
  font-size: 1.5rem;
  flex-shrink: 0;
}

/* Results */
.results-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 1.5rem;
  margin-top: 2rem;
}

.result-card {
  padding: 2.5rem 1.5rem;
  background: #f8fafc;
  border-radius: 24px;
  text-align: center;
  border: 1px solid #e2e8f0;
}

.res-val {
  display: block;
  font-size: 2.5rem;
  font-weight: 800;
  color: #2563eb;
}

.res-lbl {
  font-size: 0.9rem;
  font-weight: 700;
  color: #64748b;
  text-transform: uppercase;
}

/* Sidebar */
.detail-sidebar {
  position: sticky;
  top: 100px;
}

.sidebar-box {
  background: #ffffff;
  padding: 2.5rem;
  border-radius: 32px;
  border: 1px solid #e2e8f0;
  margin-bottom: 2rem;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
}

.sidebar-box h3 {
  font-size: 1.25rem;
  font-weight: 800;
  color: #0f172a;
  margin-bottom: 1.5rem;
}

.info-line {
  display: flex;
  justify-content: space-between;
  padding: 1rem 0;
  border-bottom: 1px solid #f1f5f9;
}

.info-line:last-child { border-bottom: none; }

.info-line .label {
  font-weight: 700;
  color: #94a3b8;
  font-size: 0.9rem;
}

.info-line .value {
  font-weight: 600;
  color: #0f172a;
}

.tag-list {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
  list-style: none;
  padding: 0;
}

.tag-list li {
  padding: 0.5rem 1rem;
  background: #f1f5f9;
  border-radius: 8px;
  font-size: 0.9rem;
  font-weight: 600;
  color: #475569;
}

.social-row {
  display: flex;
  gap: 1rem;
}

.social-btn {
  width: 44px;
  height: 44px;
  background: #f8fafc;
  border: 1px solid #e2e8f0;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.2rem;
  color: #0f172a;
  cursor: pointer;
  transition: all 0.3s;
}

.social-btn:hover {
  background: #2563eb;
  color: #ffffff;
  border-color: #2563eb;
}

/* Gallery */
.project-gallery {
  padding: 0 0 100px;
}

.section-title-v3 {
  font-size: 2.5rem;
  font-weight: 800;
  color: #0f172a;
  margin-bottom: 3rem;
}

.gallery-grid-v2 {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 1.5rem;
}

.gallery-item-v2 {
  border-radius: 24px;
  overflow: hidden;
  height: 350px;
}

.gallery-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.6s ease;
}

.gallery-item-v2:hover .gallery-img {
  transform: scale(1.05);
}

/* CTA */
.detail-cta {
  padding: 0 0 100px;
}

.cta-banner-v3 {
  background: #0f172a;
  padding: 4rem 5rem;
  border-radius: 40px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  color: #ffffff;
}

.cta-text h2 {
  font-size: 2.5rem;
  font-weight: 800;
  margin-bottom: 0.5rem;
}

.cta-text p {
  font-size: 1.2rem;
  color: #94a3b8;
}

.btn-cta-v3 {
  padding: 1.25rem 2.5rem;
  background: #2563eb;
  color: #ffffff;
  text-decoration: none;
  border-radius: 50px;
  font-weight: 700;
  display: flex;
  align-items: center;
  gap: 0.75rem;
  transition: all 0.3s;
  box-shadow: 0 10px 20px rgba(37, 99, 235, 0.2);
}

.btn-cta-v3:hover {
  background: #1d4ed8;
  transform: translateX(10px);
}

/* Responsive */
@media (max-width: 1100px) {
  .detail-grid {
    grid-template-columns: 1fr;
    gap: 4rem;
  }
  .detail-sidebar {
    position: static;
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 2rem;
  }
  .share-box { grid-column: span 2; }
}

@media (max-width: 768px) {
  .project-detail-title { font-size: 3rem; }
  .detail-sidebar { grid-template-columns: 1fr; }
  .share-box { grid-column: span 1; }
  .results-grid { grid-template-columns: 1fr; }
  .gallery-grid-v2 { grid-template-columns: 1fr; }
  .cta-banner-v3 {
    flex-direction: column;
    text-align: center;
    gap: 2rem;
    padding: 3rem 2rem;
  }
}
</style>
