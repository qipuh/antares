<template>
  <div class="chatbot-container" :class="{ 'is-open': isOpen }">
    <!-- Simplified Chat Button -->
    <button class="chat-toggle-btn" @click="toggleChat">
      <ion-icon :name="isOpen ? 'close-outline' : 'logo-whatsapp'"></ion-icon>
    </button>

    <!-- Chat Window -->
    <div class="chat-window">
      <div class="chat-header">
        <div class="header-info">
          <div class="avatar-box">
            <img src="/img/logo2.png" alt="Antares Assistant" class="bot-avatar">
            <span class="online-status"></span>
          </div>
          <div class="text-info">
            <h4>Asistente Antares</h4>
            <p>En línea • Respuesta inmediata</p>
          </div>
        </div>
      </div>

      <div class="chat-body" ref="chatBody">
        <div v-for="(msg, index) in messages" :key="index" :class="['msg-bubble', msg.type]">
          <p>{{ msg.text }}</p>
        </div>

        <!-- Typing Indicator -->
        <div class="typing-indicator" v-if="isTyping">
          <span></span><span></span><span></span>
        </div>
      </div>

      <div class="chat-footer">
        <div class="options-grid" v-if="showOptions">
          <button 
            v-for="option in currentOptions" 
            :key="option.id" 
            @click="handleOption(option)"
            class="option-btn"
          >
            {{ option.label }}
          </button>
        </div>
        
        <div class="whatsapp-redirect" v-if="showWhatsAppBtn">
          <button @click="redirectToWhatsApp" class="btn-whatsapp">
            Continuar en WhatsApp
            <ion-icon name="logo-whatsapp"></ion-icon>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'ChatBot',
  data() {
    return {
      isOpen: false,
      hasInteracted: false,
      isTyping: false,
      showOptions: false,
      showWhatsAppBtn: false,
      messages: [],
      currentOptions: [],
      whatsappNumber: '51900650062',
      flow: {
        start: {
          text: '¡Hola! Bienvenido a Antares Resources. Soy su asistente técnico virtual. ¿En qué puedo ayudarle hoy?',
          options: [
            { id: 'servicios', label: 'Ver Servicios', next: 'servicios' },
            { id: 'proyectos', label: 'Consultar Proyectos', next: 'proyectos' },
            { id: 'asesor', label: 'Hablar con Asesor', next: 'asesor' }
          ]
        },
        servicios: {
          text: 'Ofrecemos soluciones en Ingeniería, HSE y Gestión Social. ¿Desea que un experto le explique el alcance de alguno en particular?',
          options: [
            { id: 'si_servicios', label: 'Sí, contactar experto', next: 'asesor' },
            { id: 'volver', label: 'Volver al inicio', next: 'start' }
          ]
        },
        proyectos: {
          text: 'Contamos con una amplia trayectoria en proyectos mineros e industriales de gran escala. ¿Tiene un proyecto específico que desea consultarnos?',
          options: [
            { id: 'si_proyectos', label: 'Sí, cotizar proyecto', next: 'asesor' },
            { id: 'volver', label: 'Volver al inicio', next: 'start' }
          ]
        },
        asesor: {
          text: 'Perfecto. Para brindarle una atención personalizada y técnica, lo redirigiré con uno de nuestros especialistas en WhatsApp.',
          options: [],
          final: true
        }
      }
    }
  },
  methods: {
    toggleChat() {
      this.isOpen = !this.isOpen
      if (this.isOpen && !this.hasInteracted) {
        this.startFlow()
      }
      this.hasInteracted = true
    },
    async startFlow() {
      this.messages = []
      await this.typeMessage(this.flow.start.text)
      this.currentOptions = this.flow.start.options
      this.showOptions = true
    },
    async handleOption(option) {
      this.showOptions = false
      this.messages.push({ text: option.label, type: 'user' })
      this.scrollToBottom()

      const nextStep = this.flow[option.next]
      await this.typeMessage(nextStep.text)
      
      if (nextStep.final) {
        this.showWhatsAppBtn = true
      } else {
        this.currentOptions = nextStep.options
        this.showOptions = true
      }
    },
    async typeMessage(text) {
      this.isTyping = true
      await new Promise(resolve => setTimeout(resolve, 1000))
      this.isTyping = false
      this.messages.push({ text, type: 'bot' })
      this.scrollToBottom()
    },
    scrollToBottom() {
      this.$nextTick(() => {
        const body = this.$refs.chatBody
        if (body) body.scrollTop = body.scrollHeight
      })
    },
    redirectToWhatsApp() {
      const message = "Hola Antares Resources, vengo desde el chat de la web y me gustaría recibir asesoría técnica."
      const url = `https://wa.me/${this.whatsappNumber}?text=${encodeURIComponent(message)}`
      window.open(url, '_blank')
    }
  }
}
</script>

<style scoped>
.chatbot-container {
  position: fixed;
  bottom: 30px;
  right: 30px;
  z-index: 9999;
  font-family: 'Inter', sans-serif;
}

/* Simplified Toggle Button */
.chat-toggle-btn {
  width: 60px;
  height: 60px;
  background: #25d366; /* WhatsApp Green */
  border: none;
  border-radius: 50%;
  color: #ffffff;
  font-size: 2.2rem;
  cursor: pointer;
  box-shadow: 0 8px 20px rgba(34, 197, 94, 0.4);
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
}

.chat-toggle-btn:hover {
  transform: scale(1.1);
  box-shadow: 0 12px 24px rgba(34, 197, 94, 0.5);
}

/* Chat Window */
.chat-window {
  position: absolute;
  bottom: 85px;
  right: 0;
  width: 380px;
  height: 550px;
  background: #ffffff;
  border-radius: 24px;
  box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
  display: flex;
  flex-direction: column;
  overflow: hidden;
  opacity: 0;
  visibility: hidden;
  transform: translateY(20px) scale(0.9);
  transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
}

.is-open .chat-window {
  opacity: 1;
  visibility: visible;
  transform: translateY(0) scale(1);
}

/* Header */
.chat-header {
  background: #0f172a;
  padding: 1.5rem;
  color: #ffffff;
}

.header-info {
  display: flex;
  align-items: center;
  gap: 1rem;
}

.avatar-box {
  position: relative;
  width: 48px;
  height: 48px;
}

.bot-avatar {
  width: 100%;
  height: 100%;
  border-radius: 12px;
  object-fit: contain;
  background: #ffffff;
  padding: 5px;
}

.online-status {
  position: absolute;
  bottom: -2px;
  right: -2px;
  width: 14px;
  height: 14px;
  background: #22c55e;
  border: 3px solid #0f172a;
  border-radius: 50%;
}

.text-info h4 {
  font-size: 1rem;
  font-weight: 700;
  margin: 0;
}

.text-info p {
  font-size: 0.75rem;
  color: #94a3b8;
  margin: 0;
}

/* Body */
.chat-body {
  flex-grow: 1;
  padding: 1.5rem;
  overflow-y: auto;
  background: #f8fafc;
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.msg-bubble {
  max-width: 85%;
  padding: 0.85rem 1.2rem;
  border-radius: 18px;
  font-size: 0.95rem;
  line-height: 1.5;
  animation: fadeIn 0.3s ease;
}

.msg-bubble.bot {
  align-self: flex-start;
  background: #ffffff;
  color: #1e293b;
  border-bottom-left-radius: 4px;
  border: 1px solid #e2e8f0;
}

.msg-bubble.user {
  align-self: flex-end;
  background: #2563eb;
  color: #ffffff;
  border-bottom-right-radius: 4px;
}

/* Typing Indicator */
.typing-indicator {
  display: flex;
  gap: 4px;
  padding: 10px;
}

.typing-indicator span {
  width: 8px;
  height: 8px;
  background: #cbd5e1;
  border-radius: 50%;
  animation: typing 1s infinite ease-in-out;
}

.typing-indicator span:nth-child(2) { animation-delay: 0.2s; }
.typing-indicator span:nth-child(3) { animation-delay: 0.4s; }

@keyframes typing {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-5px); }
}

/* Footer & Options */
.chat-footer {
  padding: 1rem 1.5rem 1.5rem;
  background: #ffffff;
  border-top: 1px solid #f1f5f9;
}

.options-grid {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.option-btn {
  padding: 0.75rem 1rem;
  background: #f1f5f9;
  border: 1px solid #e2e8f0;
  border-radius: 12px;
  font-size: 0.9rem;
  font-weight: 600;
  color: #475569;
  cursor: pointer;
  transition: all 0.2s;
  text-align: left;
}

.option-btn:hover {
  background: #2563eb;
  color: #ffffff;
  border-color: #2563eb;
}

.whatsapp-redirect {
  margin-top: 0.5rem;
}

.btn-whatsapp {
  width: 100%;
  padding: 1rem;
  background: #22c55e;
  color: #ffffff;
  border: none;
  border-radius: 12px;
  font-weight: 800;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.75rem;
  cursor: pointer;
  transition: all 0.3s;
  box-shadow: 0 4px 12px rgba(34, 197, 94, 0.3);
}

.btn-whatsapp:hover {
  background: #16a34a;
  transform: translateY(-2px);
}

@media (max-width: 480px) {
  .chat-window {
    width: calc(100vw - 40px);
    right: -10px;
    height: 70vh;
  }
}
</style>
