<template>
  <div class="admin-services">
    <div class="header-actions">
      <h2>Gestión de Servicios</h2>
      <button @click="showAddModal = true" class="btn-primary-admin">
        <ion-icon name="add-outline"></ion-icon>
        Nuevo Servicio
      </button>
    </div>

    <div class="table-container-admin">
      <table class="admin-table-v2">
        <thead>
          <tr>
            <th>N°</th>
            <th>Título</th>
            <th>Descripción</th>
            <th>Acciones</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="service in services" :key="service.id">
            <td class="num-col">{{ service.number }}</td>
            <td class="title-col"><strong>{{ service.title }}</strong></td>
            <td class="desc-col">{{ truncate(service.description, 80) }}</td>
            <td class="actions-col">
              <button @click="deleteService(service.id)" class="btn-delete">
                <ion-icon name="trash-outline"></ion-icon>
              </button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <!-- Simple Add Modal -->
    <div v-if="showAddModal" class="admin-modal-overlay">
      <div class="admin-modal">
        <h3>Agregar Nuevo Servicio</h3>
        <form @submit.prevent="saveService">
          <div class="form-group">
            <label>Número (ej: 09)</label>
            <input v-model="newService.number" type="text" placeholder="01">
          </div>
          <div class="form-group">
            <label>Título del Servicio</label>
            <input v-model="newService.title" type="text" required>
          </div>
          <div class="form-group">
            <label>Descripción</label>
            <textarea v-model="newService.description" required></textarea>
          </div>
          <div class="modal-footer">
            <button type="button" @click="showAddModal = false" class="btn-cancel">Cancelar</button>
            <button type="submit" class="btn-save">Guardar Servicio</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'AdminServices',
  data() {
    return {
      services: [],
      showAddModal: false,
      newService: {
        number: '',
        title: '',
        description: '',
        icon: 'construct-outline'
      }
    }
  },
  mounted() {
    this.fetchServices()
  },
  methods: {
    async fetchServices() {
      try {
        const res = await fetch('http://localhost:8000/api/services')
        this.services = await res.json()
      } catch (err) { console.error(err) }
    },
    async saveService() {
      try {
        const res = await fetch('http://localhost:8000/api/services', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify(this.newService)
        })
        if (res.ok) {
          this.showAddModal = false
          this.fetchServices()
          this.newService = { number: '', title: '', description: '', icon: 'construct-outline' }
        }
      } catch (err) { console.error(err) }
    },
    async deleteService(id) {
      if (!confirm('¿Seguro que desea eliminar este servicio?')) return
      try {
        await fetch(`http://localhost:8000/api/services/${id}`, { method: 'DELETE' })
        this.fetchServices()
      } catch (err) { console.error(err) }
    },
    truncate(str, n) {
      return str.length > n ? str.substr(0, n - 1) + '...' : str
    }
  }
}
</script>

<style scoped>
.header-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 2rem;
}

.btn-primary-admin {
  background: #2563eb;
  color: white;
  border: none;
  padding: 0.8rem 1.5rem;
  border-radius: 10px;
  font-weight: 700;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.table-container-admin {
  background: white;
  border-radius: 20px;
  border: 1px solid #e2e8f0;
  overflow: hidden;
}

.admin-table-v2 {
  width: 100%;
  border-collapse: collapse;
}

.admin-table-v2 th {
  text-align: left;
  padding: 1rem 2rem;
  background: #f8fafc;
  color: #64748b;
  font-size: 0.8rem;
  text-transform: uppercase;
}

.admin-table-v2 td {
  padding: 1.2rem 2rem;
  border-bottom: 1px solid #f1f5f9;
}

.num-col { font-weight: 800; color: #2563eb; }
.desc-col { color: #64748b; font-size: 0.9rem; }

.btn-delete {
  background: #fee2e2;
  color: #ef4444;
  border: none;
  width: 36px;
  height: 36px;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.2s;
}

.btn-delete:hover {
  background: #ef4444;
  color: white;
}

/* Modal */
.admin-modal-overlay {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  backdrop-filter: blur(4px);
}

.admin-modal {
  background: white;
  width: 500px;
  padding: 2.5rem;
  border-radius: 24px;
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.2);
}

.admin-modal h3 { margin-bottom: 1.5rem; font-weight: 800; }

.form-group { margin-bottom: 1.2rem; }
.form-group label { display: block; margin-bottom: 0.5rem; font-weight: 700; font-size: 0.9rem; }
.form-group input, .form-group textarea {
  width: 100%;
  padding: 0.8rem;
  border: 1px solid #e2e8f0;
  border-radius: 10px;
  font-family: inherit;
}

.modal-footer {
  display: flex;
  justify-content: flex-end;
  gap: 1rem;
  margin-top: 2rem;
}

.btn-cancel { background: #f1f5f9; border: none; padding: 0.8rem 1.5rem; border-radius: 10px; cursor: pointer; }
.btn-save { background: #2563eb; color: white; border: none; padding: 0.8rem 1.5rem; border-radius: 10px; cursor: pointer; font-weight: 700; }
</style>
