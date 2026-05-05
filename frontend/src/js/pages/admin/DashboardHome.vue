<template>
  <div class="dashboard-stats">
    <div class="stat-card">
      <div class="stat-icon blue">
        <ion-icon name="construct-outline"></ion-icon>
      </div>
      <div class="stat-info">
        <h3>Servicios</h3>
        <p class="num">{{ stats.services }}</p>
      </div>
    </div>
    <div class="stat-card">
      <div class="stat-icon green">
        <ion-icon name="briefcase-outline"></ion-icon>
      </div>
      <div class="stat-info">
        <h3>Proyectos</h3>
        <p class="num">{{ stats.projects }}</p>
      </div>
    </div>
    <div class="stat-card">
      <div class="stat-icon orange">
        <ion-icon name="mail-outline"></ion-icon>
      </div>
      <div class="stat-info">
        <h3>Mensajes</h3>
        <p class="num">{{ stats.contacts }}</p>
      </div>
    </div>
  </div>

  <div class="recent-grid">
    <div class="recent-card">
      <div class="card-header">
        <h2>Mensajes Recientes</h2>
        <RouterLink to="/admin/contactos" class="btn-view-all">Ver todos</RouterLink>
      </div>
      <div class="table-responsive">
        <table class="admin-table">
          <thead>
            <tr>
              <th>Nombre</th>
              <th>Asunto</th>
              <th>Fecha</th>
              <th>Acciones</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="contact in recentContacts" :key="contact.id">
              <td>{{ contact.name }}</td>
              <td>{{ contact.subject }}</td>
              <td>{{ formatDate(contact.created_at) }}</td>
              <td>
                <RouterLink :to="`/admin/contactos`" class="btn-action">Ver</RouterLink>
              </td>
            </tr>
            <tr v-if="recentContacts.length === 0">
              <td colspan="4" class="empty-state">No hay mensajes recientes</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'DashboardHome',
  data() {
    return {
      stats: {
        services: 0,
        projects: 0,
        contacts: 0
      },
      recentContacts: []
    }
  },
  mounted() {
    this.fetchStats()
  },
  methods: {
    async fetchStats() {
      try {
        // Fetch contacts for recent list
        const res = await fetch('http://localhost:8000/api/contacts')
        const data = await res.json()
        this.recentContacts = data.slice(0, 5)
        this.stats.contacts = data.length

        // Fetch services
        const resServ = await fetch('http://localhost:8000/api/services')
        const dataServ = await resServ.json()
        this.stats.services = dataServ.length

        // Fetch projects
        const resProj = await fetch('http://localhost:8000/api/projects')
        const dataProj = await resProj.json()
        this.stats.projects = dataProj.length
      } catch (err) {
        console.error('Error fetching admin stats:', err)
      }
    },
    formatDate(dateStr) {
      return new Date(dateStr).toLocaleDateString('es-ES', {
        day: '2-digit',
        month: 'short',
        hour: '2-digit',
        minute: '2-digit'
      })
    }
  }
}
</script>

<style scoped>
.dashboard-stats {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 2rem;
  margin-bottom: 3rem;
}

.stat-card {
  background: white;
  padding: 2rem;
  border-radius: 20px;
  display: flex;
  align-items: center;
  gap: 1.5rem;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
  border: 1px solid #e2e8f0;
}

.stat-icon {
  width: 60px;
  height: 60px;
  border-radius: 16px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.5rem;
}

.stat-icon.blue { background: #eff6ff; color: #2563eb; }
.stat-icon.green { background: #f0fdf4; color: #16a34a; }
.stat-icon.orange { background: #fff7ed; color: #ea580c; }

.stat-info h3 {
  font-size: 0.9rem;
  color: #64748b;
  font-weight: 600;
  margin-bottom: 0.25rem;
}

.stat-info .num {
  font-size: 1.8rem;
  font-weight: 800;
  color: #0f172a;
}

.recent-card {
  background: white;
  border-radius: 20px;
  border: 1px solid #e2e8f0;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
}

.card-header {
  padding: 1.5rem 2rem;
  border-bottom: 1px solid #e2e8f0;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.card-header h2 {
  font-size: 1.25rem;
  font-weight: 800;
}

.btn-view-all {
  color: #2563eb;
  font-weight: 700;
  text-decoration: none;
  font-size: 0.9rem;
}

.admin-table {
  width: 100%;
  border-collapse: collapse;
}

.admin-table th {
  text-align: left;
  padding: 1rem 2rem;
  background: #f8fafc;
  font-size: 0.85rem;
  color: #64748b;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.admin-table td {
  padding: 1.2rem 2rem;
  border-bottom: 1px solid #f1f5f9;
  font-size: 0.95rem;
  color: #334155;
}

.empty-state {
  text-align: center;
  color: #94a3b8;
  padding: 3rem !important;
}

.btn-action {
  color: #2563eb;
  text-decoration: none;
  font-weight: 700;
}
</style>
