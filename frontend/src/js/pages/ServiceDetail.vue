<template>
  <main class="service-detail-page" v-if="service">
    <!-- Hero Section -->
    <section class="service-hero-v3" :style="{ backgroundImage: `url(${service.image})` }">
      <div class="hero-img-overlay"></div>
      <div class="container hero-container-v3">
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
            <p class="hero-desc-v2">{{ service.description }}</p>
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
          image: '/img/servicios/ingenieriayconsultoria.jpeg',
          title: 'Ingeniería y Consultoría Técnica',
          description: 'Diseño, desarrollo, evaluación y gestión de proyectos de ingeniería en los sectores minero, energético, hidrocarburos, construcción, industria, infraestructura y afines.',
          longDescription: 'Diseño, desarrollo, evaluación y gestión de proyectos de ingeniería en los sectores minero, energético, hidrocarburos, construcción, industria, infraestructura y afines, en todas sus distintas etapas, incluyendo estudios técnicos, planeamiento, supervisión, control de calidad, evaluación de riesgos y gerenciamiento de proyectos.',
          features: [
            { title: 'Estudios Técnicos y Planeamiento', desc: 'Análisis de factibilidad, ingeniería conceptual, básica y de detalle para proyectos de gran escala.' },
            { title: 'Supervisión y Control de Calidad', desc: 'Control riguroso del cumplimiento de especificaciones técnicas, plazos y presupuestos en campo.' },
            { title: 'Evaluación de Riesgos Técnicos', desc: 'Identificación y gestión de riesgos en cada etapa del ciclo de vida del proyecto.' },
            { title: 'Gerenciamiento de Proyectos', desc: 'Gestión integral bajo metodologías EPCM para proyectos mineros, energéticos e industriales.' }
          ],
          benefits: [
            'Diagnósticos rápidos y precisos del desempeño.',
            'Optimización de tiempos y costos operativos.',
            'Cumplimiento de estándares internacionales.',
            'Acompañamiento en todo el ciclo de vida del proyecto.'
          ],
          steps: [
            { title: 'Diagnóstico Inicial', desc: 'Evaluación técnica de necesidades y levantamiento de información en campo.' },
            { title: 'Diseño y Planeamiento', desc: 'Elaboración de propuesta técnica, cronograma y presupuesto.' },
            { title: 'Ejecución y Supervisión', desc: 'Gestión en terreno con personal senior y control de avance.' },
            { title: 'Validación y Cierre', desc: 'Auditoría final, informes de cumplimiento y entrega de documentación.' }
          ],
          relatedProjects: [
            { id: 1, title: 'Supervisión Mina Cobre', image: '/img/servicios/operacionesespeciales.jpeg' },
            { id: 4, title: 'Gestión de Riesgos Técnicos', image: '/img/servicios/gestionderiesgos.jpeg' }
          ]
        },
        'hse': {
          id: 'hse',
          icon: 'shield-checkmark-outline',
          image: '/img/servicios/seguridad-salud-ocupacional.jpeg',
          title: 'Seguridad, Salud Ocupacional y Medio Ambiente',
          description: 'Diseño, implementación, evaluación, auditoría y mejora de sistemas de gestión HSE conforme a normas nacionales e internacionales.',
          longDescription: 'Diseño, implementación, evaluación, auditoría y mejora de sistemas de gestión de Seguridad y Salud en el Trabajo, Medio Ambiente y Calidad, conforme a normas nacionales Ley 29783 TR, DS 024 MEM e internacionales tales como ISO 45001, ISO 14001, ISO 9001 u otras aplicables; así como la supervisión técnica y supervisión HSE en campo y gabinete.',
          features: [
            { title: 'ISO 45001 / ISO 14001 / ISO 9001', desc: 'Implementación y preparación para certificación en normas internacionales de gestión.' },
            { title: 'Cumplimiento Ley 29783 y DS 024 MEM', desc: 'Adecuación normativa al marco legal peruano para sectores minero e industrial.' },
            { title: 'Supervisión HSE en Campo', desc: 'Personal especializado para supervisión técnica y HSE en terreno y gabinete.' },
            { title: 'Auditorías de Sistema de Gestión', desc: 'Evaluación objetiva del cumplimiento de estándares internacionales y legales.' }
          ],
          benefits: [
            'Protección de la vida y salud de los colaboradores.',
            'Cultura preventiva de cero riesgos.',
            'Cumplimiento legal y normativo garantizado.',
            'Reducción de incidentes y accidentes en operaciones.'
          ],
          steps: [
            { title: 'Línea Base HSE', desc: 'Diagnóstico del estado actual de seguridad y medio ambiente en la organización.' },
            { title: 'Diseño del Sistema', desc: 'Elaboración de políticas, procedimientos y plan anual de seguridad.' },
            { title: 'Implementación', desc: 'Despliegue del sistema HSE con capacitación y acompañamiento en campo.' },
            { title: 'Auditoría y Mejora Continua', desc: 'Seguimiento de indicadores y ajustes preventivos basados en evidencia.' }
          ],
          relatedProjects: [
            { id: 2, title: 'Implementación ISO 45001', image: '/img/servicios/seguridad-salud-ocupacional.jpeg' },
            { id: 6, title: 'Gestión de Riesgos HSE', image: '/img/servicios/gestionderiesgos.jpeg' }
          ]
        },
        'riesgos': {
          id: 'riesgos',
          icon: 'analytics-outline',
          image: '/img/servicios/gestionderiesgos.jpeg',
          title: 'Gestión de Riesgos y Cumplimiento Normativo',
          description: 'Elaboración de matrices IPERC, WRAC y HIRA; evaluación de riesgos críticos CRM; auditorías de cumplimiento normativo e investigación de incidentes.',
          longDescription: 'Elaboración, implementación y seguimiento de planes HSE; matrices IPERC, WRAC, HIRA; evaluación de riesgos críticos (CRM); controles operacionales; monitoreo ambiental y ocupacional; auditorías internas, externas, legales y de cumplimiento normativo, sistemas ISO, ICMM; investigaciones de incidentes y accidentes; e informes técnicos especializados.',
          features: [
            { title: 'Matrices IPERC, WRAC y HIRA', desc: 'Identificación, evaluación y control de peligros críticos bajo metodologías probadas.' },
            { title: 'Critical Risk Management (CRM)', desc: 'Evaluación y gestión de riesgos críticos con enfoque en controles operacionales.' },
            { title: 'Monitoreo Ambiental y Ocupacional', desc: 'Medición de agentes físicos, químicos y biológicos conforme a normativa vigente.' },
            { title: 'Investigación de Incidentes', desc: 'Análisis de causas raíz y elaboración de informes técnicos con planes de acción.' }
          ],
          benefits: [
            'Identificación temprana de riesgos críticos.',
            'Reducción de pérdidas por incidentes y accidentes.',
            'Cumplimiento de sistemas ISO e ICMM.',
            'Informes técnicos especializados para la gerencia.'
          ],
          steps: [
            { title: 'Mapeo de Riesgos', desc: 'Identificación de peligros y evaluación inicial de riesgos en todas las áreas.' },
            { title: 'Elaboración de Matrices', desc: 'Construcción de IPERC, WRAC y HIRA con participación del equipo operativo.' },
            { title: 'Controles Operacionales', desc: 'Definición e implementación de barreras y controles para riesgos críticos.' },
            { title: 'Auditoría y Reporte', desc: 'Auditorías de cumplimiento y elaboración de informes técnicos especializados.' }
          ],
          relatedProjects: [
            { id: 3, title: 'Evaluación de Riesgos Mina', image: '/img/servicios/gestionderiesgos.jpeg' },
            { id: 7, title: 'Auditoría HSE', image: '/img/servicios/seguridad-salud-ocupacional.jpeg' }
          ]
        },
        'capacitacion': {
          id: 'capacitacion',
          icon: 'school-outline',
          image: '/img/servicios/capacitacionyentrenamiento.jpeg',
          title: 'Capacitación y Entrenamiento',
          description: 'Certificación de personal en HSE, tareas de alto riesgo, metodologías FEL, HAZOP, Bow Tie Analysis y Critical Risk Management CRM.',
          longDescription: 'Prestación de servicios de capacitación, entrenamiento y certificación de personal en seguridad, salud ocupacional, medio ambiente, gestión de riesgos y riesgos críticos, tareas de alto riesgo, respuesta a emergencias, gestión de crisis, metodología FEL, HAZOP, Bow Tie Analysis (BTA), Critical Risk Management CRM y materias relacionadas.',
          features: [
            { title: 'Certificación en HSE y Riesgos Críticos', desc: 'Programas certificados en gestión de riesgos, tareas de alto riesgo y respuesta a emergencias.' },
            { title: 'HAZOP y Bow Tie Analysis (BTA)', desc: 'Formación en metodologías de análisis de peligros operacionales para industria y minería.' },
            { title: 'Critical Risk Management (CRM)', desc: 'Entrenamiento práctico en identificación y control de riesgos críticos en terreno.' },
            { title: 'Gestión de Crisis y Emergencias', desc: 'Simulacros y protocolos de respuesta para escenarios de crisis operacional.' }
          ],
          benefits: [
            'Personal certificado bajo estándares internacionales.',
            'Reducción de actos y condiciones inseguras.',
            'Cultura de seguridad integrada en la operación.',
            'Programas a medida por sector y nivel de riesgo.'
          ],
          steps: [
            { title: 'Diagnóstico de Necesidades', desc: 'Evaluación del perfil de riesgo y brechas de competencia del personal.' },
            { title: 'Diseño del Programa', desc: 'Elaboración de curricula a medida con metodologías teórico-prácticas.' },
            { title: 'Ejecución y Certificación', desc: 'Dictado de cursos, talleres y simulacros con emisión de certificados.' },
            { title: 'Evaluación de Impacto', desc: 'Medición de cambios en conducta y desempeño HSE post-capacitación.' }
          ],
          relatedProjects: [
            { id: 5, title: 'Programa CRM Minería', image: '/img/servicios/capacitacionyentrenamiento.jpeg' },
            { id: 8, title: 'Taller HAZOP Energía', image: '/img/servicios/operacionesespeciales.jpeg' }
          ]
        },
        'gestion-social': {
          id: 'gestion-social',
          icon: 'people-circle-outline',
          image: 'https://images.unsplash.com/photo-1517048676732-d65bc937f952?w=800&auto=format',
          title: 'Gestión Social, Relacionamiento Comunitario y Sostenibilidad',
          description: 'Consultoría en gestión de riesgos sociales, relacionamiento comunitario, gestión de stakeholders, comunicación estratégica y programas de inversión social.',
          longDescription: 'Prestación de servicios de consultoría en gestión social, gestión de riesgos sociales, mapeo de clima social, portabilidad y seguimiento en tiempos de crisis o convulsión social, relacionamiento comunitario, gestión de stakeholders, evaluación social, comunicación estratégica, prevención y gestión de conflictos sociales, programas de inversión social, sostenibilidad, responsabilidad social empresarial y acompañamiento social en proyectos de inversión pública y privada.',
          features: [
            { title: 'Relacionamiento Comunitario', desc: 'Estrategias de diálogo y gestión de expectativas con comunidades del área de influencia.' },
            { title: 'Gestión de Stakeholders', desc: 'Mapeo, análisis y plan de relacionamiento con actores clave del entorno social.' },
            { title: 'Prevención de Conflictos Sociales', desc: 'Mapeo de clima social y mecanismos de alerta temprana ante situaciones de tensión.' },
            { title: 'Programas de Inversión Social', desc: 'Diseño e implementación de iniciativas de RSE y sostenibilidad con impacto comunitario.' }
          ],
          benefits: [
            'Licencia social para operar asegurada.',
            'Reducción de conflictos y paralizaciones.',
            'Fortalecimiento de la reputación corporativa.',
            'Acompañamiento en proyectos de inversión pública y privada.'
          ],
          steps: [
            { title: 'Mapeo Social', desc: 'Identificación de actores, comunidades y riesgos sociales en el área de influencia.' },
            { title: 'Plan de Relacionamiento', desc: 'Diseño de estrategia de comunicación y relacionamiento con stakeholders.' },
            { title: 'Implementación', desc: 'Ejecución de actividades de diálogo, consulta e inversión social en campo.' },
            { title: 'Monitoreo y Reporte', desc: 'Seguimiento de indicadores sociales e informes de sostenibilidad.' }
          ],
          relatedProjects: [
            { id: 9, title: 'Gestión Social Proyecto Minero', image: '/img/servicios/ingenieriayconsultoria.jpeg' },
            { id: 10, title: 'Plan de RSE Comunidades', image: '/img/servicios/operacionesespeciales.jpeg' }
          ]
        },
        'operaciones': {
          id: 'operaciones',
          icon: 'hardware-chip-outline',
          image: '/img/servicios/operacionesespeciales.jpeg',
          title: 'Operaciones Especiales y Soporte Técnico',
          description: 'Asesoría en prospección y exploración minera, perforación Core y RC, gestión aeronáutica, campamentos Fly Camp y proyectos EPCM.',
          longDescription: 'Asesoría técnica en gestión de trabajos de prospección y exploración minera, trabajos de prospección geofísica, trabajos de perforación Core, RC y pozos de agua, transporte terrestre de pasajeros y mercancías, uso de aeronaves de ala fija y rotatoria para transporte de pasajeros y carga, evaluaciones de riesgos aeronáuticos, proyectos Greenfield y Brownfield, instalación y desinstalación de campamentos Fly Camps y temporales, evaluaciones y auditorias de campamentos en uso, auditorías de sistemas de gestión de seguridad operacional (SMS), aseguramiento operacional y tramitación de permisos vinculados al uso de aeronaves en proyectos de exploración y actividades afines, supervisión en paradas de planta y procesos, EPCM.',
          features: [
            { title: 'Exploración Minera y Geofísica', desc: 'Supervisión técnica en trabajos de prospección geofísica, perforación Core, RC y pozos de agua.' },
            { title: 'Gestión Aeronáutica', desc: 'Evaluaciones de riesgo aeronáutico, auditorías SMS y tramitación de permisos para aeronaves.' },
            { title: 'Campamentos Fly Camp', desc: 'Instalación, desinstalación y auditoría de campamentos en zonas de difícil acceso.' },
            { title: 'Supervisión en Paradas de Planta y EPCM', desc: 'Soporte técnico especializado en paradas programadas y gerenciamiento EPCM.' }
          ],
          benefits: [
            'Soporte técnico especializado en zonas remotas.',
            'Reducción de tiempos muertos en operaciones críticas.',
            'Gestión integral de permisos y autorizaciones.',
            'Cobertura en proyectos Greenfield y Brownfield.'
          ],
          steps: [
            { title: 'Planificación Operativa', desc: 'Definición de alcance, recursos y cronograma de operaciones especiales.' },
            { title: 'Movilización', desc: 'Despliegue de personal técnico y equipos a zonas de operación.' },
            { title: 'Ejecución y Supervisión', desc: 'Asesoría técnica y supervisión en campo durante toda la operación.' },
            { title: 'Informe y Cierre', desc: 'Elaboración de informes técnicos y gestión del cierre operativo.' }
          ],
          relatedProjects: [
            { id: 4, title: 'Fly Camp Sierra Central', image: '/img/servicios/operacionesespeciales.jpeg' },
            { id: 11, title: 'Perforación Core RC', image: '/img/servicios/ingenieriayconsultoria.jpeg' }
          ]
        },
        'comercializacion': {
          id: 'comercializacion',
          icon: 'cart-outline',
          image: '/img/servicios/comercializacionyteconologia.jpeg',
          title: 'Comercialización y Tecnología',
          description: 'Comercialización, alquiler y representación de equipos, herramientas, tecnología, software y soluciones digitales vinculadas a ingeniería, HSE y sostenibilidad.',
          longDescription: 'Comercialización, importación, exportación, alquiler y representación de equipos, herramientas, tecnología, software y soluciones digitales vinculadas a ingeniería, HSE, gestión social y sostenibilidad.',
          features: [
            { title: 'Representación de Equipos Especializados', desc: 'Acceso a equipos de última generación para exploración, monitoreo y operaciones industriales.' },
            { title: 'Software HSE y Gestión Social', desc: 'Soluciones digitales para gestión de incidentes, reporting y cumplimiento normativo.' },
            { title: 'Importación y Exportación', desc: 'Gestión de procesos aduaneros y logística internacional para equipos especializados.' },
            { title: 'Alquiler de Tecnología', desc: 'Modalidad de alquiler flexible para proyectos con plazos definidos.' }
          ],
          benefits: [
            'Acceso a tecnología de última generación.',
            'Reducción de CAPEX mediante modalidad de alquiler.',
            'Soporte técnico postventa especializado.',
            'Soluciones digitales integradas al ecosistema HSE.'
          ],
          steps: [
            { title: 'Levantamiento de Necesidades', desc: 'Identificación de requerimientos técnicos y de tecnología del cliente.' },
            { title: 'Propuesta Comercial', desc: 'Presentación de opciones de compra, alquiler o representación.' },
            { title: 'Suministro e Implementación', desc: 'Entrega, instalación y puesta en marcha de equipos y software.' },
            { title: 'Soporte y Mantenimiento', desc: 'Acompañamiento técnico y mantenimiento preventivo durante la operación.' }
          ],
          relatedProjects: [
            { id: 12, title: 'Software HSE Minería', image: '/img/servicios/comercializacionyteconologia.jpeg' },
            { id: 13, title: 'Equipos de Monitoreo', image: '/img/servicios/operacionesespeciales.jpeg' }
          ]
        },
        'alianzas': {
          id: 'alianzas',
          icon: 'git-network-outline',
          image: '/img/servicios/alinzasycontratacion.jpeg',
          title: 'Alianzas y Contratación',
          description: 'Contratos y alianzas estratégicas con personas naturales o jurídicas, nacionales o extranjeras, para el cumplimiento del objeto social de Antares Resources.',
          longDescription: 'Celebración de contratos, convenios y alianzas estratégicas con personas naturales o jurídicas, públicas o privadas, nacionales o extranjeras, para el cumplimiento de su objeto social. Antares Resources tiene alianzas estratégicas con empresas como Kunan Solutions para los temas de relacionamiento comunitario en Perú, con Kennedy Exploraciones para perforación y exploración minera y All Star Mining de Canadá. La sociedad podrá realizar toda actividad conexa, complementaria o necesaria, que contribuya directa o indirectamente al cumplimiento de su objeto social.',
          features: [
            { title: 'Kunan Solutions', desc: 'Alianza estratégica para servicios de relacionamiento comunitario y gestión social en Perú.' },
            { title: 'Kennedy Exploraciones', desc: 'Socio estratégico para trabajos de perforación y exploración minera en la región.' },
            { title: 'All Star Mining – Canadá', desc: 'Alianza internacional para proyectos de exploración y operaciones mineras de clase mundial.' },
            { title: 'Convenios Institucionales', desc: 'Contratos con entidades públicas y privadas para proyectos de inversión y consultoría.' }
          ],
          benefits: [
            'Red de socios con experiencia regional e internacional.',
            'Capacidad ampliada para proyectos de gran escala.',
            'Acceso a know-how y tecnología de clase mundial.',
            'Respaldo de aliados especializados por sector.'
          ],
          steps: [
            { title: 'Identificación de Socios', desc: 'Evaluación técnica y comercial de potenciales aliados estratégicos.' },
            { title: 'Negociación y Due Diligence', desc: 'Proceso de negociación, análisis legal y alineamiento de objetivos.' },
            { title: 'Formalización', desc: 'Suscripción de contratos, convenios o acuerdos de alianza estratégica.' },
            { title: 'Gestión de la Alianza', desc: 'Coordinación operativa y seguimiento de compromisos de la alianza.' }
          ],
          relatedProjects: [
            { id: 14, title: 'Proyecto con Kunan Solutions', image: '/img/servicios/alinzasycontratacion.jpeg' },
            { id: 15, title: 'Exploración con All Star Mining', image: '/img/servicios/operacionesespeciales.jpeg' }
          ]
        }
      }
    }
  },
  mounted() {
    this.loadService()
  },
  watch: {
    '$route.params.id'() {
      this.loadService()
    }
  },
  methods: {
    loadService() {
      const id = this.$route.params.id
      this.service = this.servicesDB[id] || null
    }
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
  background-size: cover;
  background-position: center;
  min-height: 70vh;
  display: flex;
  align-items: flex-end;
  overflow: hidden;
}

.hero-img-overlay {
  position: absolute;
  inset: 0;
  background: linear-gradient(to top, rgba(6, 11, 24, 0.97) 0%, rgba(6, 11, 24, 0.55) 50%, rgba(6, 11, 24, 0.2) 100%);
}

.hero-container-v3 {
  position: relative;
  z-index: 1;
  padding-bottom: 80px;
  padding-top: 120px;
  width: 100%;
}

.back-link-v2 {
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  color: rgba(255,255,255,0.7);
  text-decoration: none;
  font-weight: 600;
  margin-bottom: 3rem;
  transition: color 0.3s;
  position: relative;
  z-index: 1;
}

.back-link-v2:hover { color: #ffffff; }

.hero-header-v2 {
  display: flex;
  align-items: flex-end;
  gap: 2.5rem;
  position: relative;
  z-index: 1;
}

.hero-desc-v2 {
  color: rgba(255,255,255,0.75);
  font-size: 1.15rem;
  line-height: 1.6;
  margin-top: 1rem;
  max-width: 700px;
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
