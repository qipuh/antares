<template>
  <main class="home">
    <!-- Hero Section -->
    <section class="hero-dark">
      <video class="hero-video" autoplay muted loop playsinline preload="auto">
        <source src="/vid/bg.mp4" type="video/mp4">
        Tu navegador no soporta videos HTML5.
      </video>
      <div class="hero-overlay"></div>
      <div class="container hero-container">
        <div class="hero-grid">
          <div class="hero-text">
            <span class="hero-label">Innovación en Ingeniería</span>
            <h1>Consultoría de <span class="text-highlight">Ingeniería</span> y Gestión Integral</h1>
            <p class="hero-description">Soluciones estratégicas con un enfoque humano para proyectos mineros, energéticos e infraestructurales de gran escala.</p>
            <div class="hero-buttons">
              <RouterLink to="/servicios" class="btn btn-primary">Explorar Servicios <ion-icon name="arrow-forward-outline" class="ml-2"></ion-icon></RouterLink>
              <RouterLink to="/contacto" class="btn btn-outline">Solicitar Consulta</RouterLink>
            </div>
          </div>
          
          <!--div class="hero-video-wrapper">
            <div class="video-thumbnail-container" @click="isVideoModalOpen = true">
              <div class="video-thumbnail" style="background-image: url('https://images.unsplash.com/photo-1578319439584-104c94d37305?w=800&auto=format');">
                <div class="play-button">
                  <ion-icon name="play"></ion-icon>
                </div>
              </div>
              <div class="video-caption">
                <div class="caption-action">
                  <span class="caption-title">Conoce lo que hacemos</span>
                  <ion-icon name="arrow-forward-outline" class="caption-arrow"></ion-icon>
                </div>
                <span class="caption-subtitle">Ver video corporativo</span>
              </di>
            </div>
          </div-->
        </div>
      </div>

      <!-- Video Modal -->
      <transition name="fade">
        <div v-if="isVideoModalOpen" class="video-modal-overlay" @click.self="isVideoModalOpen = false">
          <div class="video-modal-content">
            <button class="modal-close" @click="isVideoModalOpen = false">
              <ion-icon name="close-outline"></ion-icon>
            </button>
            <div class="video-responsive">
              <iframe 
                width="560" 
                height="315" 
                src="https://www.youtube.com/embed/dQw4w9WgXcQ?autoplay=1" 
                title="YouTube video player" 
                frameborder="0" 
                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" 
                allowfullscreen
              ></iframe>
            </div>
          </div>
        </div>
      </transition>
    </section>

    <!-- Value Proposition Section -->
    <section class="section section-light pb-0" style="margin-top: -80px; position: relative; z-index: 10;">
      <div class="container">
        <div class="daring-value-grid">
          <div class="daring-value-card">
            <div class="daring-icon-wrapper">
              <div class="daring-icon-bg"></div>
              <ion-icon name="trending-up-outline"></ion-icon>
            </div>
            <h3>25+ Años de Experiencia del equipo</h3>
            <p>Líderes en consultoría de ingeniería y gestión integral, construyendo confianza sólida en América Latina.</p>
          </div>
          <div class="daring-value-card">
            <div class="daring-icon-wrapper">
              <div class="daring-icon-bg"></div>
              <ion-icon name="people-outline"></ion-icon>
            </div>
            <h3>Equipo Especializado</h3>
            <p>Más de 50 profesionales trabajando en equipo con nuestros clientes, compartiendo el compromiso por la excelencia.</p>
          </div>
          <div class="daring-value-card">
            <div class="daring-icon-wrapper">
              <div class="daring-icon-bg"></div>
              <ion-icon name="trophy-outline"></ion-icon>
            </div>
            <h3>Proyectos realizados</h3>
            <p>Impacto positivo y real en diversos proyectos de gran envergadura en comunidades y empresas de los sectores minero, energético e industrial a nivel regional.</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Services Overview -->
    <section class="section services-bento-section">
      <div class="services-video-banner">
        <video autoplay muted loop playsinline preload="auto">
          <source src="/vid/servicios.mov" type="video/mp4">
        </video>
        <div class="services-video-overlay">
          <span class="services-label">Lo que hacemos</span>
          <h2 class="services-bento-title">Nuestros Servicios</h2>
        </div>
        <div class="services-bento-header">
          <div></div>
          <RouterLink to="/servicios" class="btn btn-outline-blue services-cta-btn">Ver todos <ion-icon name="arrow-forward-outline"></ion-icon></RouterLink>
        </div>
      </div>
      <div class="container">
        <div class="bento-grid">
          <RouterLink :to="`/servicios#${mainServices[0].id}`" class="bento-card bento-wide bento-dark">
            <span class="bento-num">01</span>
            <ion-icon name="construct-outline" class="bento-icon"></ion-icon>
            <h3>{{ mainServices[0].title }}</h3>
            <p>{{ mainServices[0].description }}</p>
            <span class="bento-arrow"><ion-icon name="arrow-forward-outline"></ion-icon></span>
          </RouterLink>

          <RouterLink :to="`/servicios#${mainServices[1].id}`" class="bento-card bento-accent">
            <span class="bento-num">02</span>
            <ion-icon name="shield-checkmark-outline" class="bento-icon"></ion-icon>
            <h3>{{ mainServices[1].title }}</h3>
            <p>{{ mainServices[1].description }}</p>
            <span class="bento-arrow"><ion-icon name="arrow-forward-outline"></ion-icon></span>
          </RouterLink>

          <RouterLink :to="`/servicios#${mainServices[2].id}`" class="bento-card">
            <span class="bento-num">03</span>
            <ion-icon name="analytics-outline" class="bento-icon"></ion-icon>
            <h3>{{ mainServices[2].title }}</h3>
            <p>{{ mainServices[2].description }}</p>
            <span class="bento-arrow"><ion-icon name="arrow-forward-outline"></ion-icon></span>
          </RouterLink>

          <RouterLink :to="`/servicios#${mainServices[3].id}`" class="bento-card">
            <span class="bento-num">04</span>
            <ion-icon name="school-outline" class="bento-icon"></ion-icon>
            <h3>{{ mainServices[3].title }}</h3>
            <p>{{ mainServices[3].description }}</p>
            <span class="bento-arrow"><ion-icon name="arrow-forward-outline"></ion-icon></span>
          </RouterLink>

          <!-- Message Card (Presencia Regional) -->
          <div class="bento-message message-blue">
            <div class="message-content">
              <ion-icon name="earth-outline" class="message-icon"></ion-icon>
              <h4>Presencia Regional</h4>
              <p>Operaciones y soporte técnico especializado en todo el territorio nacional.</p>
            </div>
          </div>

          <RouterLink :to="`/servicios#${mainServices[4].id}`" class="bento-card bento-wide">
            <span class="bento-num">05</span>
            <ion-icon name="people-circle-outline" class="bento-icon"></ion-icon>
            <h3>{{ mainServices[4].title }}</h3>
            <p>{{ mainServices[4].description }}</p>
            <span class="bento-arrow"><ion-icon name="arrow-forward-outline"></ion-icon></span>
          </RouterLink>

          <RouterLink :to="`/servicios#${mainServices[5].id}`" class="bento-card">
            <span class="bento-num">06</span>
            <ion-icon name="hardware-chip-outline" class="bento-icon"></ion-icon>
            <h3>{{ mainServices[5].title }}</h3>
            <p>{{ mainServices[5].description }}</p>
            <span class="bento-arrow"><ion-icon name="arrow-forward-outline"></ion-icon></span>
          </RouterLink>

          <!-- Message Card (Excelencia Garantizada) - Moved to Start of Row -->
          <div class="bento-message">
            <div class="message-content">
              <ion-icon name="ribbon-outline" class="message-icon"></ion-icon>
              <h4>Excelencia Garantizada</h4>
              <p>Comprometidos con la calidad y seguridad en cada etapa de su proyecto.</p>
            </div>
          </div>

          <RouterLink :to="`/servicios#${mainServices[6].id}`" class="bento-card">
            <span class="bento-num">07</span>
            <ion-icon name="cart-outline" class="bento-icon"></ion-icon>
            <h3>{{ mainServices[6].title }}</h3>
            <p>{{ mainServices[6].description }}</p>
            <span class="bento-arrow"><ion-icon name="arrow-forward-outline"></ion-icon></span>
          </RouterLink>

          <RouterLink :to="`/servicios#${mainServices[7].id}`" class="bento-card bento-accent">
            <span class="bento-num">08</span>
            <ion-icon name="git-network-outline" class="bento-icon"></ion-icon>
            <h3>{{ mainServices[7].title }}</h3>
            <p>{{ mainServices[7].description }}</p>
            <span class="bento-arrow"><ion-icon name="arrow-forward-outline"></ion-icon></span>
          </RouterLink>
        </div>
      </div>
    </section>

    <!-- How We Work Section -->
    <section class="process-section-v2">
      <div class="process-glow"></div>
      <div class="container">
        <div class="section-header text-center">
          <span class="process-label">Nuestro Método</span>
          <h2 class="section-title text-white">Cómo Trabajamos</h2>
          <p class="section-subtitle text-blue-100">Un proceso estructurado para garantizar el éxito de cada proyecto.</p>
        </div>
        
        <div class="process-timeline-v2">
          <div class="process-step-v2">
            <div class="step-icon-wrapper">
              <ion-icon name="search-outline"></ion-icon>
              <div class="step-number-v2">01</div>
            </div>
            <div class="step-info-v2">
              <h3>Diagnóstico</h3>
              <p>Evaluamos su situación actual y necesidades específicas para establecer objetivos claros.</p>
            </div>
            <div class="step-connector"></div>
          </div>

          <div class="process-step-v2">
            <div class="step-icon-wrapper">
              <ion-icon name="map-outline"></ion-icon>
              <div class="step-number-v2">02</div>
            </div>
            <div class="step-info-v2">
              <h3>Planificación</h3>
              <p>Diseñamos una estrategia personalizada, optimizando recursos y tiempos de ejecución.</p>
            </div>
            <div class="step-connector"></div>
          </div>

          <div class="process-step-v2">
            <div class="step-icon-wrapper">
              <ion-icon name="rocket-outline"></ion-icon>
              <div class="step-number-v2">03</div>
            </div>
            <div class="step-info-v2">
              <h3>Implementación</h3>
              <p>Ejecutamos con supervisión técnica especializada y reportabilidad constante.</p>
            </div>
            <div class="step-connector"></div>
          </div>

          <div class="process-step-v2">
            <div class="step-icon-wrapper">
              <ion-icon name="checkmark-circle-outline"></ion-icon>
              <div class="step-number-v2">04</div>
            </div>
            <div class="step-info-v2">
              <h3>Evaluación</h3>
              <p>Medimos resultados finales y garantizamos la calidad continua del servicio.</p>
            </div>
          </div>
        </div>
      </div>
    </section>


    <!-- Projects/Results Section -->
    <section class="projects-section-v2">
      <div class="container">
        <div class="projects-header-v2">
          <div class="header-left">
            <span class="projects-label">Éxito en Terreno</span>
            <h2 class="projects-title-v2">Proyectos <span class="text-highlight">Destacados</span></h2>
          </div>
          <RouterLink to="/proyectos" class="btn-text-icon">Explorar portafolio <ion-icon name="arrow-forward-outline"></ion-icon></RouterLink>
        </div>

        <div class="projects-grid-v2">
          <div class="project-card-v2">
            <div class="project-image-wrapper">
              <img src="https://images.unsplash.com/photo-1578319439584-104c94d37305?w=800&auto=format" alt="Exploración Minera" class="project-img-v2">
              <div class="project-overlay-v2">
                <span class="project-tag-v2">Minería</span>
                <h3>Supervisión Técnica Integral</h3>
                <p>Gestión de proyectos mineros de gran escala con estándares internacionales.</p>
                <RouterLink to="/proyectos" class="project-link-v2">Ver detalles <ion-icon name="add-outline"></ion-icon></RouterLink>
              </div>
            </div>
          </div>

          <div class="project-card-v2">
            <div class="project-image-wrapper">
              <img src="https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=800&auto=format" alt="Sistema HSE" class="project-img-v2">
              <div class="project-overlay-v2">
                <span class="project-tag-v2">HSE</span>
                <h3>Gestión de Seguridad Industrial</h3>
                <p>Implementación de sistemas ISO 45001 en entornos operativos complejos.</p>
                <RouterLink to="/proyectos" class="project-link-v2">Ver detalles <ion-icon name="add-outline"></ion-icon></RouterLink>
              </div>
            </div>
          </div>

          <div class="project-card-v2">
            <div class="project-image-wrapper">
              <img src="https://images.unsplash.com/photo-1531482615713-2afd69097998?w=800&auto=format" alt="Gestión Social" class="project-img-v2">
              <div class="project-overlay-v2">
                <span class="project-tag-v2">Social</span>
                <h3>Relacionamiento Comunitario</h3>
                <p>Programas de sostenibilidad e inversión social para el desarrollo mutuo.</p>
                <RouterLink to="/proyectos" class="project-link-v2">Ver detalles <ion-icon name="add-outline"></ion-icon></RouterLink>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>


    <!-- Testimonials Section -->
    <!--section class="testimonials-section-v2">
      <div class="testimonials-pattern"></div>
      <div class="container">
        <div class="section-header text-center">
          <span class="testimonials-label">Confianza Real</span>
          <h2 class="section-title">Lo Que Dicen Nuestros <span class="text-highlight">Clientes</span></h2>
          <p class="section-subtitle">Testimonios de empresas líderes que confían en nuestra gestión.</p>
        </div>
        
        <div class="testimonials-grid-v2">
          <div class="testimonial-card-v2" v-for="(testimonial, index) in testimonials" :key="index">
            <div class="quote-icon-wrapper">
              <ion-icon name="quote"></ion-icon>
            </div>
            <div class="stars-v2">
              <ion-icon name="star"></ion-icon>
              <ion-icon name="star"></ion-icon>
              <ion-icon name="star"></ion-icon>
              <ion-icon name="star"></ion-icon>
              <ion-icon name="star"></ion-icon>
            </div>
            <p class="testimonial-text-v2">"{{ testimonial.quote }}"</p>
            <div class="author-v2">
              <div class="author-avatar">
                <ion-icon name="person-circle-outline"></ion-icon>
              </div>
              <div class="author-info">
                <h4>{{ testimonial.name }}</h4>
                <p>{{ testimonial.role }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section-->

    <!-- FAQ Section -->
    <section class="faq-section-v2">
      <div class="container">
        <div class="section-header text-center">
          <span class="faq-label">Centro de Ayuda</span>
          <h2 class="section-title">Preguntas <span class="text-highlight">Frecuentes</span></h2>
          <p class="section-subtitle">Resolvemos sus dudas principales sobre nuestros procesos y cobertura.</p>
        </div>
        
        <div class="faq-accordion-v2">
          <div 
            v-for="(faq, index) in faqs" 
            :key="index" 
            class="faq-item-v2" 
            :class="{ active: activeFaq === index }"
          >
            <button class="faq-header-v2" @click="toggleFaq(index)">
              <span>{{ faq.question }}</span>
              <ion-icon name="chevron-down-outline" class="faq-icon"></ion-icon>
            </button>
            <div class="faq-body-v2">
              <div class="faq-content-v2">
                <p>{{ faq.answer }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- CTA Final Section -->
    <section class="cta-dark">
      <div class="container text-center">
        <h2>¿Listo para potenciar tu proyecto?</h2>
        <p>Contáctanos hoy y descubre cómo podemos ayudarte</p>
        <div class="cta-buttons mt-5">
          <RouterLink to="/contacto" class="btn btn-primary btn-large">Solicitar Consulta Gratuita <i class="fas fa-arrow-right ml-2"></i></RouterLink>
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
      isVideoModalOpen: false,
      activeFaq: 0,
      faqs: [
        {
          question: '¿Qué sectores industriales atienden?',
          answer: 'Especializamos nuestra consultoría en los sectores de minería, energía, hidrocarburos, construcción a gran escala e infraestructura industrial, tanto a nivel nacional como internacional.'
        },
        {
          question: '¿Cómo es el proceso de inicio de un proyecto?',
          answer: 'Iniciamos con una fase de diagnóstico gratuito donde evaluamos sus necesidades críticas. Posteriormente, presentamos una propuesta técnica y económica personalizada que se ajusta a sus requerimientos específicos.'
        },
        {
          question: '¿Cuentan con presencia internacional y en provincias?',
          answer: 'Sí, tenemos una red logística y técnica que nos permite operar en todo el territorio nacional (Perú) y contamos con alianzas estratégicas para proyectos en Bolivia, Colombia y otros países de Latinoamérica.'
        },
        {
          question: '¿Bajo qué estándares de calidad trabajan?',
          answer: 'Nuestros servicios están alineados con los más altos estándares internacionales, incluyendo certificaciones ISO 45001 (Seguridad), ISO 14001 (Medio Ambiente) e ISO 9001 (Calidad), además de las regulaciones locales vigentes.'
        }
      ],
      mainServices: [
        {
          id: 'ingenieria',
          number: '01',
          title: 'Ingeniería y Consultoría Técnica',
          description: 'Diseño, desarrollo, evaluación y gestión de proyectos de ingeniería en los sectores minero, energético e infraestructura, incluyendo estudios y gerenciamiento.',
          image: 'https://images.unsplash.com/photo-1581091226033-d5c48150dbaa?w=600&auto=format'
        },
        {
          id: 'hse',
          number: '02',
          title: 'Seguridad, Salud Ocupacional y Medio Ambiente',
          description: 'Diseño e implementación de sistemas de gestión (ISO 45001, 14001, 9001), y supervisión técnica HSE en campo y gabinete conforme a la normativa vigente.',
          image: 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=600&auto=format'
        },
        {
          id: 'riesgos',
          number: '03',
          title: 'Gestión de Riesgos y Cumplimiento Normativo',
          description: 'Evaluación de riesgos críticos, matrices IPERC, cumplimiento normativo y desarrollo de controles operacionales especializados.',
          image: 'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=600&auto=format'
        },
        {
          id: 'capacitacion',
          number: '04',
          title: 'Capacitación y Entrenamiento',
          description: 'Programas de formación especializada para potenciar las capacidades técnicas, operativas y de seguridad de tu equipo de trabajo.',
          image: 'https://images.unsplash.com/photo-1524178232363-1fb2b075b655?w=600&auto=format'
        },
        {
          id: 'gestion-social',
          number: '05',
          title: 'Gestión Social, Relacionamiento Comunitario y Sostenibilidad',
          description: 'Estrategias de relacionamiento comunitario, prevención de conflictos, gestión de stakeholders y programas de inversión social sostenible.',
          image: 'https://images.unsplash.com/photo-1528605248644-14dd04022da1?w=600&auto=format'
        },
        {
          id: 'operaciones',
          number: '06',
          title: 'Operaciones Especiales y Soporte Técnico',
          description: 'Asistencia especializada en terreno, evaluaciones rápidas, mantenimiento y diagnósticos precisos del desempeño operativo de socios.',
          image: 'https://images.unsplash.com/photo-1504307651254-35680f35aa9e?w=600&auto=format'
        },
        {
          id: 'comercializacion',
          number: '07',
          title: 'Comercialización y Tecnología',
          description: 'Implementación de soluciones tecnológicas y estratégicas para optimizar la cadena de valor y el abastecimiento de tus proyectos.',
          image: 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=600&auto=format'
        },
        {
          id: 'alianzas',
          number: '08',
          title: 'Alianzas y Contratación',
          description: 'Supervisión de empresas contratistas, evaluaciones de calidad, compras y formación de alianzas estratégicas para cada etapa del proyecto.',
          image: 'https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=600&auto=format'
        }
      ],

      testimonials: [
        {
          quote: 'Antares ha sido fundamental para mejorar nuestros estándares de seguridad. Su equipo es profesional y comprometido.',
          name: 'Ing. Carlos Mendoza',
          role: 'Gerente General, Empresa Minera'
        },
        {
          quote: 'La supervisión técnica y el apoyo en terreno han sido clave para el éxito de nuestro proyecto.',
          name: 'Dra. María García',
          role: 'Directora de Proyectos, Sector Energético'
        },
        {
          quote: 'Antares entiende nuestras necesidades específicas y ofrece soluciones reales y medibles.',
          name: 'Arq. Roberto Silva',
          role: 'Jefe de Operaciones, Infraestructura'
        }
      ]
    }
  },
  computed: {},
  methods: {
    toggleFaq(index) {
      this.activeFaq = this.activeFaq === index ? null : index
    }
  }
}
</script>

<style scoped>
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap');

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

.home {
  font-family: 'Inter', sans-serif;
  color: #1e293b;
  line-height: 1.5;
  background: #ffffff;
}

.container {
  max-width: 1440px;
  margin: 0 auto;
  padding: 0 40px;
}

.text-center { text-align: center; }
.mt-auto { margin-top: auto; }
.mt-5 { margin-top: 3rem; }
.mb-4 { margin-bottom: 1.5rem; }
.mb-5 { margin-bottom: 3rem; }
.ml-2 { margin-left: 0.5rem; }
.text-slate-500 { color: #64748b; }
.text-slate-600 { color: #475569; }

/* Base Buttons */
.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 12px 28px;
  border-radius: 8px;
  font-weight: 600;
  text-decoration: none;
  transition: all 0.2s ease-in-out;
  font-size: 0.95rem;
  cursor: pointer;
  border: 1px solid transparent;
}

.btn-primary {
  background: #2563eb;
  color: #ffffff;
  box-shadow: 0 4px 14px rgba(37, 99, 235, 0.3);
}

.btn-primary:hover {
  background: #1d4ed8;
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);
}

.btn-outline {
  background: rgba(255, 255, 255, 0.1);
  color: #ffffff;
  border-color: rgba(255, 255, 255, 0.3);
  backdrop-filter: blur(10px);
}

.btn-outline:hover {
  background: rgba(255, 255, 255, 0.2);
  border-color: rgba(255, 255, 255, 0.4);
}

.btn-outline-blue {
  background: #ffffff;
  color: #0f172a;
  border-color: #cbd5e1;
  box-shadow: 0 2px 4px rgba(0,0,0,0.02);
}

.btn-outline-blue:hover {
  background: #f8fafc;
  border-color: #94a3b8;
}

.btn-large {
  padding: 14px 36px;
  font-size: 1.05rem;
}

/* Section styling */
.section {
  padding: 100px 0;
}

.pb-0 { padding-bottom: 0; }

.section-light { background: #ffffff; }
.section-gray { background: #f8fafc; }
.border-top { border-top: 1px solid #f1f5f9; }
.border-bottom { border-bottom: 1px solid #f1f5f9; }

.section-title {
  font-size: 2.25rem;
  font-weight: 800;
  color: #0f172a;
  margin-bottom: 0.75rem;
  letter-spacing: -0.02em;
}

.section-subtitle {
  font-size: 1.125rem;
  color: #64748b;
  max-width: 600px;
  margin: 0 auto 3.5rem;
}

/* Hero Section */
.hero-dark {
  position: relative;
  overflow: hidden;
  padding: 180px 0 140px;
  min-height: 90vh;
  display: flex;
  align-items: center;
}

.hero-video {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
  z-index: 0;
}

.hero-overlay {
  position: absolute;
  inset: 0;
  background: linear-gradient(135deg, rgba(11, 17, 33, 0.92) 0%, rgba(30, 58, 138, 0.8) 100%);
  z-index: 1;
}

.hero-container {
  position: relative;
  z-index: 2;
}

.hero-grid {
  display: grid;
  grid-template-columns: 1.2fr 0.8fr;
  gap: 4rem;
  align-items: center;
}

.hero-text {
  text-align: left;
}

.hero-label {
  display: inline-block;
  font-size: 0.85rem;
  font-weight: 700;
  color: #3b82f6;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin-bottom: 1.5rem;
}

.hero-text h1 {
  font-size: 4.5rem;
  font-weight: 800;
  color: #ffffff;
  line-height: 1.1;
  margin-bottom: 1.5rem;
  letter-spacing: -0.04em;
}

.text-highlight {
  background: linear-gradient(135deg, #60a5fa 0%, #2563eb 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
}

.hero-description {
  font-size: 1.25rem;
  color: #cbd5e1;
  margin-bottom: 2.5rem;
  max-width: 600px;
  line-height: 1.6;
}

.hero-buttons {
  display: flex;
  gap: 1rem;
  flex-wrap: wrap;
}

/* Video Wrapper */
.hero-video-wrapper {
  position: relative;
  align-self: flex-end; /* Move to the bottom of the grid row */
  display: flex;
  justify-content: flex-end;
}

.video-thumbnail-container {
  position: relative;
  cursor: pointer;
  transition: transform 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
  max-width: 380px; /* Smaller width */
  width: 100%;
}

.video-thumbnail-container:hover {
  transform: scale(1.05);
}

.video-thumbnail {
  width: 100%;
  aspect-ratio: 16/9; /* Less tall */
  background-size: cover;
  background-position: center;
  border-radius: 20px;
  border: 1px solid rgba(255, 255, 255, 0.15);
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
  box-shadow: 0 20px 40px rgba(0, 0, 0, 0.6);
}

.play-button {
  width: 60px; /* Smaller button */
  height: 60px;
  background: #2563eb;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #ffffff;
  font-size: 1.8rem;
  box-shadow: 0 0 0 0 rgba(37, 99, 235, 0.6);
  animation: pulse 2s infinite;
}

@keyframes pulse {
  0% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(37, 99, 235, 0.7); }
  70% { transform: scale(1); box-shadow: 0 0 0 15px rgba(37, 99, 235, 0); }
  100% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(37, 99, 235, 0); }
}

.video-caption {
  margin-top: 1rem;
  display: flex;
  flex-direction: column;
  gap: 0.15rem;
}

.caption-action {
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.caption-title {
  color: #ffffff;
  font-size: 1rem;
  font-weight: 700;
}

.caption-arrow {
  color: #3b82f6;
  font-size: 1.1rem;
  transition: transform 0.3s ease;
}

.video-thumbnail-container:hover .caption-arrow {
  transform: translateX(5px);
}

.caption-subtitle {
  color: #94a3b8;
  font-size: 0.85rem;
}

/* Video Modal */
.video-modal-overlay {
  position: fixed;
  inset: 0;
  background: rgba(11, 17, 33, 0.95);
  backdrop-filter: blur(8px);
  z-index: 10000;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.video-modal-content {
  width: 100%;
  max-width: 900px;
  position: relative;
}

.modal-close {
  position: absolute;
  top: -50px;
  right: 0;
  background: none;
  border: none;
  color: #ffffff;
  font-size: 2.5rem;
  cursor: pointer;
  transition: transform 0.3s ease;
}

.modal-close:hover {
  transform: rotate(90deg);
}

.video-responsive {
  position: relative;
  padding-bottom: 56.25%; /* 16:9 */
  height: 0;
  overflow: hidden;
  border-radius: 12px;
  box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
}

.video-responsive iframe {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
}

.fade-enter-active, .fade-leave-active { transition: opacity 0.4s ease; }
.fade-enter-from, .fade-leave-to { opacity: 0; }

@media (max-width: 1024px) {
  .hero-grid {
    grid-template-columns: 1fr;
    gap: 3rem;
  }
  .hero-text { text-align: center; }
  .hero-description { margin-left: auto; margin-right: auto; }
  .hero-buttons { justify-content: center; }
  .hero-text h1 { font-size: 3.5rem; }
  .hero-video-wrapper { max-width: 500px; margin: 0 auto; }
}

/* Daring Value Grid */
.daring-value-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2.5rem;
  position: relative;
  margin-top: -40px; /* Pull it slightly up to break out of its container */
}

.daring-value-card {
  position: relative;
  background: #ffffff;
  padding: 3.5rem 3rem;
  border-radius: 2px;
  border-top-left-radius: 40px;
  border-bottom-right-radius: 40px;
  box-shadow: 0 15px 35px rgba(15, 23, 42, 0.06);
  border: 1px solid #f1f5f9;
  transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
  z-index: 1;
}

.daring-value-card:hover {
  transform: translateY(-8px);
  box-shadow: 0 20px 40px rgba(15, 23, 42, 0.1), inset 0 -4px 0 #2563eb;
  border-color: #e2e8f0;
}

.daring-icon-wrapper {
  margin-bottom: 2.5rem;
  position: relative;
  display: inline-block;
}

.daring-icon-bg {
  position: absolute;
  top: -10px;
  left: -15px;
  width: 60px;
  height: 60px;
  background: #e0e7ff;
  transform: skew(-15deg);
  border-radius: 8px;
  z-index: 0;
  transition: all 0.4s ease;
}

.daring-icon-wrapper ion-icon {
  position: relative;
  font-size: 2.5rem;
  color: #1d4ed8;
  z-index: 1;
  transition: all 0.4s ease;
}

.daring-value-card:hover .daring-icon-bg {
  transform: skew(0deg) scale(1.15) rotate(10deg);
  background: #2563eb;
}

.daring-value-card:hover .daring-icon-wrapper ion-icon {
  color: #ffffff;
  transform: scale(1.1);
}

.daring-value-card h3 {
  font-size: 1.4rem;
  font-weight: 800;
  color: #0f172a;
  margin-bottom: 1rem;
  position: relative;
  z-index: 1;
}

.daring-value-card p {
  color: #64748b;
  font-size: 1.05rem;
  line-height: 1.6;
  position: relative;
  z-index: 1;
}

/* ── Services Bento Grid ─────────────────────────────── */
.services-bento-section {
  background: #f8fafc;
  padding-top: 0;
}

.services-video-banner {
  position: relative;
  width: 100%;
  height: 420px;
  overflow: hidden;
  margin-bottom: 3rem;
  margin-top: 3rem;
}

.services-video-banner video {
  width: 100%;
  height: 100%;
  object-fit: cover;
  display: block;
}

.services-video-overlay {
  position: absolute;
  inset: 0;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, rgba(11, 17, 33, 0.92) 0%, rgba(30, 58, 138, 0.8) 100%);
  gap: 0.5rem;
}

.services-video-overlay .services-label {
  color: rgba(255, 255, 255, 0.85);
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.12em;
  text-transform: uppercase;
}

.services-video-overlay .services-bento-title {
  color: #ffffff;
  font-size: 2.5rem;
  font-weight: 700;
  margin: 0;
  text-align: center;
}

.services-bento-header {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  margin-bottom: 3rem;
  flex-wrap: wrap;
  gap: 1rem;
}

.services-label {
  display: inline-block;
  font-size: 0.78rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #2563eb;
  margin-bottom: 0.5rem;
}

.services-bento-title {
  font-size: 2.8rem;
  font-weight: 800;
  color: #0f172a;
  line-height: 1.1;
  letter-spacing: -0.03em;
}

.services-cta-btn {
  flex-shrink: 0;
  display: inline-flex;
  align-items: center;
  gap: 0.4rem;
}

/* Bento Grid layout */
.bento-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  grid-auto-rows: minmax(220px, auto);
  gap: 1.25rem;
}

/* Base card */
.bento-card {
  position: relative;
  background: #ffffff;
  border-radius: 4px;
  border-top-right-radius: 32px;
  border-bottom-left-radius: 32px;
  padding: 2.5rem 2rem;
  border: 1px solid #e8edf4;
  display: flex;
  flex-direction: column;
  gap: 1rem;
  overflow: hidden;
  text-decoration: none;
  color: inherit;
  transition: all 0.35s cubic-bezier(0.175, 0.885, 0.32, 1.275);
}

.bento-card:hover {
  transform: translateY(-6px);
  box-shadow: 0 20px 40px rgba(15, 23, 42, 0.1);
}

/* Wide card spans 2 columns */
.bento-wide {
  grid-column: span 2;
}

/* Dark card */
.bento-dark {
  background: #0b1121;
  border-color: #1e293b;
}

.bento-dark h3 { 
  color: #ffffff !important; 
}

.bento-dark p { 
  color: #94a3b8 !important; 
}

.bento-dark .bento-num { color: #334155; }
.bento-dark .bento-icon { color: #60a5fa; }
.bento-dark .bento-arrow { background: #1e3a8a; color: #60a5fa; }
.bento-dark:hover { box-shadow: 0 20px 40px rgba(0,0,0,0.35); }

/* Accent card */
.bento-accent {
  background: linear-gradient(135deg, #1d4ed8 0%, #0ea5e9 100%);
  border-color: transparent;
}

.bento-accent h3 { 
  color: #ffffff !important; 
}

.bento-accent p { 
  color: rgba(255, 255, 255, 0.9) !important; 
}

.bento-accent .bento-num { color: rgba(255, 255, 255, 0.3); }
.bento-accent .bento-icon { color: #ffffff; }
.bento-accent .bento-arrow { background: rgba(255, 255, 255, 0.2); color: #ffffff; }
.bento-accent:hover { box-shadow: 0 20px 40px rgba(29,78,216,0.4); }

/* Message Cards for filling gaps */
.bento-message {
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 2.5rem;
  background: #f1f5f9;
  border-radius: 4px;
  border-top-right-radius: 32px;
  border-bottom-left-radius: 32px;
  text-align: center;
  border: 1px dashed #cbd5e1;
}

.message-blue {
  background: #eff6ff;
  border-color: #bfdbfe;
}

.message-icon {
  font-size: 2.5rem;
  color: #2563eb;
  margin-bottom: 1rem;
  opacity: 0.8;
}

.message-content h4 {
  font-size: 1.1rem;
  font-weight: 700;
  color: #0f172a;
  margin-bottom: 0.5rem;
}

.message-content p {
  font-size: 0.9rem;
  color: #64748b;
  line-height: 1.4;
}

/* Number badge */
.bento-num {
  font-size: 0.75rem;
  font-weight: 800;
  letter-spacing: 2px;
  color: #cbd5e1;
  line-height: 1;
}

/* Icon */
.bento-icon {
  font-size: 2.4rem;
  color: #2563eb;
  margin-bottom: 0.25rem;
  transition: transform 0.3s ease;
}

.bento-card:hover .bento-icon {
  transform: scale(1.15) rotate(-5deg);
}

/* Title */
.bento-card h3 {
  font-size: 1.15rem;
  font-weight: 700;
  color: #0f172a;
  line-height: 1.3;
  margin: 0;
}

/* Description */
.bento-card p {
  font-size: 0.9rem;
  color: #64748b;
  line-height: 1.6;
  margin: 0;
  flex-grow: 1;
}

/* Arrow chip */
.bento-arrow {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 34px;
  height: 34px;
  border-radius: 50%;
  background: #eff6ff;
  color: #2563eb;
  font-size: 1rem;
  margin-top: auto;
  transition: transform 0.3s ease, background 0.3s ease;
  align-self: flex-start;
}

.bento-card:hover .bento-arrow {
  transform: translateX(4px);
  background: #2563eb;
  color: #ffffff;
}

@media (max-width: 900px) {
  .bento-grid {
    grid-template-columns: 1fr 1fr;
  }
  .bento-wide {
    grid-column: span 2;
  }
  .services-bento-title { font-size: 2rem; }
}

@media (max-width: 640px) {
  .bento-grid {
    grid-template-columns: 1fr;
  }
  .bento-wide {
    grid-column: span 1;
  }
}

/* Process Grid */
.process-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
  gap: 2rem;
}

.process-card {
  background: #ffffff;
  padding: 2.5rem 2rem;
  border-radius: 16px;
  border: 1px solid #e2e8f0;
  text-align: center;
  transition: all 0.3s ease;
}

.process-card:hover {
  border-color: #93c5fd;
  box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.05);
}

.step-badge {
  width: 56px;
  height: 56px;
  margin: 0 auto 1.5rem;
  background: #f8fafc;
  border: 2px solid #e2e8f0;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.25rem;
  font-weight: 800;
  color: #2563eb;
}

.process-card h3 {
  font-size: 1.15rem;
  font-weight: 700;
  color: #0f172a;
  margin-bottom: 0.75rem;
}

.process-card p {
  color: #64748b;
  font-size: 0.95rem;
}


/* Projects Grid */
.projects-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2rem;
}

.project-card {
  background: #ffffff;
  border-radius: 16px;
  overflow: hidden;
  border: 1px solid #f1f5f9;
  transition: all 0.3s ease;
}

.project-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.05);
}

.project-image {
  height: 180px;
  width: 100%;
}

.project-content {
  padding: 1.5rem;
}

.project-content h3 {
  font-size: 1.25rem;
  font-weight: 700;
  color: #0f172a;
  margin-bottom: 0.5rem;
}

.project-content p {
  color: #64748b;
  font-size: 0.95rem;
  margin-bottom: 1.25rem;
}

.project-tag {
  display: inline-block;
  background: #eff6ff;
  color: #2563eb;
  padding: 4px 12px;
  border-radius: 20px;
  font-size: 0.8rem;
  font-weight: 600;
}


/* Testimonials */
.testimonials-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2rem;
}

.testimonial-card {
  background: #ffffff;
  padding: 2.5rem;
  border-radius: 16px;
  border: 1px solid #f1f5f9;
  box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.02);
}

.stars {
  color: #f59e0b;
  margin-bottom: 1rem;
  font-size: 0.9rem;
}

.testimonial-text {
  color: #475569;
  font-size: 1rem;
  line-height: 1.6;
  margin-bottom: 1.5rem;
  font-style: italic;
}

.testimonial-author h4 {
  color: #0f172a;
  font-weight: 700;
  font-size: 1rem;
}

.testimonial-author p {
  color: #64748b;
  font-size: 0.85rem;
}

/* FAQ Grid */
.faq-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 1.5rem;
}

.faq-card {
  background: #f8fafc;
  padding: 2rem;
  border-radius: 12px;
  border: 1px solid #e2e8f0;
}

.faq-card h4 {
  color: #0f172a;
  font-size: 1.1rem;
  font-weight: 600;
  margin-bottom: 0.75rem;
}

.faq-card p {
  color: #64748b;
  font-size: 0.95rem;
  line-height: 1.6;
}

/* CTA Final Section */
.cta-dark {
  background: #0b1121;
  padding: 100px 0;
  color: #ffffff;
  position: relative;
  overflow: hidden;
}

.cta-dark::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 1px;
  background: linear-gradient(90deg, transparent, rgba(37, 99, 235, 0.5), transparent);
}

.cta-dark h2 {
  font-size: 2.5rem;
  font-weight: 800;
  margin-bottom: 1rem;
}

.cta-dark p {
  font-size: 1.15rem;
  color: #94a3b8;
}

/* Process Section V2 */
.process-section-v2 {
  position: relative;
  background: linear-gradient(135deg, #060b18 0%, #0c1e3d 100%);
  padding: 120px 0;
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

.text-white { color: #ffffff !important; }
.text-blue-100 { color: #cbd5e1 !important; }

.process-label {
  display: inline-block;
  font-size: 0.85rem;
  font-weight: 700;
  color: #3b82f6;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin-bottom: 1rem;
}

.process-timeline-v2 {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 2rem;
  margin-top: 4rem;
  position: relative;
}

.process-step-v2 {
  position: relative;
  display: flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
  z-index: 1;
}

.step-icon-wrapper {
  width: 90px;
  height: 90px;
  background: rgba(255, 255, 255, 0.03);
  border: 1px solid rgba(255, 255, 255, 0.1);
  border-radius: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 2.5rem;
  color: #3b82f6;
  margin-bottom: 2rem;
  position: relative;
  backdrop-filter: blur(10px);
  transition: all 0.4s ease;
}

.process-step-v2:hover .step-icon-wrapper {
  background: rgba(37, 99, 235, 0.1);
  border-color: #3b82f6;
  transform: translateY(-5px);
  color: #ffffff;
  box-shadow: 0 15px 30px rgba(0, 0, 0, 0.2);
}

.step-number-v2 {
  position: absolute;
  top: -10px;
  right: -10px;
  width: 32px;
  height: 32px;
  background: #2563eb;
  color: #ffffff;
  border-radius: 8px;
  font-size: 0.85rem;
  font-weight: 800;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.4);
}

.step-info-v2 h3 {
  color: #ffffff;
  font-size: 1.25rem;
  font-weight: 700;
  margin-bottom: 0.75rem;
}

.step-info-v2 p {
  color: #94a3b8;
  font-size: 0.95rem;
  line-height: 1.6;
}

.step-connector {
  position: absolute;
  top: 45px;
  left: calc(50% + 45px);
  width: calc(100% - 90px);
  height: 2px;
  background: linear-gradient(90deg, rgba(59, 130, 246, 0.5), transparent);
  z-index: -1;
}

@media (max-width: 1024px) {
  .process-timeline-v2 {
    grid-template-columns: repeat(2, 1fr);
    gap: 4rem 2rem;
  }
  .step-connector {
    display: none;
  }
}

@media (max-width: 640px) {
  .process-timeline-v2 {
    grid-template-columns: 1fr;
  }
}

/* FAQ Accordion V2 */
.faq-section-v2 {
  padding: 120px 0;
  background: #ffffff;
}

.faq-label {
  display: inline-block;
  font-size: 0.85rem;
  font-weight: 700;
  color: #2563eb;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin-bottom: 1rem;
}

.faq-accordion-v2 {
  max-width: 800px;
  margin: 4rem auto 0;
}

.faq-item-v2 {
  background: #ffffff;
  border: 1px solid #e8edf4;
  border-radius: 16px;
  margin-bottom: 1rem;
  overflow: hidden;
  transition: all 0.3s ease;
}

.faq-item-v2:hover {
  border-color: #bfdbfe;
  box-shadow: 0 4px 12px rgba(15, 23, 42, 0.03);
}

.faq-item-v2.active {
  border-color: #2563eb;
  box-shadow: 0 10px 30px rgba(37, 99, 235, 0.08);
}

.faq-header-v2 {
  width: 100%;
  padding: 1.5rem 2rem;
  background: none;
  border: none;
  display: flex;
  justify-content: space-between;
  align-items: center;
  cursor: pointer;
  text-align: left;
  gap: 1rem;
}

.faq-header-v2 span {
  font-size: 1.15rem;
  font-weight: 700;
  color: #0f172a;
  transition: color 0.3s ease;
}

.faq-icon {
  font-size: 1.25rem;
  color: #94a3b8;
  transition: transform 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275), color 0.3s ease;
}

.faq-item-v2.active .faq-header-v2 span {
  color: #2563eb;
}

.faq-item-v2.active .faq-icon {
  transform: rotate(180deg);
  color: #2563eb;
}

.faq-body-v2 {
  max-height: 0;
  overflow: hidden;
  transition: max-height 0.4s cubic-bezier(0, 1, 0, 1);
}

.faq-item-v2.active .faq-body-v2 {
  max-height: 1000px;
  transition: max-height 0.4s cubic-bezier(1, 0, 1, 0);
}

.faq-content-v2 {
  padding: 0 2rem 1.5rem;
}

.faq-content-v2 p {
  color: #64748b;
  font-size: 1.05rem;
  line-height: 1.6;
}

@media (max-width: 640px) {
  .faq-header-v2 {
    padding: 1.2rem 1.5rem;
  }
  .faq-header-v2 span {
    font-size: 1rem;
  }
}

/* Testimonials Section V2 */
.testimonials-section-v2 {
  padding: 120px 0;
  background: #f8fafc;
  position: relative;
  overflow: hidden;
}

.testimonials-pattern {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-image: radial-gradient(#cbd5e1 0.5px, transparent 0.5px);
  background-size: 24px 24px;
  opacity: 0.4;
  pointer-events: none;
}

.testimonials-label {
  display: inline-block;
  font-size: 0.85rem;
  font-weight: 700;
  color: #2563eb;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin-bottom: 1rem;
}

.testimonials-grid-v2 {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 2.5rem;
  margin-top: 4rem;
}

.testimonial-card-v2 {
  background: #ffffff;
  padding: 3rem 2.5rem;
  border-radius: 24px;
  border: 1px solid #f1f5f9;
  box-shadow: 0 10px 25px rgba(15, 23, 42, 0.05);
  position: relative;
  transition: all 0.4s ease;
  z-index: 1;
}

.testimonial-card-v2:hover {
  transform: translateY(-8px);
  box-shadow: 0 20px 40px rgba(15, 23, 42, 0.08);
  border-color: #bfdbfe;
}

.quote-icon-wrapper {
  position: absolute;
  top: -20px;
  left: 2.5rem;
  width: 44px;
  height: 44px;
  background: #2563eb;
  color: #ffffff;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.5rem;
  box-shadow: 0 8px 16px rgba(37, 99, 235, 0.3);
}

.stars-v2 {
  display: flex;
  gap: 0.25rem;
  color: #f59e0b;
  margin-bottom: 1.5rem;
  font-size: 1rem;
}

.testimonial-text-v2 {
  color: #334155;
  font-size: 1.1rem;
  line-height: 1.7;
  font-style: italic;
  margin-bottom: 2.5rem;
}

.author-v2 {
  display: flex;
  align-items: center;
  gap: 1rem;
  border-top: 1px solid #f1f5f9;
  padding-top: 1.5rem;
}

.author-avatar {
  font-size: 3rem;
  color: #94a3b8;
  display: flex;
}

.author-info h4 {
  font-size: 1rem;
  font-weight: 700;
  color: #0f172a;
  margin-bottom: 0.15rem;
}

.author-info p {
  font-size: 0.85rem;
  color: #64748b;
  font-weight: 500;
}

@media (max-width: 1024px) {
  .testimonials-grid-v2 {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 768px) {
  .testimonials-grid-v2 {
    grid-template-columns: 1fr;
  }
}

/* Projects Section V2 */
.projects-section-v2 {
  padding: 120px 0;
  background: #ffffff;
}

.projects-header-v2 {
  display: flex;
  justify-content: space-between;
  align-items: flex-end;
  margin-bottom: 4rem;
}

.projects-label {
  display: inline-block;
  font-size: 0.85rem;
  font-weight: 700;
  color: #2563eb;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin-bottom: 1rem;
}

.projects-title-v2 {
  font-size: 3rem;
  font-weight: 800;
  color: #0f172a;
  letter-spacing: -0.04em;
  margin: 0;
}

.btn-text-icon {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  text-decoration: none;
  color: #1e293b;
  font-weight: 700;
  font-size: 1.1rem;
  transition: all 0.3s ease;
  border-bottom: 2px solid #e2e8f0;
  padding-bottom: 4px;
}

.btn-text-icon:hover {
  color: #2563eb;
  border-color: #2563eb;
  transform: translateX(5px);
}

.projects-grid-v2 {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 2.5rem;
}

.project-card-v2 {
  position: relative;
  border-radius: 24px;
  overflow: hidden;
  height: 500px;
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
  padding: 2.5rem;
  display: flex;
  flex-direction: column;
  justify-content: flex-end;
  color: #ffffff;
  opacity: 1;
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

.project-card-v2 h3 {
  font-size: 1.75rem;
  font-weight: 800; /* Bold as requested */
  margin-bottom: 0.75rem;
  line-height: 1.2;
}

.project-card-v2 p {
  font-size: 1rem;
  color: #cbd5e1;
  margin-bottom: 1.5rem;
  opacity: 0;
  transform: translateY(20px);
  transition: all 0.4s ease;
}

.project-link-v2 {
  color: #ffffff;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  font-weight: 600;
  font-size: 0.9rem;
  opacity: 0;
  transform: translateY(20px);
  transition: all 0.4s ease 0.1s;
}

.project-card-v2:hover .project-img-v2 {
  transform: scale(1.1);
}

.project-card-v2:hover p,
.project-card-v2:hover .project-link-v2 {
  opacity: 1;
  transform: translateY(0);
}

@media (max-width: 1100px) {
  .projects-grid-v2 {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 700px) {
  .projects-grid-v2 {
    grid-template-columns: 1fr;
  }
  .project-card-v2 {
    height: 400px;
  }
}

/* Responsive */
@media (max-width: 768px) {
  .hero-content h1 {
    font-size: 2.5rem;
  }
  .hero-buttons {
    flex-direction: column;
  }
  .btn {
    width: 100%;
  }
  .section {
    padding: 60px 0;
  }
  .value-grid-expanded {
    grid-template-columns: 1fr;
  }
}
</style>
