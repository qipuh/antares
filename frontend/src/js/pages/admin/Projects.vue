<template>
  <div class="admin-projects">
    <div class="header-actions">
      <h2>Gestión de Proyectos</h2>
      <button @click="showAddModal = true" class="btn-primary-admin">
        <ion-icon name="add-outline"></ion-icon>
        Nuevo Proyecto
      </button>
    </div>

    <div class="table-container-admin">
      <table class="admin-table-v2">
        <thead>
          <tr>
            <th>Categoría</th>
            <th>Proyecto</th>
            <th>Ubicación</th>
            <th>Año</th>
            <th>Acciones</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="project in projects" :key="project.id">
            <td><span class="cat-badge">{{ project.category }}</span></td>
            <td><strong>{{ project.title }}</strong></td>
            <td>{{ project.location }}</td>
            <td>{{ project.year }}</td>
            <td>
              <button @click="deleteProject(project.id)" class="btn-delete">
                <ion-icon name="trash-outline"></ion-icon>
              </button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <!-- Modal Add Project -->
    <div v-if="showAddModal" class="admin-modal-overlay">
      <div class="admin-modal">
        <h3>Agregar Nuevo Proyecto</h3>
        <form @submit.prevent="saveProject">
          <div class="form-grid">
            <div class="form-group">
              <label>Categoría</label>
              <select v-model="newProject.category" required>
                <option>Minería</option>
                <option>HSE</option>
                <option>Social</option>
                <option>Ingeniería</option>
              </select>
            </div>
            <div class="form-group">
              <label>Año</label>
              <input v-model="newProject.year" type="text" placeholder="2023" required>
            </div>
          </div>
          <div class="form-group">
            <label>Título del Proyecto</label>
            <input v-model="newProject.title" type="text" required>
          </div>
          <div class="form-group">
            <label>Ubicación</label>
            <input v-model="newProject.location" type="text" placeholder="Ciudad, País" required>
          </div>
          <div class="form-group">
            <label>Descripción</label>
            <textarea v-model="newProject.description" required></textarea>
          </div>
          <div class="modal-footer">
            <button type="button" @click="showAddModal = false" class="btn-cancel">Cancelar</button>
            <button type="submit" class="btn-save">Guardar Proyecto</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'AdminProjects',
  data() {
    return {
      projects: [],
      showAddModal: false,
      newProject: {
        category: 'Minería',
        title: '',
        location: '',
        year: '',
        description: '',
        image: 'https://images.unsplash.com/photo-1541888946425-d81bb19480c5?w=800&auto=format'
      }
    }
  },
  mounted() {
    this.fetchProjects()
  },
  methods: {
    async fetchProjects() {
      try {
        const res = await fetch('http://localhost:8000/api/projects')
        this.projects = await res.json()
      } catch (err) { console.error(err) }
    },
    async saveProject() {
      try {
        const res = await fetch('http://localhost:8000/api/projects', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify(this.newProject)
        })
        if (res.ok) {
          this.showAddModal = false
          this.fetchProjects()
          this.newProject = { category: 'Minería', title: '', location: '', year: '', description: '', image: 'https://images.unsplash.com/photo-1541888946425-d81bb19480c5?w=800&auto=format' }
        }
      } catch (err) { console.error(err) }
    },
    async deleteProject(id) {
      if (!confirm('¿Seguro que desea eliminar este proyecto?')) return
      try {
        await fetch(`http://localhost:8000/api/projects/${id}`, { method: 'DELETE' })
        this.fetchProjects()
      } catch (err) { console.error(err) }
    }
  }
}
</script>

<style scoped>
.header-actions { display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem; }
.btn-primary-admin { background: #2563eb; color: white; border: none; padding: 0.8rem 1.5rem; border-radius: 10px; font-weight: 700; cursor: pointer; display: flex; align-items: center; gap: 0.5rem; }

.table-container-admin { background: white; border-radius: 20px; border: 1px solid #e2e8f0; overflow: hidden; }
.admin-table-v2 { width: 100%; border-collapse: collapse; }
.admin-table-v2 th { text-align: left; padding: 1rem 2rem; background: #f8fafc; color: #64748b; font-size: 0.8rem; text-transform: uppercase; }
.admin-table-v2 td { padding: 1.2rem 2rem; border-bottom: 1px solid #f1f5f9; }

.cat-badge { background: #eff6ff; color: #2563eb; font-size: 0.75rem; font-weight: 800; padding: 4px 10px; border-radius: 6px; text-transform: uppercase; }

.btn-delete { background: #fee2e2; color: #ef4444; border: none; width: 36px; height: 36px; border-radius: 8px; cursor: pointer; }
.btn-delete:hover { background: #ef4444; color: white; }

.admin-modal-overlay { position: fixed; inset: 0; background: rgba(0, 0, 0, 0.5); display: flex; align-items: center; justify-content: center; z-index: 1000; backdrop-filter: blur(4px); }
.admin-modal { background: white; width: 600px; padding: 2.5rem; border-radius: 24px; }
.form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; }
.form-group { margin-bottom: 1.2rem; }
.form-group label { display: block; margin-bottom: 0.5rem; font-weight: 700; font-size: 0.9rem; }
.form-group input, .form-group textarea, .form-group select { width: 100%; padding: 0.8rem; border: 1px solid #e2e8f0; border-radius: 10px; font-family: inherit; }
.modal-footer { display: flex; justify-content: flex-end; gap: 1rem; margin-top: 2rem; }
.btn-cancel { background: #f1f5f9; border: none; padding: 0.8rem 1.5rem; border-radius: 10px; cursor: pointer; }
.btn-save { background: #2563eb; color: white; border: none; padding: 0.8rem 1.5rem; border-radius: 10px; cursor: pointer; font-weight: 700; }
</style>
