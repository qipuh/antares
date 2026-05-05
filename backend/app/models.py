from sqlalchemy import Column, Integer, String, Text, DateTime, JSON
from app.database import Base
from datetime import datetime

class Service(Base):
    __tablename__ = "services"

    id = Column(Integer, primary_key=True, index=True)
    number = Column(String(10), nullable=True)
    title = Column(String(200), nullable=False)
    description = Column(Text, nullable=False)
    items = Column(JSON, nullable=True)
    image = Column(String(500), nullable=True)
    icon = Column(String(100), nullable=True)

class Project(Base):
    __tablename__ = "projects"

    id = Column(Integer, primary_key=True, index=True)
    category = Column(String(100), nullable=False)
    title = Column(String(200), nullable=False)
    location = Column(String(200), nullable=False)
    year = Column(String(4), nullable=False)
    image = Column(String(500), nullable=True)
    description = Column(Text, nullable=False)

class Contact(Base):
    __tablename__ = "contacts"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(200), nullable=False)
    email = Column(String(200), nullable=False)
    phone = Column(String(50), nullable=True)
    company = Column(String(200), nullable=True)
    subject = Column(String(200), nullable=False)
    service = Column(String(100), nullable=True)
    message = Column(Text, nullable=False)
    created_at = Column(DateTime, default=datetime.utcnow)

class User(Base):
    __tablename__ = "users"

    id = Column(Integer, primary_key=True, index=True)
    username = Column(String(100), unique=True, index=True, nullable=False)
    hashed_password = Column(String(255), nullable=False)
    full_name = Column(String(200), nullable=True)
    is_active = Column(Integer, default=1)

