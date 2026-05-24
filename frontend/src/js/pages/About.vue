<template>
  <main class="about-page">
    <!-- Hero Section -->
    <section class="about-hero">
      <div class="process-glow"></div>
      <div class="container">
        <span class="about-label">Nuestra Identidad</span>
        <h1 class="about-title">Sobre <span class="text-highlight">Nosotros</span></h1>
        <p class="about-subtitle">Consultoría especializada en soluciones estratégicas de ingeniería y gestión integral de proyectos.</p>
      </div>
    </section>

    <!-- Intro Section -->
    <section class="intro-section">
      <div class="container">
        <div class="intro-grid">
          <div class="intro-content">
            <h2 class="sub-title">Antares Resources</h2>
            <p class="lead-text">Somos una firma consultora especializada en servicios de ingeniería, supervisión, auditoría y gerenciamiento de proyectos complejos a nivel nacional e internacional.</p>
            <p>Con énfasis en Seguridad, Salud Ocupacional y Medio Ambiente (HSE), gestión social y sostenibilidad, nos posicionamos como referentes en los sectores minero, energético e industrial.</p>
            
            <div class="stats-row">
              <div class="stat-item">
                <span class="stat-num">15+</span>
                <span class="stat-label">Años de experiencia</span>
              </div>
              <div class="stat-item">
                <span class="stat-num">100+</span>
                <span class="stat-label">Proyectos exitosos</span>
              </div>
            </div>
          </div>
          <div class="intro-visual">
            <div class="visual-box">
              <div class="visual-badge">
                <ion-icon name="ribbon-outline"></ion-icon>
                <span>Excelencia Certificada</span>
              </div>
              <div class="slider">
                <div
                  v-for="(slide, i) in slides"
                  :key="i"
                  class="slide"
                  :class="{ active: currentSlide === i }"
                >
                  <img :src="slide.src" :alt="slide.alt" class="visual-img">
                </div>
                <div class="slider-bullets">
                  <button
                    v-for="(slide, i) in slides"
                    :key="i"
                    class="bullet"
                    :class="{ active: currentSlide === i }"
                    @click="goTo(i)"
                  ></button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Mission & Vision -->
    <section class="mv-section">
      <div class="container">
        <div class="mv-grid">
          <div class="mv-card mission">
            <div class="card-icon">
              <ion-icon name="rocket-outline"></ion-icon>
            </div>
            <h3>Misión</h3>
            <p>Proveer soluciones integrales de consultoría de alta calidad, contribuyendo a la productividad, seguridad y sostenibilidad de nuestros clientes en proyectos estratégicos.</p>
          </div>
          <div class="mv-card vision">
            <div class="card-icon">
              <ion-icon name="eye-outline"></ion-icon>
            </div>
            <h3>Visión</h3>
            <p>Ser la firma consultora líder en servicios de ingeniería y HSE en Perú y Latinoamérica, reconocida por excelencia, innovación y compromiso con la seguridad.</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Objetivo / Enfoque Section -->
    <section class="enfoque-section">
      <div class="process-glow"></div>
      <div class="container">
        <div class="section-header text-center">
          <span class="process-label">Nuestro Enfoque</span>
          <h2 class="section-title text-white">Objetivo Principal</h2>
          <p class="section-subtitle text-blue-100">Maximizamos el valor de su inversión a través de tres pilares fundamentales.</p>
        </div>
        
        <div class="enfoque-grid">
          <div class="enfoque-item">
            <div class="enfoque-icon-wrapper">
              <ion-icon name="trending-up-outline"></ion-icon>
            </div>
            <h4>Productividad</h4>
            <p>Incrementamos la eficiencia mediante gestión técnica y supervisión especializada en terreno.</p>
          </div>
          <div class="enfoque-item">
            <div class="enfoque-icon-wrapper">
              <ion-icon name="help-buoy-outline"></ion-icon>
            </div>
            <h4>Seguridad y compromiso</h4>
            <p>Reafirmamos la seguridad como un valor innegociable, promoviendo una cultura de “cero riesgos” que prioriza la vida, la integridad y la prevención de incidentes..</p>
          </div>
          <div class="enfoque-item">
            <div class="enfoque-icon-wrapper">
              <ion-icon name="shield-checkmark-outline"></ion-icon>
            </div>
            <h4>Calidad Asegurada</h4>
            <p>Diagnósticos precisos en compras, maquinaria y auditoría de contratistas.</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Values -->
    <section class="values-section section-gray">
      <div class="container">
        <div class="section-header text-center">
          <span class="section-label">Fundamentos</span>
          <h2 class="section-title">Nuestros <span class="text-highlight">Valores</span></h2>
          <p class="section-subtitle">Principios innegociables que guían cada una de nuestras acciones.</p>
        </div>
        <div class="values-bento">
          <div class="value-item" v-for="value in values" :key="value.id">
            <div class="value-icon">
              <ion-icon :name="value.icon"></ion-icon>
            </div>
            <h4>{{ value.title }}</h4>
            <p>{{ value.description }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Specialties -->
    <section class="specialties-section">
      <div class="container">
        <div class="specialties-banner">
          <div class="banner-content">
            <h2>Profesionales Especializados</h2>
            <p>Contamos con más de 50 expertos en diversas disciplinas críticas para la industria.</p>
            <div class="spec-list">
              <div class="spec-tag" v-for="specialty in specialties" :key="specialty">
                <ion-icon name="checkmark-circle"></ion-icon>
                {{ specialty }}
              </div>
            </div>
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
      currentSlide: 0,
      sliderTimer: null,
      slides: [
        { src: 'https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=800&auto=format', alt: 'Ingeniería Antares' },
        { src: '/img/nosotros/nosotros1.jpeg', alt: 'Equipo Antares en campo' },
        { src: '/img/nosotros/nosotros2.jpeg', alt: 'Operaciones Antares' },
      ],
      values: [
        {
          id: 1,
          icon: 'star-outline',
          title: 'Excelencia',
          description: 'Comprometidos con la máxima calidad en todos nuestros servicios y entregables.'
        },
        {
          id: 2,
          icon: 'people-outline',
          title: 'Integridad',
          description: 'Actuamos con honestidad, transparencia y responsabilidad en todas nuestras acciones.'
        },
        {
          id: 3,
          icon: 'shield-checkmark-outline',
          title: 'Seguridad',
          description: 'La seguridad es nuestra prioridad absoluta para nuestros colaboradores y clientes.'
        },
        {
          id: 4,
          icon: 'leaf-outline',
          title: 'Sostenibilidad',
          description: 'Promovemos prácticas ambientales y sociales responsables en cada proyecto.'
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
      ]
    }
  },
  mounted() {
    this.startSlider()
  },
  beforeUnmount() {
    clearInterval(this.sliderTimer)
  },
  methods: {
    startSlider() {
      this.sliderTimer = setInterval(() => {
        this.currentSlide = (this.currentSlide + 1) % this.slides.length
      }, 2000)
    },
    goTo(i) {
      this.currentSlide = i
      clearInterval(this.sliderTimer)
      this.startSlider()
    }
  }
}
</script>

<style scoped>
.about-page {
  background: #ffffff;
}

.container {
  max-width: 1440px;
  margin: 0 auto;
  padding: 0 40px;
}

/* Hero */
.about-hero {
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
  box-shadow: inset 0 0 150px rgba(37, 99, 235, 0.1);
}

.about-label {
  display: inline-block;
  font-size: 0.85rem;
  font-weight: 700;
  color: #3b82f6;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin-bottom: 1rem;
}

.about-title {
  font-size: 4rem;
  font-weight: 800;
  color: #ffffff;
  margin-bottom: 1.5rem;
  letter-spacing: -0.04em;
}

.about-subtitle {
  font-size: 1.25rem;
  color: #94a3b8;
  max-width: 700px;
  margin: 0 auto;
  line-height: 1.6;
}

.text-highlight {
  color: #3b82f6;
}

/* Intro */
.intro-section {
  padding: 100px 0;
}

.intro-grid {
  display: grid;
  grid-template-columns: 1.2fr 1fr;
  gap: 5rem;
  align-items: center;
}

.sub-title {
  font-size: 2.5rem;
  font-weight: 800;
  color: #0f172a;
  margin-bottom: 2rem;
}

.lead-text {
  font-size: 1.25rem;
  color: #334155;
  font-weight: 600;
  line-height: 1.6;
  margin-bottom: 1.5rem;
}

.intro-content p {
  color: #64748b;
  font-size: 1.1rem;
  line-height: 1.8;
  margin-bottom: 2rem;
}

.stats-row {
  display: flex;
  gap: 3rem;
}

.stat-item {
  display: flex;
  flex-direction: column;
}

.stat-num {
  font-size: 2.5rem;
  font-weight: 800;
  color: #2563eb;
}

.stat-label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #64748b;
  text-transform: uppercase;
}

.visual-box {
  position: relative;
  border-radius: 32px;
  overflow: visible;
  box-shadow: 0 30px 60px rgba(0, 0, 0, 0.1);
}

.visual-img {
  width: 100%;
  height: 500px;
  object-fit: cover;
}

.visual-badge {
  position: absolute;
  top: -30px;
  right: -30px;
  background: #ffffff;
  padding: 1.25rem 1.5rem;
  border-radius: 20px;
  display: flex;
  align-items: center;
  gap: 0.75rem;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
  z-index: 10;
}

.visual-badge ion-icon {
  font-size: 1.5rem;
  color: #2563eb;
}

.visual-badge span {
  font-weight: 700;
  color: #0f172a;
}

/* Slider */
.slider {
  position: relative;
  width: 100%;
  height: 500px;
  border-radius: 32px;
  overflow: hidden;
}

.slide {
  position: absolute;
  inset: 0;
  opacity: 0;
  transition: opacity 0.8s ease;
}

.slide.active {
  opacity: 1;
}

.slide .visual-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.slider-bullets {
  position: absolute;
  bottom: 1.25rem;
  left: 50%;
  transform: translateX(-50%);
  display: flex;
  gap: 0.5rem;
  z-index: 10;
}

.bullet {
  width: 10px;
  height: 10px;
  border-radius: 50%;
  border: none;
  background: rgba(255, 255, 255, 0.45);
  cursor: pointer;
  padding: 0;
  transition: background 0.3s ease, transform 0.3s ease;
}

.bullet.active {
  background: #ffffff;
  transform: scale(1.3);
}

/* Mission & Vision */
.mv-section {
  padding: 60px 0 100px;
}

.mv-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 2.5rem;
}

.mv-card {
  padding: 4rem 3.5rem;
  border-radius: 32px;
  transition: all 0.4s ease;
}

.mv-card.mission {
  background: #f8fafc;
  border: 1px solid #e2e8f0;
}

.mv-card.vision {
  background: #0f172a;
  color: #ffffff;
}

.card-icon {
  width: 60px;
  height: 60px;
  background: #2563eb;
  color: #ffffff;
  border-radius: 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.75rem;
  margin-bottom: 2rem;
}

.mv-card h3 {
  font-size: 2rem;
  font-weight: 800;
  margin-bottom: 1.5rem;
}

.mv-card p {
  font-size: 1.15rem;
  line-height: 1.8;
  opacity: 0.9;
}

/* Enfoque Section */
.enfoque-section {
  position: relative;
  background: url('/img/nosotros/nosotros2.jpeg') center/cover no-repeat;
  padding: 120px 0;
  overflow: hidden;
}

.enfoque-section::before {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(135deg, rgba(6, 11, 24, 0.88) 0%, rgba(12, 30, 61, 0.82) 100%);
}

.enfoque-section .container,
.enfoque-section .process-glow {
  position: relative;
  z-index: 1;
}

.text-white { color: #ffffff !important; }
.text-blue-100 { color: #cbd5e1 !important; }

.enfoque-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 3rem;
  margin-top: 4rem;
}

.enfoque-item {
  text-align: center;
  color: #ffffff;
}

.enfoque-icon-wrapper {
  width: 80px;
  height: 80px;
  background: rgba(255, 255, 255, 0.05);
  border: 1px solid rgba(255, 255, 255, 0.1);
  border-radius: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 2.2rem;
  color: #3b82f6;
  margin: 0 auto 2rem;
  backdrop-filter: blur(10px);
}

.enfoque-item h4 {
  font-size: 1.3rem;
  font-weight: 700;
  margin-bottom: 1rem;
}

.enfoque-item p {
  color: #94a3b8;
  line-height: 1.6;
}

.process-label {
  display: inline-block;
  font-size: 0.85rem;
  font-weight: 700;
  color: #3b82f6;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin-bottom: 1rem;
}

/* Values */
.section-gray {
  background: #f8fafc;
}

.values-section {
  padding: 120px 0;
}

.section-header {
  margin-bottom: 4rem;
}

.section-label {
  font-size: 0.85rem;
  font-weight: 700;
  color: #2563eb;
  text-transform: uppercase;
  letter-spacing: 2px;
}

.section-title {
  font-size: 3rem;
  font-weight: 800;
  margin-top: 0.5rem;
  color: #0f172a;
}

.section-subtitle {
  color: #64748b;
  font-size: 1.15rem;
  margin-top: 1rem;
}

.values-bento {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 2rem;
}

.value-item {
  background: #ffffff;
  padding: 2.5rem;
  border-radius: 24px;
  border: 1px solid #e2e8f0;
  transition: all 0.3s ease;
}

.value-item:hover {
  transform: translateY(-8px);
  border-color: #2563eb;
  box-shadow: 0 20px 40px rgba(37, 99, 235, 0.1);
}

.value-icon {
  font-size: 2rem;
  color: #2563eb;
  margin-bottom: 1.5rem;
}

.value-item h4 {
  font-size: 1.25rem;
  font-weight: 700;
  margin-bottom: 1rem;
  color: #0f172a;
}

.value-item p {
  color: #64748b;
  line-height: 1.6;
}

/* Specialties Banner */
.specialties-section {
  padding: 100px 0;
}

.specialties-banner {
  background: linear-gradient(135deg, #2563eb 0%, #1e40af 100%);
  border-radius: 40px;
  padding: 5rem;
  color: #ffffff;
  position: relative;
  overflow: hidden;
}

.banner-content h2 {
  font-size: 2.5rem;
  font-weight: 800;
  margin-bottom: 1rem;
}

.banner-content p {
  font-size: 1.2rem;
  opacity: 0.9;
  margin-bottom: 3rem;
  max-width: 600px;
}

.spec-list {
  display: flex;
  flex-wrap: wrap;
  gap: 1rem;
}

.spec-tag {
  background: rgba(255, 255, 255, 0.15);
  backdrop-filter: blur(10px);
  padding: 1rem 1.5rem;
  border-radius: 16px;
  display: flex;
  align-items: center;
  gap: 0.75rem;
  font-weight: 600;
  border: 1px solid rgba(255, 255, 255, 0.2);
}

.spec-tag ion-icon {
  color: #60a5fa;
  font-size: 1.25rem;
}

/* Responsive */
@media (max-width: 1024px) {
  .intro-grid, .mv-grid {
    grid-template-columns: 1fr;
    gap: 3rem;
  }
  .values-bento {
    grid-template-columns: repeat(2, 1fr);
  }
  .about-title {
    font-size: 3rem;
  }
}

@media (max-width: 640px) {
  .values-bento {
    grid-template-columns: 1fr;
  }
  .specialties-banner {
    padding: 3rem 2rem;
  }
  .about-title {
    font-size: 2.5rem;
  }
}
</style>
