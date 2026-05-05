<template>
  <div class="admin-contacts">
    <div class="header-actions">
      <h2>Mensajes Recibidos</h2>
      <button @click="fetchContacts" class="btn-refresh">
        <ion-icon name="refresh-outline"></ion-icon>
        Actualizar
      </button>
    </div>

    <div class="contacts-grid">
      <div v-for="contact in contacts" :key="contact.id" class="contact-item-card">
        <div class="contact-header">
          <div class="contact-meta">
            <span class="date">{{ formatDate(contact.created_at) }}</span>
            <span class="service-tag" v-if="contact.service">{{ contact.service }}</span>
          </div>
          <h3>{{ contact.subject }}</h3>
        </div>
        
        <div class="contact-info">
          <p><strong><ion-icon name="person-outline"></ion-icon></strong> {{ contact.name }}</p>
          <p><strong><ion-icon name="mail-outline"></ion-icon></strong> {{ contact.email }}</p>
          <p v-if="contact.phone"><strong><ion-icon name="call-outline"></ion-icon></strong> {{ contact.phone }}</p>
          <p v-if="contact.company"><strong><ion-icon name="business-outline"></ion-icon></strong> {{ contact.company }}</p>
        </div>

        <div class="contact-message">
          <p>{{ contact.message }}</p>
        </div>
      </div>

      <div v-if="contacts.length === 0" class="empty-state-v2">
        <ion-icon name="mail-open-outline"></ion-icon>
        <p>No hay mensajes de contacto registrados aún.</p>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'AdminContacts',
  data() {
    return {
      contacts: []
    }
  },
  mounted() {
    this.fetchContacts()
  },
  methods: {
    async fetchContacts() {
      try {
        const res = await fetch('http://localhost:8000/api/contacts')
        const data = await res.json()
        this.contacts = data
      } catch (err) {
        console.error('Error fetching contacts:', err)
      }
    },
    formatDate(dateStr) {
      return new Date(dateStr).toLocaleDateString('es-ES', {
        day: '2-digit',
        month: 'long',
        year: 'numeric',
        hour: '2-digit',
        minute: '2-digit'
      })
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

.btn-refresh {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.8rem 1.5rem;
  background: #ffffff;
  border: 1px solid #e2e8f0;
  border-radius: 10px;
  font-weight: 700;
  cursor: pointer;
  transition: all 0.3s;
}

.btn-refresh:hover {
  background: #f8fafc;
  border-color: #2563eb;
  color: #2563eb;
}

.contacts-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
  gap: 2rem;
}

.contact-item-card {
  background: white;
  padding: 2rem;
  border-radius: 20px;
  border: 1px solid #e2e8f0;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
}

.contact-header {
  margin-bottom: 1.5rem;
  border-bottom: 1px solid #f1f5f9;
  padding-bottom: 1rem;
}

.contact-meta {
  display: flex;
  justify-content: space-between;
  margin-bottom: 0.5rem;
}

.date {
  font-size: 0.8rem;
  color: #94a3b8;
  font-weight: 600;
}

.service-tag {
  background: #eff6ff;
  color: #2563eb;
  font-size: 0.75rem;
  font-weight: 800;
  padding: 2px 10px;
  border-radius: 5px;
  text-transform: uppercase;
}

.contact-header h3 {
  font-size: 1.2rem;
  font-weight: 800;
  color: #0f172a;
}

.contact-info {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  margin-bottom: 1.5rem;
}

.contact-info p {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  font-size: 0.95rem;
  color: #475569;
}

.contact-info ion-icon {
  color: #2563eb;
}

.contact-message {
  background: #f8fafc;
  padding: 1.2rem;
  border-radius: 12px;
  font-size: 0.95rem;
  line-height: 1.6;
  color: #334155;
  border-left: 4px solid #2563eb;
}

.empty-state-v2 {
  grid-column: 1 / -1;
  text-align: center;
  padding: 5rem;
  color: #94a3b8;
}

.empty-state-v2 ion-icon {
  font-size: 4rem;
  margin-bottom: 1rem;
}
</style>
