import sys
from pathlib import Path
import bcrypt

# Add the current directory to sys.path to find 'app'
sys.path.append(str(Path(__file__).parent))

from app.database import SessionLocal, engine
from app import models

def get_password_hash(password):
    return bcrypt.hashpw(password.encode('utf-8'), bcrypt.gensalt()).decode('utf-8')

def seed_data():
    db = SessionLocal()
    
    print("Iniciando proceso de seeding...")

    # 1. Verificar/Crear Usuario Administrador (Siempre se ejecuta)
    if not db.query(models.User).filter(models.User.username == "admin").first():
        print("Creando usuario administrador default...")
        admin_user = models.User(
            username="admin",
            hashed_password=get_password_hash("admin123"),
            full_name="Administrador Antares"
        )
        db.add(admin_user)
        db.commit()
        print("Usuario 'admin' creado con éxito.")
    else:
        print("El usuario 'admin' ya existe.")

    # 2. Verificar/Crear Servicios y Proyectos
    if not db.query(models.Service).first():
        print("Poblando tabla de servicios y proyectos...")
        
        # Initial Services
        services = [
            models.Service(
                number="01", title="Ingeniería y Consultoría Técnica",
                description="Desarrollo integral de proyectos de ingeniería en minería, energía e infraestructura.",
                image="https://images.unsplash.com/photo-1581094794329-c8112a89af12?w=800&auto=format",
                icon="construct-outline"
            ),
            models.Service(
                number="02", title="Seguridad y Salud Ocupacional (HSE)",
                description="Sistemas de gestión HSE bajo estándares ISO 45001 e ISO 14001.",
                image="https://images.unsplash.com/photo-1589939705384-5185137a7f0f?w=800&auto=format",
                icon="shield-checkmark-outline"
            )
        ]

        # Initial Projects
        projects = [
            models.Project(
                category="Minería", title="Supervisión Técnica Mina Cobre",
                location="Cusco, Perú", year="2023",
                image="https://images.unsplash.com/photo-1578319439584-104c94d37305?w=1000&auto=format",
                description="Gestión integral de supervisión técnica."
            )
        ]

        for s in services: db.add(s)
        for p in projects: db.add(p)
        db.commit()
        print("Servicios y proyectos creados con éxito.")
    else:
        print("Los servicios ya existen. Saltando seed de contenido.")

    print("Proceso de seed finalizado.")
    db.close()

if __name__ == "__main__":
    seed_data()
