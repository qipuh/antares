<template>
  <main class="services">
    <!-- Hero Section -->
    <section class="hero" style="background-image: url('https://images.unsplash.com/photo-1552664730-d307ca884978?w=1200&auto=format'); background-size: cover; background-position: center;">
      <div class="hero-overlay"></div>
      <div class="container hero-container">
        <div class="hero-content">
          <h1>Nuestros Servicios</h1>
          <p class="hero-description">Soluciones integrales en ingeniería, HSE y gestión social para proyectos complejos</p>
        </div>
      </div>
    </section>

    <!-- Servicios Grid -->
    <section class="section section-light">
      <div class="container">
        <div class="section-header">
          <h2>8 Áreas de Expertise</h2>
          <p>Cobertura completa de servicios especializados</p>
        </div>
        <div class="services-grid">
          <div class="service-card" v-for="service in mainServices" :key="service.id">
            <div class="card-header">
              <div class="card-number">{{ service.number }}</div>
              <i class="fas fa-arrow-right card-icon"></i>
            </div>
            <h3>{{ service.title }}</h3>
            <p class="service-description">{{ service.description }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Objetivo Principal -->
    <section class="section section-dark">
      <div class="container">
        <div class="objective-wrapper">
          <div class="objective-header">
            <span class="objective-label">NUESTRO ENFOQUE</span>
            <h2>Objetivo Principal</h2>
          </div>
          <div class="objective-grid">
            <div class="objective-item">
              <div class="objective-icon">
                <i class="fas fa-rocket"></i>
              </div>
              <h4>Productividad</h4>
              <p>Incrementamos la productividad mediante gestión eficiente del tiempo y supervisión especializada</p>
            </div>
            <div class="objective-item">
              <div class="objective-icon">
                <i class="fas fa-users"></i>
              </div>
              <h4>Experiencia Local</h4>
              <p>Equipo altamente calificado con presencia en Perú y LATAM realizando evaluaciones precisas</p>
            </div>
            <div class="objective-item">
              <div class="objective-icon">
                <i class="fas fa-check-circle"></i>
              </div>
              <h4>Calidad Asegurada</h4>
              <p>Diagnósticos especializados en compras, maquinaria y supervisión de contratistas</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Call to Action -->
    <section class="section section-light">
      <div class="container">
        <div class="cta-box">
          <h2>¿Necesitas nuestros servicios?</h2>
          <p>Contáctanos hoy para discutir cómo podemos ayudarte con tu proyecto</p>
          <RouterLink to="/contacto" class="btn btn-primary">Solicitar Consulta <i class="fas fa-arrow-right"></i></RouterLink>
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
          number: '01',
          title: 'Ingeniería y Consultoría Técnica',
          description: 'Diseño, desarrollo, evaluación y gestión de proyectos de ingeniería en los sectores minero, energético, hidrocarburos, construcción, industria, infraestructura y afines, en todas sus distintas etapas, incluyendo estudios técnicos, planeamiento, supervisión, control de calidad, evaluación de riesgos y gerenciamiento de proyectos.'
        },
        {
          id: 'hse',
          number: '02',
          title: 'Seguridad, Salud Ocupacional y Medio Ambiente',
          description: 'Diseño, implementación, evaluación, auditoría y mejora de sistemas de gestión de Seguridad y Salud en el Trabajo, Medio Ambiente y Calidad, conforme a normas nacionales Ley 29783 TR, DS 024 MEM e internacionales tales como ISO 45001, ISO 14001, ISO 9001 u otras aplicables, así como la supervisión técnica y supervisión HSE en campo y gabinete.'
        },
        {
          id: 'riesgos',
          number: '03',
          title: 'Gestión de Riesgos y Cumplimiento Normativo',
          description: 'Elaboración, implementación y seguimiento de planes HSE; matrices IPERC, WRAC, HIRA; evaluación de riesgos críticos (CRM); controles operacionales; monitoreo ambiental y ocupacional; auditorías internas, externas, legales y de cumplimiento normativo, sistemas ISO, ICMM; investigaciones de incidentes y accidentes; e informes técnicos especializados.'
        },
        {
          id: 'capacitacion',
          number: '04',
          title: 'Capacitación y Entrenamiento',
          description: 'Prestación de servicios de capacitación, entrenamiento y certificación de personal en seguridad, salud ocupacional, medio ambiente, gestión de riesgos y riesgos críticos, tareas de alto riesgo, respuesta a emergencias, gestión de crisis, metodología FEL, HAZOP, Bow Tie Analysis (BTA), Critical Risk Management CRM y materias relacionadas.'
        },
        {
          id: 'gestion-social',
          number: '05',
          title: 'Gestión Social, Relacionamiento Comunitario y Sostenibilidad',
          description: 'Prestación de servicios de consultoría en gestión social, gestión de riesgos sociales, mapeo de clima social, portabilidad y seguimiento en tiempos de crisis o convulsión social, relacionamiento comunitario, gestión de stakeholders, evaluación social, comunicación estratégica, prevención y gestión de conflictos sociales, programas de inversión social, sostenibilidad, responsabilidad social empresarial y acompañamiento social en proyectos de inversión pública y privada.'
        },
        {
          id: 'operaciones',
          number: '06',
          title: 'Operaciones Especiales y Soporte Técnico',
          description: 'Asesoría técnica en gestión de trabajos de prospección y exploración minera, trabajos de prospección geofísica, trabajos de perforación Core, RC y pozos de agua, transporte terrestre de pasajeros y mercancías, uso de aeronaves de ala fija y rotatoria para transporte de pasajeros y carga, evaluaciones de riesgos aeronáuticos, proyectos Greenfield y Brownfield, instalación y desinstalación de campamentos Fly Camps y temporales, evaluaciones y auditorias de campamentos en uso, auditorías de sistemas de gestión de seguridad operacional (SMS), aseguramiento operacional y tramitación de permisos vinculados al uso de aeronaves en proyectos de exploración y actividades afines, supervision en paradas de planta y procesos, EPCM.'
        },
        {
          id: 'comercializacion',
          number: '07',
          title: 'Comercialización y Tecnología',
          description: 'Comercialización, importación, exportación, alquiler y representación de equipos, herramientas, tecnología, software y soluciones digitales vinculadas a ingeniería, HSE, gestión social y sostenibilidad.'
        },
        {
          id: 'alianzas',
          number: '08',
          title: 'Alianzas y Contratación',
          description: 'Celebración de contratos, convenios y alianzas estratégicas con personas naturales o jurídicas, públicas o privadas, nacionales o extranjeras, para el cumplimiento de su objeto social. Antares Resources tiene alianzas estratégicas con empresas como Kunan Solutions para los temas relacionamiento comunitario en Perú, con Kennedy Exploraciones para perforación y exploración minera y All Star Mining de Canada.'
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

.services {
  font-family: 'Inter', sans-serif;
  color: #1a2a3f;
}

.container {
  max-width: 1280px;
  margin: 0 auto;
  padding: 0 32px;
}

/* Hero */
.hero {
  height: 60vh;
  min-height: 500px;
  position: relative;
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
  background-attachment: fixed;
  background-position: center;
  background-repeat: no-repeat;
  background-size: cover;
}

.hero-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(135deg, rgba(11, 28, 44, 0.75) 0%, rgba(18, 52, 77, 0.65) 100%);
  z-index: 1;
}

.hero-container {
  position: relative;
  z-index: 2;
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 100%;
}

.hero-content {
  text-align: center;
  max-width: 800px;
  color: white;
}

.hero-content h1 {
  font-size: 4rem;
  line-height: 1.2;
  margin-bottom: 1.5rem;
  font-weight: 700;
  letter-spacing: -0.02em;
}

.hero-description {
  font-size: 1.3rem;
  color: rgba(255, 255, 255, 0.9);
  font-weight: 400;
  line-height: 1.6;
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

.section-header {
  text-align: center;
  margin-bottom: 3rem;
}

.section-header h2 {
  font-size: 2.5rem;
  margin-bottom: 1rem;
  background: linear-gradient(135deg, #1e3c4c, #c97e3a);
  background-clip: text;
  -webkit-background-clip: text;
  color: transparent;
}

.section-header p {
  color: #4a627a;
  font-size: 1.1rem;
}

/* Services Grid */
.services-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2.5rem;
}

.service-card {
  background: white;
  padding: 2.5rem;
  border-radius: 16px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
  transition: all 0.35s ease;
  border: 1px solid #f0f0f0;
  position: relative;
}

.service-card:hover {
  transform: translateY(-8px);
  box-shadow: 0 20px 40px rgba(201, 126, 58, 0.15);
  border-color: #c97e3a;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 1.5rem;
}

.card-number {
  font-size: 2.5rem;
  font-weight: 800;
  color: #c97e3a;
  line-height: 1;
}

.card-icon {
  font-size: 1.5rem;
  color: #c97e3a;
  opacity: 0;
  transform: translateX(-10px);
  transition: all 0.3s ease;
}

.service-card:hover .card-icon {
  opacity: 1;
  transform: translateX(0);
}

.service-card h3 {
  font-size: 1.4rem;
  font-weight: 600;
  color: #1a2a3f;
  margin-bottom: 1rem;
  line-height: 1.3;
}

.service-description {
  color: #4a627a;
  font-size: 0.95rem;
  line-height: 1.7;
}

/* Objetivo Principal */
.objective-wrapper {
  max-width: 1000px;
  margin: 0 auto;
}

.objective-header {
  margin-bottom: 3rem;
  text-align: center;
}

.objective-label {
  display: inline-block;
  background: linear-gradient(90deg, #c97e3a 0%, #e09d5e 100%);
  color: white;
  padding: 8px 24px;
  border-radius: 20px;
  font-size: 0.85rem;
  font-weight: 600;
  letter-spacing: 1px;
  text-transform: uppercase;
  margin-bottom: 1.5rem;
}

.objective-header h2 {
  font-size: 2.8rem;
  font-weight: 700;
  color: #1a2a3f;
  letter-spacing: -0.5px;
}

.objective-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 2.5rem;
}

.objective-item {
  background: white;
  padding: 2.5rem;
  border-radius: 16px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
  transition: all 0.35s ease;
  text-align: center;
}

.objective-item:hover {
  transform: translateY(-8px);
  box-shadow: 0 20px 40px rgba(201, 126, 58, 0.15);
}

.objective-icon {
  font-size: 3rem;
  color: #c97e3a;
  margin-bottom: 1.5rem;
}

.objective-item h4 {
  font-size: 1.3rem;
  font-weight: 600;
  color: #1a2a3f;
  margin-bottom: 1rem;
}

.objective-item p {
  font-size: 0.95rem;
  color: #4a627a;
  line-height: 1.6;
}

/* CTA Box */
.cta-box {
  background: linear-gradient(135deg, #0b1c2c 0%, #12344d 100%);
  border-radius: 20px;
  padding: 4rem;
  text-align: center;
  color: white;
  max-width: 800px;
  margin: 0 auto;
}

.cta-box h2 {
  font-size: 2.2rem;
  margin-bottom: 1rem;
  color: white;
}

.cta-box p {
  font-size: 1.1rem;
  color: rgba(255, 255, 255, 0.9);
  margin-bottom: 2rem;
}

.btn {
  display: inline-block;
  padding: 14px 32px;
  border-radius: 40px;
  font-weight: 600;
  text-decoration: none;
  transition: all 0.3s ease;
  font-size: 1rem;
  cursor: pointer;
  border: none;
}

.btn-primary {
  background: linear-gradient(95deg, #c97e3a, #e09d5e);
  color: white;
  box-shadow: 0 8px 18px rgba(201, 126, 58, 0.35);
}

.btn-primary:hover {
  transform: translateY(-3px);
  box-shadow: 0 14px 28px rgba(201, 126, 58, 0.45);
  background: linear-gradient(95deg, #b56b2c, #d48c4a);
}

/* Responsive */
@media (max-width: 768px) {
  .container {
    padding: 0 24px;
  }

  .hero {
    height: 50vh;
    min-height: 400px;
  }

  .hero-content h1 {
    font-size: 2.5rem;
  }

  .hero-description {
    font-size: 1.1rem;
  }

  .section {
    padding: 60px 0;
  }

  .service-card {
    padding: 2rem;
  }

  .cta-box {
    padding: 2.5rem;
  }

  .cta-box h2 {
    font-size: 1.8rem;
  }
}

@media (max-width: 480px) {
  .container {
    padding: 0 16px;
  }

  .hero {
    height: 45vh;
    min-height: 350px;
  }

  .hero-content h1 {
    font-size: 2rem;
  }

  .services-grid {
    grid-template-columns: 1fr;
  }

  .objective-grid {
    grid-template-columns: 1fr;
  }
}
</style>
