<template>
  <footer class="footer">
    <div class="container">
      <div class="footer-content">
        <div class="footer-section">
          <h3>ANTARES RESOURCES</h3>
          <p>Ingenieros Consultores</p>
          <p class="description">Especialistas en servicios de ingeniería, HSE y gestión social para proyectos mineros y energéticos.</p>
        </div>

        <div class="footer-section">
          <h4>Servicios</h4>
          <ul>
            <li><a href="#servicios">Ingeniería Técnica</a></li>
            <li><a href="#servicios">HSE</a></li>
            <li><a href="#servicios">Gestión Social</a></li>
            <li><a href="#servicios">Operaciones Especiales</a></li>
          </ul>
        </div>

        <div class="footer-section">
          <h4>Compañía</h4>
          <ul>
            <li><RouterLink to="/nosotros">Nosotros</RouterLink></li>
            <li><RouterLink to="/servicios">Servicios</RouterLink></li>
            <li><RouterLink to="/contacto">Contacto</RouterLink></li>
          </ul>
        </div>

        <div class="footer-section">
          <h4>Contacto</h4>
          <p>📧 info@antaresresources.com</p>
          <p>📞 +51 (xx) xxxx-xxxx</p>
          <p>📍 Lima, Perú</p>
        </div>
      </div>

      <div class="footer-bottom">
        <p>&copy; 2024 Antares Resources SAC. Todos los derechos reservados.</p>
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
  background-color: #1a1a1a;
  color: #fff;
  padding: 3rem 0 1rem;
  margin-top: auto;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.footer-content {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 2rem;
  margin-bottom: 2rem;
}

.footer-section h3 {
  font-size: 1.3rem;
  margin-bottom: 0.5rem;
  color: #0fbac3;
}

.footer-section h4 {
  font-size: 1rem;
  margin-bottom: 1rem;
  color: #0fbac3;
}

.footer-section p {
  margin-bottom: 0.5rem;
  font-size: 0.95rem;
  line-height: 1.5;
}

.footer-section .description {
  color: #ccc;
  font-size: 0.9rem;
}

.footer-section ul {
  list-style: none;
}

.footer-section ul li {
  margin-bottom: 0.5rem;
}

.footer-section ul li a {
  color: #ccc;
  text-decoration: none;
  transition: color 0.3s ease;
}

.footer-section ul li a:hover {
  color: #0fbac3;
}

.footer-bottom {
  border-top: 1px solid #333;
  padding-top: 1rem;
  text-align: center;
  font-size: 0.9rem;
  color: #999;
}
</style>
