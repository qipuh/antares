<template>
  <main class="service-detail-page" v-if="service">
    <!-- Hero Section -->
    <section class="service-hero-v3">
      <div class="process-glow"></div>
      <div class="container">
        <RouterLink to="/servicios" class="back-link-v2">
          <ion-icon name="arrow-back-outline"></ion-icon>
          Volver a Servicios
        </RouterLink>
        <div class="hero-header-v2">
          <div class="service-icon-lg">
            <ion-icon :name="service.icon"></ion-icon>
          </div>
          <div class="hero-text-v2">
            <span class="service-tag">Especialidad Antares</span>
            <h1 class="service-title-v2">{{ service.title }}</h1>
          </div>
        </div>
      </div>
    </section>

    <!-- Service Overview -->
    <section class="service-overview">
      <div class="container">
        <div class="overview-grid">
          <div class="overview-main">
            <h2 class="section-title-v4">Descripción General</h2>
            <p class="large-text">{{ service.longDescription || service.description }}</p>
            
            <div class="features-grid-v2">
              <div class="feature-item-v3" v-for="(feat, i) in service.features" :key="i">
                <div class="feat-icon">
                  <ion-icon name="checkmark-circle-outline"></ion-icon>
                </div>
                <div class="feat-content">
                  <h4>{{ feat.title }}</h4>
                  <p>{{ feat.desc }}</p>
                </div>
              </div>
            </div>
          </div>
          
          <aside class="service-sidebar-v2">
            <div class="sidebar-card-v3">
              <h3>¿Por qué este servicio?</h3>
              <ul class="benefit-list">
                <li v-for="benefit in service.benefits" :key="benefit">
                  <ion-icon name="shield-checkmark"></ion-icon>
                  {{ benefit }}
                </li>
              </ul>
            </div>
            
            <div class="sidebar-card-v3 cta-sidebar">
              <h3>¿Necesita asesoría?</h3>
              <p>Nuestro equipo técnico está listo para evaluar su caso específico.</p>
              <RouterLink to="/contacto" class="btn-sidebar-cta">
                Hablar con un Experto
              </RouterLink>
            </div>
          </aside>
        </div>
      </div>
    </section>

    <!-- Methodology / Process -->
    <section class="methodology-section">
      <div class="container">
        <div class="section-header text-center">
          <h2 class="section-title text-white">Nuestra Metodología</h2>
          <p class="section-subtitle text-blue-100">Un proceso estructurado para garantizar la excelencia en cada fase.</p>
        </div>
        
        <div class="steps-grid-v2">
          <div class="step-card-v2" v-for="(step, i) in service.steps" :key="i">
            <span class="step-num-v2">0{{ i + 1 }}</span>
            <h4>{{ step.title }}</h4>
            <p>{{ step.desc }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Related Projects -->
    <section class="related-projects-v2">
      <div class="container">
        <h2 class="section-title-v4">Proyectos <span class="text-highlight">Relacionados</span></h2>
        <div class="related-grid-v2">
          <div class="mini-project-card" v-for="proj in service.relatedProjects" :key="proj.id">
            <img :src="proj.image" alt="Project image">
            <div class="mini-card-info">
              <h4>{{ proj.title }}</h4>
              <RouterLink :to="'/proyectos/' + proj.id" class="link-btn">Ver Caso <ion-icon name="arrow-forward"></ion-icon></RouterLink>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Final CTA -->
    <section class="service-final-cta">
      <div class="container">
        <div class="final-banner-v2">
          <h2>Potencie su organización con nuestra experiencia</h2>
          <p>Soluciones personalizadas que se adaptan a la escala de su proyecto.</p>
          <RouterLink to="/contacto" class="btn-main-v3">Solicitar Propuesta Técnica</RouterLink>
        </div>
      </div>
    </section>
  </main>
  <div v-else class="not-found container">
    <p>Servicio no encontrado.</p>
    <RouterLink to="/servicios">Volver a servicios</RouterLink>
  </div>
</template>

<script>
export default {
  name: 'ServiceDetail',
  data() {
    return {
      service: null,
      servicesDB: {
        'ingenieria': {
          id: 'ingenieria',
          icon: 'construct-outline',
          title: 'Ingeniería y Consultoría Técnica',
          description: 'Diseño, desarrollo y gestión de proyectos de ingeniería en minería, energía e infraestructura.',
          longDescription: 'Ofrecemos soluciones de ingeniería de vanguardia, desde el diseño conceptual hasta la supervisión de la ejecución. Nuestro enfoque multidisplinario nos permite abordar desafíos técnicos complejos en sectores críticos como minería y energía.',
          features: [
            { title: 'Ingeniería de Detalle', desc: 'Desarrollo exhaustivo de planos, especificaciones y cronogramas de obra.' },
            { title: 'Estudios de Factibilidad', desc: 'Análisis técnico-económico riguroso para asegurar el retorno de inversión.' },
            { title: 'Supervisión de Obra', desc: 'Control de calidad y cumplimiento de plazos en terreno con personal senior.' }
          ],
          benefits: [
            'Optimización de costos operativos.',
            'Cumplimiento de estándares internacionales.',
            'Reducción de riesgos técnicos.',
            'Acompañamiento en todo el ciclo de vida.'
          ],
          steps: [
            { title: 'Diagnóstico', desc: 'Evaluación inicial de necesidades y levantamiento de información en campo.' },
            { title: 'Diseño', desc: 'Elaboración de la propuesta técnica y modelado de soluciones.' },
            { title: 'Ejecución', desc: 'Supervisión directa y gestión de recursos para cumplir el cronograma.' },
            { title: 'Validación', desc: 'Auditoría final y entrega de informes de cumplimiento técnico.' }
          ],
          relatedProjects: [
            { id: 1, title: 'Supervisión Mina Cobre', image: 'https://images.unsplash.com/photo-1578319439584-104c94d37305?w=400&auto=format' },
            { id: 4, title: 'Diseño Fly Camp', image: 'https://images.unsplash.com/photo-1541888946425-d81bb19480c5?w=400&auto=format' }
          ]
        },
        'hse': {
          id: 'hse',
          icon: 'shield-checkmark-outline',
          title: 'Seguridad y Salud Ocupacional (HSE)',
          description: 'Diseño e implementación de sistemas de gestión HSE bajo normas internacionales ISO.',
          longDescription: 'Transformamos la cultura de seguridad de su organización. Implementamos sistemas de gestión robustos que no solo cumplen con la ley, sino que protegen el activo más valioso: la vida y salud de sus colaboradores.',
          features: [
            { title: 'Sistemas ISO 45001', desc: 'Implementación completa y preparación para certificación internacional.' },
            { title: 'Auditorías HSE', desc: 'Evaluación objetiva del cumplimiento de estándares de seguridad.' },
            { title: 'Prevención de Riesgos', desc: 'Identificación de peligros y evaluación de riesgos críticos (IPERC).' }
          ],
          benefits: [
            'Cero accidentes con tiempo perdido.',
            'Cultura preventiva sólida.',
            'Cumplimiento legal garantizado.',
            'Mejora del clima laboral.'
          ],
          steps: [
            { title: 'Línea Base', desc: 'Evaluación del estado actual de la seguridad en la organización.' },
            { title: 'Planeamiento', desc: 'Definición de objetivos y elaboración del Plan Anual de Seguridad.' },
            { title: 'Entrenamiento', desc: 'Capacitación intensiva del personal en protocolos críticos.' },
            { title: 'Mejora Continua', desc: 'Seguimiento de KPIs y ajustes preventivos basados en data.' }
          ],
          relatedProjects: [
            { id: 2, title: 'Implementación ISO 45001', image: 'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=400&auto=format' },
            { id: 6, title: 'Monitoreo Ambiental', image: 'https://images.unsplash.com/photo-1532187875605-18382124b42b?w=400&auto=format' }
          ]
        }
      }
    }
  },
  mounted() {
    const id = this.$route.params.id
    this.service = this.servicesDB[id] || this.servicesDB['ingenieria'] // Fallback for demo
  }
}
</script>

<style scoped>
.service-detail-page {
  background: #ffffff;
}

.container {
  max-width: 1440px;
  margin: 0 auto;
  padding: 0 40px;
}

/* Hero */
.service-hero-v3 {
  position: relative;
  background: linear-gradient(135deg, #060b18 0%, #0c1e3d 100%);
  padding: 120px 0 80px;
  overflow: hidden;
}

.process-glow {
  position: absolute;
  top: 0; left: 0; width: 100%; height: 100%;
  background: radial-gradient(circle at center, rgba(37, 99, 235, 0.1) 0%, transparent 70%);
}

.back-link-v2 {
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  color: #94a3b8;
  text-decoration: none;
  font-weight: 600;
  margin-bottom: 3rem;
  transition: color 0.3s;
}

.back-link-v2:hover { color: #ffffff; }

.hero-header-v2 {
  display: flex;
  align-items: center;
  gap: 2.5rem;
  position: relative;
  z-index: 1;
}

.service-icon-lg {
  width: 100px;
  height: 100px;
  background: rgba(255, 255, 255, 0.05);
  border: 1px solid rgba(255, 255, 255, 0.1);
  border-radius: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 3.5rem;
  color: #3b82f6;
  backdrop-filter: blur(10px);
}

.service-tag {
  display: block;
  font-size: 0.85rem;
  font-weight: 700;
  color: #3b82f6;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin-bottom: 0.5rem;
}

.service-title-v2 {
  font-size: 3.5rem;
  font-weight: 800;
  color: #ffffff;
  letter-spacing: -0.02em;
}

/* Overview */
.service-overview {
  padding: 100px 0;
}

.overview-grid {
  display: grid;
  grid-template-columns: 1fr 380px;
  gap: 6rem;
}

.section-title-v4 {
  font-size: 2.25rem;
  font-weight: 800;
  color: #0f172a;
  margin-bottom: 1.5rem;
}

.large-text {
  font-size: 1.25rem;
  line-height: 1.7;
  color: #475569;
  margin-bottom: 4rem;
}

.features-grid-v2 {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 2.5rem;
}

.feature-item-v3 {
  display: flex;
  gap: 1.25rem;
}

.feat-icon {
  font-size: 1.75rem;
  color: #2563eb;
  flex-shrink: 0;
}

.feat-content h4 {
  font-size: 1.2rem;
  font-weight: 700;
  color: #0f172a;
  margin-bottom: 0.5rem;
}

.feat-content p {
  color: #64748b;
  line-height: 1.6;
}

/* Sidebar */
.sidebar-card-v3 {
  background: #f8fafc;
  padding: 2.5rem;
  border-radius: 32px;
  border: 1px solid #e2e8f0;
  margin-bottom: 2rem;
}

.sidebar-card-v3 h3 {
  font-size: 1.25rem;
  font-weight: 800;
  margin-bottom: 1.5rem;
}

.benefit-list {
  list-style: none;
  padding: 0;
}

.benefit-list li {
  display: flex;
  align-items: flex-start;
  gap: 0.75rem;
  margin-bottom: 1rem;
  font-weight: 600;
  color: #475569;
}

.benefit-list ion-icon {
  color: #2563eb;
  font-size: 1.2rem;
  margin-top: 2px;
}

.cta-sidebar {
  background: #0f172a;
  color: #ffffff;
}

.cta-sidebar p {
  color: #94a3b8;
  margin-bottom: 2rem;
}

.btn-sidebar-cta {
  display: block;
  text-align: center;
  padding: 1rem;
  background: #2563eb;
  color: #ffffff;
  text-decoration: none;
  border-radius: 12px;
  font-weight: 700;
  transition: background 0.3s;
}

.btn-sidebar-cta:hover { background: #1d4ed8; }

/* Methodology */
.methodology-section {
  background: #0b1121;
  padding: 100px 0;
}

.text-white { color: #ffffff; }
.text-blue-100 { color: #94a3b8; }

.steps-grid-v2 {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 2rem;
  margin-top: 4rem;
}

.step-card-v2 {
  background: rgba(255, 255, 255, 0.03);
  padding: 2.5rem;
  border-radius: 24px;
  border: 1px solid rgba(255, 255, 255, 0.05);
  position: relative;
}

.step-num-v2 {
  display: block;
  font-size: 0.85rem;
  font-weight: 800;
  color: #3b82f6;
  margin-bottom: 1.5rem;
  opacity: 0.8;
}

.step-card-v2 h4 {
  font-size: 1.25rem;
  font-weight: 700;
  color: #ffffff;
  margin-bottom: 1rem;
}

.step-card-v2 p {
  color: #94a3b8;
  font-size: 0.95rem;
  line-height: 1.6;
}

/* Related Projects */
.related-projects-v2 {
  padding: 100px 0;
}

.related-grid-v2 {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 2rem;
  margin-top: 3rem;
}

.mini-project-card {
  display: flex;
  gap: 1.5rem;
  padding: 1.5rem;
  background: #ffffff;
  border: 1px solid #e2e8f0;
  border-radius: 20px;
  align-items: center;
}

.mini-project-card img {
  width: 120px;
  height: 120px;
  border-radius: 12px;
  object-fit: cover;
}

.mini-card-info h4 {
  font-size: 1.2rem;
  font-weight: 800;
  margin-bottom: 0.5rem;
}

.link-btn {
  color: #2563eb;
  text-decoration: none;
  font-weight: 700;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

/* Final CTA */
.service-final-cta {
  padding: 0 0 100px;
}

.final-banner-v2 {
  background: linear-gradient(135deg, #2563eb 0%, #1e40af 100%);
  padding: 5rem;
  border-radius: 40px;
  text-align: center;
  color: #ffffff;
}

.final-banner-v2 h2 {
  font-size: 2.5rem;
  font-weight: 800;
  margin-bottom: 1rem;
}

.final-banner-v2 p {
  font-size: 1.2rem;
  opacity: 0.9;
  margin-bottom: 3rem;
}

.btn-main-v3 {
  display: inline-block;
  padding: 1.25rem 3rem;
  background: #ffffff;
  color: #2563eb;
  text-decoration: none;
  border-radius: 50px;
  font-weight: 800;
  transition: transform 0.3s;
}

.btn-main-v3:hover { transform: translateY(-5px); }

/* Responsive */
@media (max-width: 1100px) {
  .overview-grid { grid-template-columns: 1fr; }
  .steps-grid-v2 { grid-template-columns: repeat(2, 1fr); }
}

@media (max-width: 768px) {
  .service-title-v2 { font-size: 2.5rem; }
  .features-grid-v2 { grid-template-columns: 1fr; }
  .steps-grid-v2 { grid-template-columns: 1fr; }
  .related-grid-v2 { grid-template-columns: 1fr; }
  .final-banner-v2 { padding: 3rem 2rem; }
}
</style>
