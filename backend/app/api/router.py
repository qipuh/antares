"""API Routes for Antares Resources"""

from fastapi import APIRouter, HTTPException, Depends, status
from sqlalchemy.orm import Session
from app.database import get_db
from app import models
from pydantic import BaseModel
from typing import List, Optional
from datetime import datetime, timedelta
import bcrypt
from jose import JWTError, jwt
import os

router = APIRouter(prefix="/api", tags=["API"])

# Security Configuration
SECRET_KEY = os.getenv("SECRET_KEY", "antares-secret-key-12345")
ALGORITHM = "HS256"
ACCESS_TOKEN_EXPIRE_MINUTES = 60

# Helper functions for password hashing
def verify_password(plain_password, hashed_password):
    return bcrypt.checkpw(plain_password.encode('utf-8'), hashed_password.encode('utf-8'))

def get_password_hash(password):
    return bcrypt.hashpw(password.encode('utf-8'), bcrypt.gensalt()).decode('utf-8')

# ============================================================================
# Pydantic Models
# ============================================================================

class Token(BaseModel):
    access_token: str
    token_type: str

class LoginRequest(BaseModel):
    username: str
    password: str

class ServiceBase(BaseModel):
    number: Optional[str] = None
    title: str
    description: str
    items: Optional[List[str]] = None
    image: Optional[str] = None
    icon: Optional[str] = None

class ServiceCreate(ServiceBase):
    pass

class ServiceResponse(ServiceBase):
    id: int
    class Config:
        from_attributes = True

class ProjectBase(BaseModel):
    category: str
    title: str
    location: str
    year: str
    image: Optional[str] = None
    description: str

class ProjectCreate(ProjectBase):
    pass

class ProjectResponse(ProjectBase):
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
    phone: Optional[str] = None
    company: Optional[str] = None
    subject: str
    service: Optional[str] = None
    message: str
    created_at: datetime
    class Config:
        from_attributes = True

# ============================================================================
# Authentication
# ============================================================================

@router.post("/login", response_model=Token, tags=["Auth"])
async def login(login_data: LoginRequest, db: Session = Depends(get_db)):
    user = db.query(models.User).filter(models.User.username == login_data.username).first()
    
    # Use the new direct bcrypt verification
    if not user or not verify_password(login_data.password, user.hashed_password):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Usuario o contraseña incorrectos",
            headers={"WWW-Authenticate": "Bearer"},
        )
    
    # Create Access Token
    access_token_expires = timedelta(minutes=ACCESS_TOKEN_EXPIRE_MINUTES)
    expire = datetime.utcnow() + access_token_expires
    to_encode = {"sub": user.username, "exp": expire}
    encoded_jwt = jwt.encode(to_encode, SECRET_KEY, algorithm=ALGORITHM)
    
    return {"access_token": encoded_jwt, "token_type": "bearer"}

# ============================================================================
# Services Endpoints
# ============================================================================

@router.get("/services", response_model=List[ServiceResponse], tags=["Services"])
async def get_services(db: Session = Depends(get_db)):
    return db.query(models.Service).all()

@router.post("/services", response_model=ServiceResponse, tags=["Admin"])
async def create_service(service: ServiceCreate, db: Session = Depends(get_db)):
    db_service = models.Service(**service.dict())
    db.add(db_service)
    db.commit()
    db.refresh(db_service)
    return db_service

@router.delete("/services/{service_id}", tags=["Admin"])
async def delete_service(service_id: int, db: Session = Depends(get_db)):
    db_service = db.query(models.Service).filter(models.Service.id == service_id).first()
    if not db_service:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Servicio no encontrado")
    db.delete(db_service)
    db.commit()
    return {"message": "Servicio eliminado correctamente"}

# ============================================================================
# Projects Endpoints
# ============================================================================

@router.get("/projects", response_model=List[ProjectResponse], tags=["Projects"])
async def get_projects(db: Session = Depends(get_db)):
    return db.query(models.Project).all()

@router.post("/projects", response_model=ProjectResponse, tags=["Admin"])
async def create_project(project: ProjectCreate, db: Session = Depends(get_db)):
    db_project = models.Project(**project.dict())
    db.add(db_project)
    db.commit()
    db.refresh(db_project)
    return db_project

@router.delete("/projects/{project_id}", tags=["Admin"])
async def delete_project(project_id: int, db: Session = Depends(get_db)):
    db_project = db.query(models.Project).filter(models.Project.id == project_id).first()
    if not db_project:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Proyecto no encontrado")
    db.delete(db_project)
    db.commit()
    return {"message": "Proyecto eliminado correctamente"}

# ============================================================================
# Contact Endpoints
# ============================================================================

@router.post("/contact", response_model=dict, tags=["Contact"])
async def create_contact(contact: ContactRequest, db: Session = Depends(get_db)):
    db_contact = models.Contact(**contact.dict())
    db.add(db_contact)
    db.commit()
    db.refresh(db_contact)
    return {"success": True, "message": "Mensaje recibido", "id": db_contact.id}

@router.get("/contacts", response_model=List[ContactResponse], tags=["Admin"])
async def get_contacts(db: Session = Depends(get_db)):
    return db.query(models.Contact).order_by(models.Contact.created_at.desc()).all()

# ============================================================================
# Health & Status
# ============================================================================

@router.get("/status", tags=["Status"])
async def get_api_status():
    """Endpoint renamed to avoid shadowing the status module"""
    return {"status": "online", "timestamp": datetime.now().isoformat()}
