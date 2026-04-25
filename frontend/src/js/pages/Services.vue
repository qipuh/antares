<template>
  <main class="services">
    <section class="services-hero">
      <h1>Nuestros Servicios</h1>
      <p>Soluciones integrales en ingeniería, HSE y gestión social</p>
    </section>

    <section class="services-grid-section">
      <div class="services-wrapper">
        <div class="service-card" v-for="(service, index) in mainServices" :key="service.id" :id="service.id">
          <div class="service-header">
            <div class="service-number">{{ String(index + 1).padStart(2, '0') }}</div>
            <div class="service-icon">
              <ion-icon :name="service.icon"></ion-icon>
            </div>
          </div>
          <h2>{{ service.title }}</h2>
          <p class="service-description">{{ service.description }}</p>
        </div>
      </div>
    </section>

    <section class="objective-section">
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
          icon: 'construct-outline',
          title: 'Ingeniería y Consultoría Técnica',
          description: 'Diseño, desarrollo, evaluación y gestión de proyectos de ingeniería en los sectores minero, energético, hidrocarburos, construcción, industria, infraestructura y afines, en todas sus distintas etapas, incluyendo estudios técnicos, planeamiento, supervisión, control de calidad, evaluación de riesgos y gerenciamiento de proyectos.'
        },
        {
          id: 'hse',
          number: '02',
          icon: 'shield-checkmark-outline',
          title: 'Seguridad, Salud Ocupacional y Medio Ambiente',
          description: 'Diseño, implementación, evaluación, auditoría y mejora de sistemas de gestión de Seguridad y Salud en el Trabajo, Medio Ambiente y Calidad, conforme a normas nacionales Ley 29783 TR, DS 024 MEM e internacionales tales como ISO 45001, ISO 14001, ISO 9001 u otras aplicables, así como la supervisión técnica y supervisión HSE en campo y gabinete.'
        },
        {
          id: 'riesgos',
          number: '03',
          icon: 'alert-circle-outline',
          title: 'Gestión de Riesgos y Cumplimiento Normativo',
          description: 'Elaboración, implementación y seguimiento de planes HSE; matrices IPERC, WRAC, HIRA; evaluación de riesgos críticos (CRM); controles operacionales; monitoreo ambiental y ocupacional; auditorías internas, externas, legales y de cumplimiento normativo, sistemas ISO, ICMM; investigaciones de incidentes y accidentes; e informes técnicos especializados.'
        },
        {
          id: 'capacitacion',
          number: '04',
          icon: 'school-outline',
          title: 'Capacitación y Entrenamiento',
          description: 'Prestación de servicios de capacitación, entrenamiento y certificación de personal en seguridad, salud ocupacional, medio ambiente, gestión de riesgos y riesgos críticos, tareas de alto riesgo, respuesta a emergencias, gestión de crisis, metodología FEL, HAZOP, Bow Tie Analysis (BTA), Critical Risk Management CRM y materias relacionadas.'
        },
        {
          id: 'gestion-social',
          number: '05',
          icon: 'people-outline',
          title: 'Gestión Social, Relacionamiento Comunitario y Sostenibilidad',
          description: 'Prestación de servicios de consultoría en gestión social, gestión de riesgos sociales, mapeo de clima social, portabilidad y seguimiento en tiempos de crisis o convulsión social, relacionamiento comunitario, gestión de stakeholders, evaluación social, comunicación estratégica, prevención y gestión de conflictos sociales, programas de inversión social, sostenibilidad, responsabilidad social empresarial y acompañamiento social en proyectos de inversión pública y privada.'
        },
        {
          id: 'operaciones',
          number: '06',
          icon: 'briefcase-outline',
          title: 'Operaciones Especiales y Soporte Técnico',
          description: 'Asesoría técnica en gestión de trabajos de prospección y exploración minera, trabajos de prospección geofísica, trabajos de perforación Core, RC y pozos de agua, transporte terrestre de pasajeros y mercancías, uso de aeronaves de ala fija y rotatoria para transporte de pasajeros y carga, evaluaciones de riesgos aeronáuticos, proyectos Greenfield y Brownfield, instalación y desinstalación de campamentos Fly Camps y temporales, evaluaciones y auditorias de campamentos en uso, auditorías de sistemas de gestión de seguridad operacional (SMS), aseguramiento operacional y tramitación de permisos vinculados al uso de aeronaves en proyectos de exploración y actividades afines, supervision en paradas de planta y procesos, EPCM.'
        },
        {
          id: 'comercializacion',
          number: '07',
          icon: 'cart-outline',
          title: 'Comercialización y Tecnología',
          description: 'Comercialización, importación, exportación, alquiler y representación de equipos, herramientas, tecnología, software y soluciones digitales vinculadas a ingeniería, HSE, gestión social y sostenibilidad.'
        },
        {
          id: 'alianzas',
          number: '08',
          icon: 'handshake-outline',
          title: 'Alianzas y Contratación',
          description: 'Celebración de contratos, convenios y alianzas estratégicas con personas naturales o jurídicas, públicas o privadas, nacionales o extranjeras, para el cumplimiento de su objeto social. Antares Resources tiene alianzas estratégicas con empresas como Kunan Solutions para los temas relacionamiento comunitario en Perú, con Kennedy Exploraciones para perforación y exploración minera y All Star Mining de Canada.'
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
  background: linear-gradient(135deg, #0066cc 0%, #00aacc 100%);
  padding: 80px 20px;
  color: white;
  text-align: center;
  border-bottom: 6px solid #00d4ff;
}

.services-hero h1 {
  font-size: 3rem;
  font-weight: 700;
  margin-bottom: 1rem;
  letter-spacing: -0.5px;
}

.services-hero p {
  font-size: 1.1rem;
  opacity: 0.95;
}

.services-grid-section {
  padding: 100px 20px;
  background: #ffffff;
}

.services-wrapper {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2.5rem;
}

.service-card {
  background: white;
  padding: 2.5rem;
  border-radius: 8px;
  border: 1px solid #e0e0e0;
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
  box-shadow: 0 8px 24px rgba(0, 102, 204, 0.15);
  transform: translateY(-4px);
}

.service-card:hover::before {
  opacity: 1;
}

.service-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 1.5rem;
}

.service-number {
  font-size: 2.2rem;
  font-weight: 700;
  color: #0066cc;
  line-height: 1;
}

.service-icon {
  font-size: 2rem;
  color: #00aacc;
}

.service-icon ion-icon {
  font-size: 2rem;
}

.service-card h2 {
  font-size: 1.3rem;
  font-weight: 700;
  color: #0066cc;
  margin-bottom: 1rem;
  line-height: 1.3;
}

.service-description {
  color: #555;
  font-size: 0.95rem;
  line-height: 1.7;
}

/* Objective Section */
.objective-section {
  padding: 100px 20px;
  background: linear-gradient(135deg, #f5f5f5 0%, #fafafa 100%);
}

.objective-wrapper {
  max-width: 1400px;
  margin: 0 auto;
}

.objective-header {
  margin-bottom: 3rem;
}

.objective-label {
  display: inline-block;
  background: linear-gradient(90deg, #00aacc 0%, #0066cc 100%);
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
  color: #0066cc;
  letter-spacing: -0.5px;
}

.objective-content {
  background: white;
  padding: 3rem;
  border-radius: 8px;
  border-left: 6px solid #00aacc;
}

.objective-content p {
  font-size: 1.05rem;
  line-height: 1.8;
  color: #333;
  margin-bottom: 1.5rem;
}

.objective-content p:last-child {
  margin-bottom: 0;
}

.objective-content strong {
  color: #0066cc;
  font-weight: 700;
}

@media (max-width: 768px) {
  .services-hero h1 {
    font-size: 2rem;
  }

  .services-wrapper {
    grid-template-columns: 1fr;
    gap: 2rem;
  }

  .objective-header h2 {
    font-size: 2rem;
  }

  .objective-content {
    padding: 2rem;
  }
}
</style>
