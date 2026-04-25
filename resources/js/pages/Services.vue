<template>
  <main class="services">
    <section class="services-hero">
      <div class="container">
        <h1>Nuestros Servicios</h1>
        <p>Soluciones integrales de ingeniería, HSE y gestión social para proyectos mineros y energéticos</p>
      </div>
    </section>

    <section class="services-content">
      <div class="container">
        <div class="service-item" v-for="service in services" :key="service.id" :id="service.id">
          <div class="service-header">
            <div class="service-number">{{ service.number }}</div>
            <h2>{{ service.title }}</h2>
          </div>
          <div class="service-body">
            <p>{{ service.description }}</p>
            <h4>Incluye:</h4>
            <ul class="service-list">
              <li v-for="item in service.items" :key="item">{{ item }}</li>
            </ul>
          </div>
        </div>
      </div>
    </section>

    <section class="expertise-section">
      <div class="container">
        <h2>Nuestra Experiencia</h2>
        <div class="expertise-grid">
          <div class="expertise-card" v-for="exp in expertise" :key="exp.id">
            <h3>{{ exp.sector }}</h3>
            <p>{{ exp.description }}</p>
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
      services: [
        {
          id: 'ingenieria',
          number: '01',
          title: 'Ingeniería y Consultoría Técnica',
          description: 'Diseño, desarrollo, evaluación y gestión de proyectos de ingeniería en los sectores minero, energético, hidrocarburos, construcción, industria e infraestructura.',
          items: [
            'Estudios técnicos y planeamiento',
            'Supervisión y control de calidad',
            'Evaluación de riesgos',
            'Gerenciamiento de proyectos',
            'Proyectos greenfield y brownfield'
          ]
        },
        {
          id: 'hse',
          number: '02',
          title: 'Seguridad, Salud Ocupacional y Medio Ambiente (HSE)',
          description: 'Diseño, implementación, evaluación y auditoría de sistemas de gestión de Seguridad y Salud en el Trabajo, Medio Ambiente y Calidad conforme a normas nacionales e internacionales.',
          items: [
            'Sistemas de gestión HSE ISO 45001, ISO 14001, ISO 9001',
            'Planes HSE y matrices de riesgo',
            'Evaluación de riesgos críticos (CRM)',
            'Auditorías internas, externas y legales',
            'Supervisión técnica HSE en campo y gabinete'
          ]
        },
        {
          id: 'riesgos',
          number: '03',
          title: 'Gestión de Riesgos y Cumplimiento Normativo',
          description: 'Elaboración, implementación y seguimiento de planes HSE con enfoque integral en riesgo crítico y cumplimiento normativo.',
          items: [
            'Matrices IPERC, WRAC, HIRA',
            'Evaluación de riesgos críticos (CRM)',
            'Controles operacionales',
            'Monitoreo ambiental y ocupacional',
            'Investigaciones de incidentes y accidentes'
          ]
        },
        {
          id: 'capacitacion',
          number: '04',
          title: 'Capacitación y Entrenamiento',
          description: 'Servicios de capacitación, entrenamiento y certificación de personal en seguridad, salud ocupacional y gestión de riesgos.',
          items: [
            'Capacitación en seguridad y HSE',
            'Metodología FEL, HAZOP, BTA',
            'Critical Risk Management (CRM)',
            'Respuesta a emergencias',
            'Gestión de crisis'
          ]
        },
        {
          id: 'gestion-social',
          number: '05',
          title: 'Gestión Social y Sostenibilidad',
          description: 'Consultoría integral en gestión social, relacionamiento comunitario y sostenibilidad para proyectos de inversión.',
          items: [
            'Gestión de riesgos sociales',
            'Mapeo de clima social',
            'Relacionamiento comunitario',
            'Gestión de stakeholders',
            'Programas de inversión social'
          ]
        },
        {
          id: 'operaciones',
          number: '06',
          title: 'Operaciones Especiales y Soporte Técnico',
          description: 'Asesoría técnica especializada en prospección minera, exploración, perforación y operaciones especiales.',
          items: [
            'Gestión de prospección y exploración minera',
            'Proyectos greenfield y brownfield',
            'Evaluaciones de riesgos aeronáuticos',
            'Auditorías de campamentos',
            'Supervisión en paradas de planta'
          ]
        }
      ],
      expertise: [
        {
          id: 1,
          sector: 'Sector Minero',
          description: 'Experiencia en operaciones de exploración, prospección, extracción y procesamiento de minerales.'
        },
        {
          id: 2,
          sector: 'Sector Energético',
          description: 'Proyectos de generación, transmisión y distribución de energía con enfoque HSE.'
        },
        {
          id: 3,
          sector: 'Hidrocarburos',
          description: 'Operaciones de exploración, extracción y procesamiento de petróleo y gas.'
        },
        {
          id: 4,
          sector: 'Construcción e Infraestructura',
          description: 'Proyectos de infraestructura vial, portuaria y de servicios.'
        }
      ]
    }
  }
}
</script>

<style scoped>
.services {
  flex: 1;
}

.services-hero {
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  color: white;
  padding: 60px 20px;
  text-align: center;
}

.services-hero h1 {
  font-size: 2.5rem;
  margin-bottom: 1rem;
}

.services-hero p {
  font-size: 1.1rem;
  opacity: 0.95;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
}

.services-content {
  padding: 60px 20px;
  background-color: #f9f9f9;
}

.service-item {
  background: white;
  padding: 2.5rem;
  margin-bottom: 2rem;
  border-radius: 10px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  border-left: 5px solid #0fbac3;
}

.service-header {
  display: flex;
  align-items: flex-start;
  gap: 2rem;
  margin-bottom: 1.5rem;
}

.service-number {
  font-size: 2.5rem;
  font-weight: bold;
  color: #0fbac3;
  min-width: 70px;
}

.service-header h2 {
  color: #1a5f8f;
  font-size: 1.6rem;
}

.service-body p {
  color: #666;
  font-size: 1rem;
  line-height: 1.6;
  margin-bottom: 1.5rem;
}

.service-body h4 {
  color: #1a5f8f;
  margin-bottom: 1rem;
  font-size: 1.1rem;
}

.service-list {
  list-style: none;
  padding: 0;
}

.service-list li {
  padding-left: 2rem;
  margin-bottom: 0.7rem;
  color: #666;
  position: relative;
}

.service-list li:before {
  content: '✓';
  position: absolute;
  left: 0;
  color: #0fbac3;
  font-weight: bold;
}

.expertise-section {
  padding: 60px 20px;
  background-color: white;
}

.expertise-section h2 {
  font-size: 2.5rem;
  text-align: center;
  margin-bottom: 3rem;
  color: #1a5f8f;
}

.expertise-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 2rem;
}

.expertise-card {
  background: linear-gradient(135deg, #1a5f8f 0%, #0fbac3 100%);
  color: white;
  padding: 2.5rem;
  border-radius: 10px;
  transition: all 0.3s ease;
}

.expertise-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 5px 20px rgba(26, 95, 143, 0.3);
}

.expertise-card h3 {
  font-size: 1.3rem;
  margin-bottom: 1rem;
}

.expertise-card p {
  font-size: 0.95rem;
  line-height: 1.6;
  opacity: 0.95;
}

@media (max-width: 768px) {
  .services-hero h1 {
    font-size: 2rem;
  }

  .service-header {
    flex-direction: column;
    gap: 1rem;
  }

  .expertise-section h2 {
    font-size: 2rem;
  }
}
</style>
