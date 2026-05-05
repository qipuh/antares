<template>
  <div id="app" class="app">
    <NavigationBar v-if="showPublicLayout" />
    <RouterView />
    <FooterComponent v-if="showPublicLayout" />
    <ChatBot v-if="showPublicLayout" />
    <ScrollToTop v-if="showPublicLayout" />
  </div>
</template>

<script>
import NavigationBar from './components/NavigationBar.vue'
import FooterComponent from './components/FooterComponent.vue'
import ChatBot from './components/ChatBot.vue'
import ScrollToTop from './components/ScrollToTop.vue'

export default {
  name: 'App',
  components: {
    NavigationBar,
    FooterComponent,
    ChatBot,
    ScrollToTop
  },
  computed: {
    showPublicLayout() {
      const adminRoutes = ['/admin', '/login']
      return !adminRoutes.some(route => this.$route.path.startsWith(route))
    }
  }
}
</script>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

:root {
  /* Colores corporativos profesionales */
  --primary-dark: #0b1c2c;      /* Azul marino oscuro */
  --primary-light: #12344d;     /* Azul marino */
  --accent-primary: #c97e3a;    /* Naranja terracota */
  --accent-light: #e09d5e;      /* Naranja claro */
  --neutral-light: #f0f4f8;     /* Gris claro */
  --text-dark: #1a2a3f;         /* Azul oscuro para texto */
  --text-light: #4a627a;        /* Azul gris para texto secundario */

  /* Neutral */
  --white: #ffffff;
  --border: #e0e0e0;
  --shadow: rgba(0, 0, 0, 0.06);
  --shadow-hover: rgba(0, 0, 0, 0.12);
}

html, body {
  font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  line-height: 1.6;
  color: var(--text-dark);
  background-color: var(--white);
  position: relative;
}

/* Textura topográfica sutil de fondo */
body::before {
  content: '';
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-image:
    repeating-linear-gradient(
      0deg,
      transparent,
      transparent 2px,
      rgba(27, 77, 92, 0.01) 2px,
      rgba(27, 77, 92, 0.01) 4px
    ),
    repeating-linear-gradient(
      90deg,
      transparent,
      transparent 2px,
      rgba(27, 77, 92, 0.01) 2px,
      rgba(27, 77, 92, 0.01) 4px
    );
  pointer-events: none;
  z-index: 0;
}

#app {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
  padding-top: 0;
}

/* Scrollbar styling */
::-webkit-scrollbar {
  width: 10px;
}

::-webkit-scrollbar-track {
  background: #f1f1f1;
}

::-webkit-scrollbar-thumb {
  background: #888;
  border-radius: 5px;
}

::-webkit-scrollbar-thumb:hover {
  background: #555;
}
</style>
