<template>
  <main class="home">
    <!-- Hero Section cálido -->
    <section class="hero">
      <div class="hero-content">
        <div class="hero-text">
          <h1>Soluciones Integrales en Ingeniería, HSE y Gestión Social</h1>
          <p class="hero-tagline">Más de 15 años brindando consultoría especializada en proyectos complejos. Ingeniería responsable, seguridad total y sostenibilidad real.</p>
          <div class="hero-cta">
            <RouterLink to="/contacto" class="btn btn-primary">Hablemos de tu Proyecto</RouterLink>
            <RouterLink to="/servicios" class="btn btn-secondary">Nuestros Servicios</RouterLink>
          </div>
        </div>
        <div class="hero-visual">
          <div class="image-hero">
            <div class="image-placeholder"></div>
            <p class="image-caption">Equipo especializado en terreno</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Sección de Impacto con historias -->
    <section class="impact-stories">
      <div class="section-header">
        <h2>Nuestro Impacto en Comunidades</h2>
        <p>Historias reales de proyectos que cambiaron vidas</p>
      </div>
      <div class="stories-grid">
        <div class="story-card" v-for="story in stories" :key="story.id">
          <div class="story-image">
            <div class="image-placeholder"></div>
          </div>
          <div class="story-content">
            <h3>{{ story.title }}</h3>
            <p class="story-text">{{ story.description }}</p>
            <div class="story-impact">
              <span class="impact-badge">{{ story.impact }}</span>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Servicios humanizados -->
    <section class="services">
      <div class="section-header">
        <h2>Lo Que Hacemos</h2>
        <p>Servicios diseñados para que los proyectos respeten a las personas y el ambiente</p>
      </div>
      <div class="services-grid">
        <div class="service-card" v-for="service in mainServices" :key="service.id">
          <div class="service-icon">
            <ion-icon :name="service.icon"></ion-icon>
          </div>
          <h3>{{ service.title }}</h3>
          <p>{{ service.description }}</p>
          <RouterLink :to="`/servicios#${service.id}`" class="service-link">
            Saber más →
          </RouterLink>
        </div>
      </div>
    </section>

    <!-- Equipo: cara visible -->
    <section class="team-preview">
      <div class="section-header">
        <h2>Nuestro Equipo</h2>
        <p>Somos personas comprometidas con hacer la diferencia</p>
      </div>
      <div class="team-grid">
        <div class="team-member" v-for="member in teamMembers" :key="member.id">
          <div class="member-image">
            <div class="image-placeholder-person"></div>
          </div>
          <h4>{{ member.name }}</h4>
          <p class="member-role">{{ member.role }}</p>
          <p class="member-bio">{{ member.bio }}</p>
        </div>
      </div>
    </section>

    <!-- Valores: lo que nos mueve -->
    <section class="values">
      <div class="section-header">
        <h2>Lo Que Nos Motiva</h2>
        <p>Principios que guían cada decisión que tomamos</p>
      </div>
      <div class="values-grid">
        <div class="value-card" v-for="value in values" :key="value.id">
          <div class="value-icon">
            <ion-icon :name="value.icon"></ion-icon>
          </div>
          <h3>{{ value.title }}</h3>
          <p>{{ value.description }}</p>
        </div>
      </div>
    </section>

    <!-- Testimonios auténticos -->
    <section class="testimonials">
      <div class="section-header">
        <h2>Lo Que Dicen</h2>
        <p>Voces de quienes han trabajado con nosotros</p>
      </div>
      <div class="testimonials-grid">
        <div class="testimonial" v-for="testimonial in testimonials" :key="testimonial.id">
          <div class="testimonial-content">
            <p class="quote">"{{ testimonial.quote }}"</p>
            <div class="testimonial-author">
              <div class="author-photo">
                <div class="image-placeholder-small"></div>
              </div>
              <div class="author-info">
                <p class="author-name">{{ testimonial.name }}</p>
                <p class="author-role">{{ testimonial.role }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Llamado a la acción final conversacional -->
    <section class="final-cta">
      <h2>¿Tienes un Proyecto que Importe?</h2>
      <p>Queremos conocer tu historia y ayudarte a llevarla a cabo con responsabilidad</p>
      <RouterLink to="/contacto" class="btn btn-primary btn-large">Cuéntanos tu Visión</RouterLink>
    </section>
  </main>
</template>

<script>
export default {
  name: 'Home',
  data() {
    return {
      stories: [
        {
          id: 1,
          title: 'Agua Potable para 2000 Personas',
          description: 'Un proyecto minero donde nuestro equipo de gestión social logró que los beneficiarios locales diseñaran junto con nosotros un sistema de agua que ahora usan diariamente.',
          impact: '+2000 personas con acceso seguro a agua'
        },
        {
          id: 2,
          title: 'Capacitación Local en Seguridad',
          description: 'Formamos a 150 trabajadores locales en protocolos HSE. Hoy en día, muchos son líderes de seguridad en sus operaciones.',
          impact: '150 trabajadores certificados'
        },
        {
          id: 3,
          title: 'Fondo Comunitario Sostenible',
          description: 'Ayudamos a estructurar un fondo de inversión social que ha financiado 20 proyectos de emprendimiento local en 3 años.',
          impact: '20 emprendimientos generando ingresos'
        }
      ],
      mainServices: [
        {
          id: 'ingenieria',
          icon: 'construct-outline',
          title: 'Ingeniería y Consultoría Técnica',
          description: 'Diseño, desarrollo, evaluación y gestión de proyectos en minería, energía, hidrocarburos e infraestructura'
        },
        {
          id: 'hse',
          icon: 'shield-checkmark-outline',
          title: 'Seguridad, Salud Ocupacional y Medio Ambiente',
          description: 'Sistemas de gestión HSE conforme a ISO 45001, ISO 14001 e ISO 9001 y supervisión técnica especializada'
        },
        {
          id: 'riesgos',
          icon: 'alert-circle-outline',
          title: 'Gestión de Riesgos y Cumplimiento Normativo',
          description: 'Planes HSE, matrices IPERC, evaluación de riesgos críticos y auditorías especializadas'
        },
        {
          id: 'gestion-social',
          icon: 'people-outline',
          title: 'Gestión Social y Sostenibilidad',
          description: 'Relacionamiento comunitario, gestión de stakeholders y programas de inversión social'
        }
      ],
      teamMembers: [
        {
          id: 1,
          name: 'Ing. Rosa Campos',
          role: 'Coordinadora de Proyectos',
          bio: '15 años en terreno. Cree que la ingeniería sin empatía es incompleta.'
        },
        {
          id: 2,
          name: 'Dr. Miguel Gutierrez',
          role: 'Especialista en HSE',
          bio: 'Apasionado por que la seguridad sea una realidad, no solo un número.'
        },
        {
          id: 3,
          name: 'Lic. Ana Morales',
          role: 'Gestión Social',
          bio: 'Escucha más que habla. Cree que las soluciones vienen de dialogar.'
        },
        {
          id: 4,
          name: 'Ing. Carlos Rivera',
          role: 'Líder Ambiental',
          bio: 'Convencido de que rentabilidad y sostenibilidad son compatibles.'
        }
      ],
      values: [
        {
          id: 1,
          icon: 'star-outline',
          title: 'Excelencia',
          description: 'Comprometidos con la máxima calidad en todos nuestros servicios y entregas'
        },
        {
          id: 2,
          icon: 'handshake-outline',
          title: 'Integridad',
          description: 'Actuamos con honestidad, transparencia y responsabilidad en todas nuestras acciones'
        },
        {
          id: 3,
          icon: 'shield-checkmark-outline',
          title: 'Seguridad',
          description: 'La seguridad es nuestra prioridad absoluta en colaboradores y clientes'
        },
        {
          id: 4,
          icon: 'leaf-outline',
          title: 'Sostenibilidad',
          description: 'Promovemos prácticas ambientales y sociales responsables en proyectos'
        }
      ],
      testimonials: [
        {
          id: 1,
          quote: 'Antares es diferente. No vienen con todas las respuestas. Vienen a aprender de nosotros y eso hace la diferencia.',
          name: 'Gregorio Quispe',
          role: 'Presidente de Comunidad, Puno'
        },
        {
          id: 2,
          quote: 'El equipo de seguridad nos capacitó, pero más importante: nos hizo sentir que nuestra vida importa.',
          name: 'María López',
          role: 'Trabajadora de proyecto minero'
        },
        {
          id: 3,
          quote: 'Vimos que de verdad les importaba el resultado. No era solo cumplir un reporte más.',
          name: 'Ing. Fernando Soto',
          role: 'Gerente General, Empresa de Energía'
        }
      ]
    }
  }
}
</script>

<style scoped>
.home {
  flex: 1;
  background: var(--white);
}

/* Hero Section */
.hero {
  padding: 80px 20px;
  background: linear-gradient(135deg, #0066cc 0%, #00aacc 100%);
  color: white;
}

.hero-content {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 4rem;
  align-items: center;
}

.hero-text h1 {
  font-size: 3rem;
  font-weight: 700;
  line-height: 1.2;
  margin-bottom: 1.5rem;
  letter-spacing: -0.5px;
}

.hero-tagline {
  font-size: 1.2rem;
  opacity: 0.95;
  line-height: 1.7;
  margin-bottom: 2.5rem;
  font-weight: 400;
}

.hero-cta {
  display: flex;
  gap: 1.5rem;
  flex-wrap: wrap;
}

.btn {
  display: inline-block;
  padding: 14px 32px;
  border-radius: 8px;
  text-decoration: none;
  font-weight: 600;
  font-size: 1rem;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  border: 2px solid transparent;
  cursor: pointer;
}

.btn-primary {
  background: var(--accent-warm);
  color: white;
  box-shadow: 0 4px 16px rgba(217, 126, 74, 0.3);
}

.btn-primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 24px rgba(217, 126, 74, 0.4);
  background: #e89560;
}

.btn-secondary {
  border-color: white;
  color: white;
  background: transparent;
}

.btn-secondary:hover {
  background: rgba(255, 255, 255, 0.1);
}

.btn-large {
  padding: 16px 48px;
  font-size: 1.1rem;
}

.hero-visual {
  display: none;
}

@media (min-width: 768px) {
  .hero-visual {
    display: block;
  }
}

.image-hero {
  position: relative;
}

.image-placeholder {
  width: 100%;
  height: 400px;
  background: linear-gradient(135deg, rgba(255, 255, 255, 0.2) 0%, rgba(255, 255, 255, 0.1) 100%);
  border-radius: 12px;
  margin-bottom: 1rem;
}

.image-caption {
  font-size: 0.9rem;
  opacity: 0.9;
  text-align: center;
  margin: 0;
}

/* Section Headers */
.section-header {
  max-width: 1400px;
  margin: 0 auto 3rem;
  text-align: center;
}

.section-header h2 {
  font-size: 2.8rem;
  font-weight: 700;
  color: #0066cc;
  margin-bottom: 0.8rem;
  letter-spacing: -0.5px;
}

.section-header p {
  font-size: 1.1rem;
  color: var(--text-light);
  font-weight: 400;
}

/* Impact Stories */
.impact-stories {
  padding: 100px 20px;
  background: var(--light-cream);
}

.stories-grid {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2.5rem;
}

.story-card {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 16px var(--shadow);
  transition: all 0.3s ease;
}

.story-card:hover {
  transform: translateY(-6px);
  box-shadow: 0 12px 32px var(--shadow-hover);
}

.story-image {
  width: 100%;
  height: 250px;
  background: linear-gradient(135deg, #e8d4c8 0%, #d9cac0 100%);
}

.image-placeholder {
  width: 100%;
  height: 100%;
}

.story-content {
  padding: 2.5rem;
}

.story-card h3 {
  font-size: 1.4rem;
  font-weight: 700;
  color: #0066cc;
  margin-bottom: 1rem;
}

.story-text {
  color: var(--text-light);
  font-size: 0.95rem;
  line-height: 1.7;
  margin-bottom: 1.5rem;
}

.story-impact {
  display: flex;
  gap: 0.5rem;
}

.impact-badge {
  background: linear-gradient(90deg, #0066cc 0%, #00aacc 100%);
  color: white;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 0.85rem;
  font-weight: 600;
}

/* Services */
.services {
  padding: 100px 20px;
  background: white;
}

.services-grid {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
  gap: 2rem;
}

.service-card {
  background: white;
  padding: 2.5rem;
  border-radius: 8px;
  border: 1px solid #e0e0e0;
  text-align: center;
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
}

.service-card::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 4px;
  background: linear-gradient(90deg, #0066cc 0%, #00aacc 100%);
  opacity: 0;
  transition: opacity 0.3s ease;
}

.service-card:hover {
  border-color: #00aacc;
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 102, 204, 0.15);
}

.service-card:hover::before {
  opacity: 1;
}

.service-icon {
  font-size: 2.5rem;
  color: #00aacc;
  margin-bottom: 1.5rem;
}

.service-icon ion-icon {
  font-size: 2.5rem;
}

.service-card h3 {
  font-size: 1.2rem;
  font-weight: 700;
  color: #0066cc;
  margin-bottom: 1rem;
}

.service-card p {
  color: #555;
  font-size: 0.95rem;
  line-height: 1.6;
  margin-bottom: 1.5rem;
}

.service-link {
  color: #0066cc;
  text-decoration: none;
  font-weight: 600;
  transition: color 0.3s ease;
}

.service-link:hover {
  color: #00aacc;
}

/* Team Preview */
.team-preview {
  padding: 100px 20px;
  background: var(--light-cream);
}

.team-grid {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
  gap: 2.5rem;
}

.team-member {
  background: white;
  padding: 2rem;
  border-radius: 12px;
  text-align: center;
  box-shadow: 0 4px 12px var(--shadow);
  transition: all 0.3s ease;
}

.team-member:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px var(--shadow);
}

.member-image {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  margin: 0 auto 1.5rem;
  overflow: hidden;
}

.image-placeholder-person {
  width: 100%;
  height: 100%;
  background: linear-gradient(135deg, var(--sage) 0%, var(--accent-warm) 100%);
}

.team-member h4 {
  font-size: 1.1rem;
  font-weight: 700;
  color: #0066cc;
  margin-bottom: 0.5rem;
}

.member-role {
  color: #00aacc;
  font-weight: 600;
  font-size: 0.9rem;
  margin-bottom: 1rem;
}

.member-bio {
  color: var(--text-light);
  font-size: 0.9rem;
  line-height: 1.6;
  margin: 0;
  font-style: italic;
}

/* Values */
.values {
  padding: 100px 20px;
  background: white;
}

.values-grid {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
  gap: 2rem;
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
  border-color: #00aacc;
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
}

.value-icon {
  font-size: 2.5rem;
  color: #00aacc;
  margin-bottom: 1.5rem;
}

.value-icon ion-icon {
  font-size: 2.5rem;
}

.value-card h3 {
  font-size: 1.1rem;
  font-weight: 700;
  color: #0066cc;
  margin-bottom: 0.8rem;
}

.value-card p {
  color: #555;
  font-size: 0.9rem;
  line-height: 1.6;
}

/* Testimonials */
.testimonials {
  padding: 100px 20px;
  background: #f9f9f9;
}

.testimonials-grid {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2rem;
}

.testimonial {
  background: white;
  padding: 2.5rem;
  border-radius: 8px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06);
  border-left: 4px solid #0066cc;
  transition: all 0.3s ease;
}

.testimonial:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 102, 204, 0.15);
}

.quote {
  font-size: 1.05rem;
  color: var(--text-dark);
  line-height: 1.8;
  margin-bottom: 1.5rem;
  font-style: italic;
}

.testimonial-author {
  display: flex;
  gap: 1rem;
  align-items: center;
}

.author-photo {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  overflow: hidden;
  flex-shrink: 0;
}

.image-placeholder-small {
  width: 100%;
  height: 100%;
  background: linear-gradient(135deg, var(--sage) 0%, var(--accent-warm) 100%);
}

.author-info {
  flex: 1;
}

.author-name {
  font-weight: 700;
  color: #0066cc;
  font-size: 1rem;
  margin: 0;
}

.author-role {
  color: #555;
  font-size: 0.85rem;
  margin: 0.25rem 0 0 0;
}

/* Final CTA */
.final-cta {
  padding: 100px 20px;
  background: linear-gradient(135deg, #0066cc 0%, #00aacc 100%);
  color: white;
  text-align: center;
}

.final-cta h2 {
  font-size: 2.8rem;
  font-weight: 700;
  margin-bottom: 1rem;
  letter-spacing: -0.5px;
}

.final-cta p {
  font-size: 1.1rem;
  opacity: 0.95;
  margin-bottom: 2.5rem;
}

@media (max-width: 768px) {
  .hero-content {
    grid-template-columns: 1fr;
    gap: 2rem;
  }

  .hero-text h1 {
    font-size: 2rem;
  }

  .section-header h2 {
    font-size: 2rem;
  }

  .stories-grid,
  .services-grid,
  .team-grid,
  .values-grid,
  .testimonials-grid {
    grid-template-columns: 1fr;
  }

  .final-cta h2 {
    font-size: 2rem;
  }
}
</style>
