"""
Antares Resources API
FastAPI backend for Vue.js frontend
"""

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles
from pathlib import Path
import os
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

# Create FastAPI app
app = FastAPI(
    title=os.getenv("API_TITLE", "Antares Resources API"),
    description="API for Antares Resources - Engineering Consultants",
    version=os.getenv("API_VERSION", "1.0.0"),
)

# CORS Configuration
origins = [
    "http://localhost",
    "http://localhost:5173",
    "http://localhost:8000",
    "http://localhost:8001",
    "http://127.0.0.1:5173",
    "http://127.0.0.1:8000",
]

app.add_middleware(
    CORSMiddleware,
    allow_origins=origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Database configuration
from app.database import engine, Base, SessionLocal
from app import models
Base.metadata.create_all(bind=engine)

# Optional: Seed initial data if empty
db = SessionLocal()
if not db.query(models.Service).first():
    from seed import seed_data
    seed_data()
db.close()

# Include routers
try:
    from app.api import router as api_router
except ImportError:
    # When running from root
    import sys
    from pathlib import Path
    sys.path.insert(0, str(Path(__file__).parent.parent))
    from app.api import router as api_router

app.include_router(api_router.router)

# Health check endpoint
@app.get("/health", tags=["Health"])
async def health_check():
    """Health check endpoint"""
    return {
        "status": "ok",
        "message": "Antares Resources API is running",
        "version": os.getenv("API_VERSION", "1.0.0")
    }

# Root endpoint
@app.get("/", tags=["Root"])
async def root():
    """Root endpoint"""
    return {
        "name": "Antares Resources API",
        "version": os.getenv("API_VERSION", "1.0.0"),
        "docs": "/docs",
        "openapi": "/openapi.json"
    }

# Mount static files (Vue.js dist)
# Uncomment when building for production
# app.mount("/", StaticFiles(directory="dist", html=True), name="static")

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(
        "main:app",
        host=os.getenv("HOST", "127.0.0.1"),
        port=int(os.getenv("PORT", 8000)),
        reload=os.getenv("ENVIRONMENT") == "development",
    )
