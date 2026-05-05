<template>
  <footer class="footer">
    <div class="container">
      <div class="footer-grid">
        <div class="footer-col">
          <img src="/img/logo.png" alt="Antares Resources" class="footer-logo" />
          <p>Ingenieros Consultores<br>Especialistas en servicios de ingeniería, HSE y gestión social para proyectos mineros y energéticos.</p>
        </div>
        <div class="footer-col">
          <h4>Servicios</h4>
          <p><RouterLink to="/servicios">Ingeniería Técnica</RouterLink><br><RouterLink to="/servicios">HSE</RouterLink><br><RouterLink to="/servicios">Gestión Social</RouterLink><br><RouterLink to="/servicios">Operaciones Especiales</RouterLink></p>
        </div>
        <div class="footer-col">
          <h4>Compañía</h4>
          <p><RouterLink to="/nosotros">Nosotros</RouterLink><br><RouterLink to="/servicios">Servicios</RouterLink><br><RouterLink to="/contacto">Contacto</RouterLink></p>
        </div>
        <div class="footer-col">
          <h4>Conecta con nosotros</h4>
          <p><i class="fas fa-envelope"></i> info@antaresresources.com<br><i class="fas fa-phone"></i> +51 (1) XXXX-XXXX<br><i class="fas fa-map-marker-alt"></i> Lima, Perú</p>
        </div>
      </div>
      <div class="copyright">
        <p>© 2026 Antares Resources – Ingeniería que conecta con las personas y las empresas.</p>
      </div>
    </div>
  </footer>
</template>

<script>
export default {
  name: 'FooterComponent'
}
</script>

<style scoped>
.footer {
  background: #0a1722;
  color: #b9d0e0;
  padding: 50px 0 30px;
  margin-top: auto;
}

.container {
  max-width: 100%;
  margin: 0 auto;
  padding: 0 80px;
}

.footer-grid {
  display: grid;
  grid-template-columns: 2fr 1fr 1fr 1fr;
  gap: 2rem;
  margin-bottom: 2rem;
}

.footer-col h4 {
  color: white;
  margin-bottom: 1.2rem;
  font-size: 1.2rem;
  font-weight: 600;
}

.footer-logo {
  height: 38px;
  width: auto;
  margin-bottom: 1.2rem;
  display: block;
  filter: brightness(0) invert(1);
  opacity: 0.9;
}

.footer-col p, .footer-col a {
  color: #9bb7cc;
  text-decoration: none;
  line-height: 1.6;
  font-size: 0.95rem;
}

.footer-col a {
  transition: color 0.3s ease;
}

.footer-col a:hover {
  color: #e09d5e;
}

.footer-col i {
  margin-right: 0.5rem;
  color: #c97e3a;
}

.copyright {
  text-align: center;
  padding-top: 2rem;
  border-top: 1px solid #1f3543;
  font-size: 0.85rem;
  color: #7a8fa3;
}

@media (max-width: 900px) {
  .container {
    padding: 0 24px;
  }

  .footer-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 768px) {
  .footer-grid {
    grid-template-columns: 1fr;
  }
}
</style>
