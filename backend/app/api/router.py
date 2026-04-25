"""API Routes for Antares Resources"""

from fastapi import APIRouter, HTTPException, Depends
from sqlalchemy.orm import Session
from app.database import get_db
from pydantic import BaseModel
from typing import List, Optional
from datetime import datetime

router = APIRouter(prefix="/api", tags=["API"])

# ============================================================================
# Pydantic Models
# ============================================================================

class ServiceBase(BaseModel):
    title: str
    description: str

class ServiceResponse(ServiceBase):
    id: int

    class Config:
        from_attributes = True

class ContactRequest(BaseModel):
    name: str
    email: str
    phone: Optional[str] = None
    company: Optional[str] = None
    subject: str
    service: Optional[str] = None
    message: str

class ContactResponse(BaseModel):
    id: int
    name: str
    email: str
    subject: str
    created_at: datetime

    class Config:
        from_attributes = True

class CompanyInfoResponse(BaseModel):
    name: str = "Antares Resources SAC"
    description: str = "Ingenieros Consultores"
    email: str = "info@antaresresources.com"
    phone: str = "+51 (1) XXXX-XXXX"
    location: str = "Lima, Perú"
    website: str = "https://antaresresources.com"

# ============================================================================
# Public Endpoints
# ============================================================================

@router.get("/services", response_model=List[dict], tags=["Services"])
async def get_services():
    """Get all services"""
    services = [
        {
            "id": 1,
            "number": "01",
            "title": "Ingeniería y Consultoría Técnica",
            "description": "Diseño, desarrollo, evaluación y gestión de proyectos de ingeniería",
            "items": [
                "Estudios técnicos y planeamiento",
                "Supervisión y control de calidad",
                "Evaluación de riesgos",
                "Gerenciamiento de proyectos",
                "Proyectos greenfield y brownfield"
            ]
        },
        {
            "id": 2,
            "number": "02",
            "title": "Seguridad, Salud Ocupacional y Medio Ambiente (HSE)",
            "description": "Diseño, implementación, evaluación y auditoría de sistemas de gestión",
            "items": [
                "Sistemas de gestión HSE ISO 45001, ISO 14001, ISO 9001",
                "Planes HSE y matrices de riesgo",
                "Evaluación de riesgos críticos (CRM)",
                "Auditorías internas, externas y legales",
                "Supervisión técnica HSE en campo y gabinete"
            ]
        },
        {
            "id": 3,
            "number": "03",
            "title": "Gestión de Riesgos y Cumplimiento Normativo",
            "description": "Elaboración, implementación y seguimiento de planes HSE",
            "items": [
                "Matrices IPERC, WRAC, HIRA",
                "Evaluación de riesgos críticos (CRM)",
                "Controles operacionales",
                "Monitoreo ambiental y ocupacional",
                "Investigaciones de incidentes y accidentes"
            ]
        },
        {
            "id": 4,
            "number": "04",
            "title": "Capacitación y Entrenamiento",
            "description": "Servicios de capacitación, entrenamiento y certificación de personal",
            "items": [
                "Capacitación en seguridad y HSE",
                "Metodología FEL, HAZOP, BTA",
                "Critical Risk Management (CRM)",
                "Respuesta a emergencias",
                "Gestión de crisis"
            ]
        },
        {
            "id": 5,
            "number": "05",
            "title": "Gestión Social y Sostenibilidad",
            "description": "Consultoría integral en gestión social y sostenibilidad",
            "items": [
                "Gestión de riesgos sociales",
                "Mapeo de clima social",
                "Relacionamiento comunitario",
                "Gestión de stakeholders",
                "Programas de inversión social"
            ]
        },
        {
            "id": 6,
            "number": "06",
            "title": "Operaciones Especiales y Soporte Técnico",
            "description": "Asesoría técnica especializada en prospección minera y exploración",
            "items": [
                "Gestión de prospección y exploración minera",
                "Proyectos greenfield y brownfield",
                "Evaluaciones de riesgos aeronáuticos",
                "Auditorías de campamentos",
                "Supervisión en paradas de planta"
            ]
        },
        {
            "id": 7,
            "number": "07",
            "title": "Comercialización y Tecnología",
            "description": "Comercialización, importación, exportación, alquiler y representación de equipos, herramientas, tecnología, software y soluciones digitales",
            "items": [
                "Comercialización de equipos especializados",
                "Importación y exportación",
                "Alquiler de tecnología y herramientas",
                "Soluciones digitales HSE",
                "Software de gestión de riesgos"
            ]
        },
        {
            "id": 8,
            "number": "08",
            "title": "Alianzas y Contratación",
            "description": "Celebración de contratos, convenios y alianzas estratégicas con personas naturales o jurídicas",
            "items": [
                "Alianzas estratégicas internacionales",
                "Contratos y convenios especializados",
                "Relaciones con proveedores",
                "Alianza Kunan Solutions (relacionamiento comunitario)",
                "Alianza Kennedy Exploraciones (perforación minera)"
            ]
        }
    ]
    return services

@router.get("/company", response_model=CompanyInfoResponse, tags=["Company"])
async def get_company_info():
    """Get company information"""
    return CompanyInfoResponse()

@router.post("/contact", response_model=dict, tags=["Contact"])
async def create_contact(contact: ContactRequest, db: Session = Depends(get_db)):
    """Create a contact request"""
    # TODO: Save to database
    # db_contact = Contact(**contact.dict())
    # db.add(db_contact)
    # db.commit()
    # db.refresh(db_contact)

    return {
        "success": True,
        "message": "Mensaje recibido. Nos contactaremos pronto.",
        "id": 1,
        "email": contact.email
    }

@router.get("/contacts", response_model=List[dict], tags=["Contact"])
async def get_contacts(db: Session = Depends(get_db)):
    """Get all contact requests"""
    # TODO: Get from database
    # contacts = db.query(Contact).all()
    return []

# ============================================================================
# Health & Status
# ============================================================================

@router.get("/status", tags=["Status"])
async def status():
    """API status"""
    return {
        "status": "online",
        "message": "Antares Resources API is running",
        "timestamp": datetime.now().isoformat()
    }
