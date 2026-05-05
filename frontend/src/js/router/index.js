import { createRouter, createWebHistory } from 'vue-router'
import Home from '../pages/Home.vue'
import Services from '../pages/Services.vue'
import About from '../pages/About.vue'
import Contact from '../pages/Contact.vue'
import Projects from '../pages/Projects.vue'
import ProjectDetail from '../pages/ProjectDetail.vue'
import ServiceDetail from '../pages/ServiceDetail.vue'

const routes = [
  {
    path: '/',
    name: 'home',
    component: Home
  },
  {
    path: '/servicios',
    name: 'services',
    component: Services
  },
  {
    path: '/servicios/:id',
    name: 'service-detail',
    component: ServiceDetail
  },
  {
    path: '/proyectos',
    name: 'projects',
    component: Projects
  },
  {
    path: '/proyectos/:id',
    name: 'project-detail',
    component: ProjectDetail
  },
  {
    path: '/nosotros',
    name: 'about',
    component: About
  },
  {
    path: '/contacto',
    name: 'contact',
    component: Contact
  },
  {
    path: '/login',
    name: 'login',
    component: () => import('../pages/admin/Login.vue')
  },
  {
    path: '/admin',
    component: () => import('../pages/admin/AdminLayout.vue'),
    meta: { requiresAuth: true },
    children: [
      {
        path: '',
        name: 'admin-dashboard',
        component: () => import('../pages/admin/DashboardHome.vue')
      },
      {
        path: 'servicios',
        name: 'admin-services',
        component: () => import('../pages/admin/Services.vue')
      },
      {
        path: 'proyectos',
        name: 'admin-projects',
        component: () => import('../pages/admin/Projects.vue')
      },
      {
        path: 'contactos',
        name: 'admin-contacts',
        component: () => import('../pages/admin/Contacts.vue')
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior() {
    return { top: 0 }
  }
})

// Navigation Guard
router.beforeEach((to, from, next) => {
  const isAuthenticated = localStorage.getItem('admin_token')
  
  if (to.matched.some(record => record.meta.requiresAuth)) {
    if (!isAuthenticated) {
      next('/login')
    } else {
      next()
    }
  } else {
    next()
  }
})

export default router
