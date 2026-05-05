<template>
  <main class="services-archive">
    <!-- Hero Section -->
    <section class="services-hero">
      <div class="process-glow"></div>
      <div class="container">
        <span class="services-label">Nuestras Capacidades</span>
        <h1 class="services-title">Soluciones <span class="text-highlight">Estratégicas</span></h1>
        <p class="services-subtitle">Ingeniería, HSE y Gestión Social de clase mundial para los sectores más exigentes.</p>
      </div>
    </section>

    <!-- Services Detailed List (Home Overlay Style Replicated) -->
    <section class="services-list-section">
      <div class="container">
        <div class="services-grid-v2-archive">
          <div 
            v-for="service in mainServices" 
            :key="service.id" 
            class="service-card-v2-archive"
          >
            <div class="service-image-wrapper">
              <img :src="service.image" :alt="service.title" class="service-img-v2">
              <div class="service-overlay-v2">
                <div class="service-icon-floating">
                  <ion-icon :name="service.icon"></ion-icon>
                </div>
                <span class="service-num-v2">Servicio 0{{ service.id_num }}</span>
                <h3>{{ service.title }}</h3>
                <p>{{ service.description }}</p>
                <RouterLink :to="'/servicios/' + service.id" class="service-link-v2">
                  Explorar Especialidad <ion-icon name="add-outline"></ion-icon>
                </RouterLink>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Stats Banner -->
    <section class="services-stats">
      <div class="container">
        <div class="stats-row">
          <div class="stat-item">
            <span class="num">15+</span>
            <span class="lbl">Años de Excelencia</span>
          </div>
          <div class="stat-item">
            <span class="num">8</span>
            <span class="lbl">Áreas de Expertise</span>
          </div>
          <div class="stat-item">
            <span class="num">100%</span>
            <span class="lbl">Compromiso HSE</span>
          </div>
        </div>
      </div>
    </section>

    <!-- Final CTA -->
    <section class="services-cta-v2">
      <div class="container">
        <div class="cta-banner-v4">
          <div class="cta-content">
            <h2>¿Busca una solución a medida?</h2>
            <p>Contáctenos hoy para una evaluación técnica de sus requerimientos.</p>
            <RouterLink to="/contacto" class="btn-cta-v4">
              Iniciar Consulta Técnica
              <ion-icon name="arrow-forward-outline"></ion-icon>
            </RouterLink>
          </div>
        </div>
      </div>
    </section>
  </main>
</template>

<script>
export default {
  name: 'Services',
  data() {
    return {
      mainServices: [
        {
          id: 'ingenieria',
          id_num: 1,
          icon: 'construct-outline',
          title: 'Ingeniería y Consultoría Técnica',
          image: 'https://images.unsplash.com/photo-1581094794329-c8112a89af12?w=800&auto=format',
          description: 'Desarrollo integral de proyectos de ingeniería en minería, energía e infraestructura.'
        },
        {
          id: 'hse',
          id_num: 2,
          icon: 'shield-checkmark-outline',
          title: 'Seguridad y Salud Ocupacional',
          image: 'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?w=800&auto=format',
          description: 'Sistemas de gestión HSE bajo estándares ISO 45001 e ISO 14001.'
        },
        {
          id: 'riesgos',
          id_num: 3,
          icon: 'analytics-outline',
          title: 'Gestión de Riesgos',
          image: 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=800&auto=format',
          description: 'Identificación y control de riesgos críticos mediante metodologías WRAC y HAZOP.'
        },
        {
          id: 'capacitacion',
          id_num: 4,
          icon: 'school-outline',
          title: 'Capacitación y Entrenamiento',
          image: 'https://images.unsplash.com/photo-1524178232363-1fb2b075b655?w=800&auto=format',
          description: 'Programas de certificación técnica y seguridad para elevar estándares operativos.'
        },
        {
          id: 'gestion-social',
          id_num: 5,
          icon: 'people-circle-outline',
          title: 'Gestión Social y Sostenibilidad',
          image: 'https://images.unsplash.com/photo-1517048676732-d65bc937f952?w=800&auto=format',
          description: 'Relacionamiento comunitario y estrategias de valor compartido para proyectos sostenibles.'
        },
        {
          id: 'operaciones',
          id_num: 6,
          icon: 'hardware-chip-outline',
          title: 'Operaciones Especiales',
          image: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=800&auto=format',
          description: 'Aseguramiento operacional y asesoría técnica en prospección y aeronáutica.'
        },
        {
          id: 'comercializacion',
          id_num: 7,
          icon: 'cart-outline',
          title: 'Tecnología Aplicada',
          image: 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=800&auto=format',
          description: 'Representación y suministro de tecnología avanzada y software especializado.'
        },
        {
          id: 'alianzas',
          id_num: 8,
          icon: 'git-network-outline',
          title: 'Alianzas Estratégicas',
          image: 'https://images.unsplash.com/photo-1521737711867-e3b97375f902?w=800&auto=format',
          description: 'Red global de partners para soluciones de clase mundial en minería y energía.'
        }
      ]
    }
  }
}
</script>

<style scoped>
.services-archive {
  background: #ffffff;
}

.container {
  max-width: 1440px;
  margin: 0 auto;
  padding: 0 40px;
}

/* Hero */
.services-hero {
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

.services-label {
  display: inline-block;
  font-size: 0.85rem;
  font-weight: 700;
  color: #3b82f6;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin-bottom: 1rem;
}

.services-title {
  font-size: 4rem;
  font-weight: 800;
  color: #ffffff;
  margin-bottom: 1.5rem;
}

.services-subtitle {
  font-size: 1.25rem;
  color: #94a3b8;
  max-width: 750px;
  margin: 0 auto;
  line-height: 1.6;
}

.text-highlight { color: #3b82f6; }

/* Grid (Home Overlay Style Replicated) */
.services-list-section {
  padding: 100px 0;
}

.services-grid-v2-archive {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 2.5rem;
}

.service-card-v2-archive {
  position: relative;
  border-radius: 32px;
  overflow: hidden;
  height: 500px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
  transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
}

.service-image-wrapper {
  position: relative;
  width: 100%;
  height: 100%;
}

.service-img-v2 {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.6s ease;
}

.service-overlay-v2 {
  position: absolute;
  inset: 0;
  background: linear-gradient(to top, rgba(11, 17, 33, 0.95) 0%, rgba(11, 17, 33, 0.4) 50%, transparent 100%);
  padding: 3rem;
  display: flex;
  flex-direction: column;
  justify-content: flex-end;
  color: #ffffff;
}

.service-icon-floating {
  position: absolute;
  top: 2rem;
  right: 2rem;
  width: 50px;
  height: 50px;
  background: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(10px);
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.5rem;
  color: #3b82f6;
}

.service-num-v2 {
  display: inline-block;
  align-self: flex-start;
  font-size: 0.75rem;
  font-weight: 800;
  color: #3b82f6;
  text-transform: uppercase;
  letter-spacing: 1px;
  margin-bottom: 0.5rem;
}

.service-card-v2-archive h3 {
  font-size: 1.7rem;
  font-weight: 800;
  margin-bottom: 0.75rem;
  line-height: 1.2;
}

.service-card-v2-archive p {
  font-size: 1rem;
  color: #cbd5e1;
  margin-bottom: 1.5rem;
  opacity: 0;
  transform: translateY(20px);
  transition: all 0.4s ease;
}

.service-link-v2 {
  color: #ffffff;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  font-weight: 700;
  font-size: 0.9rem;
  opacity: 0;
  transform: translateY(20px);
  transition: all 0.4s ease 0.1s;
}

.service-card-v2-archive:hover .service-img-v2 {
  transform: scale(1.1);
}

.service-card-v2-archive:hover p,
.service-card-v2-archive:hover .service-link-v2 {
  opacity: 1;
  transform: translateY(0);
}

/* Stats */
.services-stats {
  padding: 100px 0;
  background: #0f172a;
}

.stats-row {
  display: flex;
  justify-content: space-around;
  text-align: center;
}

.stat-item .num {
  display: block;
  font-size: 3.5rem;
  font-weight: 800;
  color: #3b82f6;
  margin-bottom: 0.5rem;
}

.stat-item .lbl {
  color: #94a3b8;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 1.5px;
  font-size: 0.9rem;
}

/* CTA */
.services-cta-v2 {
  padding: 120px 0;
}

.cta-banner-v4 {
  background: linear-gradient(135deg, #060b18 0%, #0c1e3d 100%);
  padding: 6rem;
  border-radius: 48px;
  text-align: center;
  color: #ffffff;
}

.btn-cta-v4 {
  display: inline-flex;
  align-items: center;
  gap: 1rem;
  background: #2563eb;
  color: #ffffff;
  padding: 1.5rem 3.5rem;
  border-radius: 100px;
  font-weight: 800;
  text-decoration: none;
  transition: all 0.3s;
  box-shadow: 0 10px 25px rgba(37, 99, 235, 0.3);
}

.btn-cta-v4:hover {
  background: #1d4ed8;
  transform: translateY(-5px);
}

/* Responsive */
@media (max-width: 1200px) {
  .services-grid-v2-archive { grid-template-columns: repeat(2, 1fr); }
}

@media (max-width: 768px) {
  .services-grid-v2-archive { grid-template-columns: 1fr; }
  .stats-row { flex-direction: column; gap: 3rem; }
  .cta-banner-v4 { padding: 3rem 2rem; }
  .services-title { font-size: 3rem; }
}
</style>
