<template>
  <main class="services">
    <!-- Hero Section -->
    <section class="hero gradient-bg">
      <div class="container">
        <h1>Nuestros Servicios</h1>
        <p>Soluciones integrales en ingeniería, HSE y gestión social</p>
      </div>
    </section>

    <!-- Servicios Grid -->
    <section class="section section-light">
      <div class="container">
        <div class="services-grid">
          <div class="service-card" v-for="service in mainServices" :key="service.id">
            <div class="card-number">{{ service.number }}</div>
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
            <span class="objective-label">INGENIERÍA – HSE – GESTIÓN SOCIAL</span>
            <h2>Objetivo Principal</h2>
          </div>
          <div class="objective-content">
            <p>En proyectos de prospección, exploración y actividades <strong>greenfield y brownfield</strong>, operaciones de procesos y operaciones mina, el tiempo es <strong>clave</strong>. El objetivo es <strong>incrementar su productividad</strong> mediante una adecuada gestión del tiempo, supervisión eficiente y soporte técnico especializado.</p>

            <p>Con la experiencia local y las capacidades de nuestro equipo de profesionales altamente calificados, <strong>brindamos soporte técnico y HSE en terreno en Perú y LATAM</strong>, realizando evaluaciones y diagnósticos rápidos y precisos del desempeño de los socios estratégicos.</p>

            <p>Asimismo, aseguramos la calidad de los trabajos, <strong>desarrollamos diagnósticos de compras y abastecimiento</strong>, evaluamos modelos y tipos de maquinaria y equipos para exploración, apertura y cierre de proyectos, paradas de planta, mantenimiento y supervisamos empresas contratistas, junto con otros componentes clave para cada etapa del Proyecto y proceso.</p>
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

.gradient-bg {
  background: linear-gradient(135deg, #0b1c2c 0%, #12344d 100%);
  color: white;
}

.container {
  max-width: 1280px;
  margin: 0 auto;
  padding: 0 32px;
}

.hero {
  padding: 100px 0;
  text-align: center;
}

.hero h1 {
  font-size: 3.5rem;
  font-weight: 700;
  margin-bottom: 1rem;
  letter-spacing: -0.5px;
}

.hero p {
  font-size: 1.1rem;
  opacity: 0.95;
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

.services-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2.5rem;
  margin-top: 2rem;
}

.service-card {
  background: white;
  padding: 2rem 1.5rem;
  border-radius: 28px;
  box-shadow: 0 15px 35px -12px rgba(0, 0, 0, 0.08);
  transition: all 0.35s ease;
  border: 1px solid rgba(0, 0, 0, 0.02);
}

.service-card:hover {
  transform: translateY(-10px);
  box-shadow: 0 28px 40px -15px rgba(0, 0, 0, 0.2);
  border-color: rgba(201, 126, 58, 0.3);
}

.card-number {
  font-size: 2.8rem;
  font-weight: 800;
  color: rgba(201, 126, 58, 0.25);
  line-height: 1;
  margin-bottom: 1rem;
}

.service-card h3 {
  font-size: 1.5rem;
  font-weight: 600;
  color: #1a2a3f;
  margin-bottom: 1rem;
  letter-spacing: -0.02em;
}

.service-description {
  color: #4a627a;
  font-size: 0.95rem;
  line-height: 1.7;
}

/* Objective Section */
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
  padding: 8px 20px;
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
  margin-top: 1.5rem;
}

.objective-content {
  background: white;
  padding: 3rem;
  border-radius: 32px;
  box-shadow: 0 15px 35px -12px rgba(0, 0, 0, 0.08);
  border-left: 6px solid #c97e3a;
}

.objective-content p {
  font-size: 1.05rem;
  line-height: 1.8;
  color: #4a627a;
  margin-bottom: 1.5rem;
}

.objective-content p:last-child {
  margin-bottom: 0;
}

.objective-content strong {
  color: #c97e3a;
  font-weight: 700;
}

@media (max-width: 900px) {
  .container {
    padding: 0 24px;
  }

  .hero h1 {
    font-size: 2.5rem;
  }

  .services-grid {
    grid-template-columns: 1fr;
  }

  .section {
    padding: 60px 0;
  }
}

@media (max-width: 768px) {
  .hero h1 {
    font-size: 2rem;
  }

  .objective-content {
    padding: 2rem;
  }
}
</style>
