const API_URL = 'http://localhost:8000'

export const apiService = {
  async getServices() {
    const res = await fetch(`${API_URL}/api/services`)
    return res.json()
  },

  async getCompanyInfo() {
    const res = await fetch(`${API_URL}/api/company`)
    return res.json()
  },

  async createContact(data) {
    const res = await fetch(`${API_URL}/api/contact`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json'
      },
      body: JSON.stringify(data)
    })
    return res.json()
  },

  async getContacts() {
    const res = await fetch(`${API_URL}/api/contacts`)
    return res.json()
  },

  async getStatus() {
    const res = await fetch(`${API_URL}/api/status`)
    return res.json()
  }
}
