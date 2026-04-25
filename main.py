"""
Entry point for Antares Resources API
Run from root: python -m uvicorn main:app --reload
Or: python main.py
"""

import sys
from pathlib import Path
import os

# Add backend to path
backend_path = Path(__file__).parent / "backend"
sys.path.insert(0, str(backend_path))

# Change to backend directory for .env loading
os.chdir(backend_path)

from app.main import app

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(
        "app.main:app",
        host="127.0.0.1",
        port=8000,
        reload=True,
    )
