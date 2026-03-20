"""Application routes."""

from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session
from app.database import get_db

router = APIRouter()


@router.get("/users")
async def list_users(db: Session = Depends(get_db)):
    """List all users."""
    return {"message": "Users endpoint - Coming soon"}


@router.get("/documents")
async def list_documents(db: Session = Depends(get_db)):
    """List documents."""
    return {"message": "Documents endpoint - Coming soon"}


@router.get("/insights")
async def list_insights(db: Session = Depends(get_db)):
    """List financial insights."""
    return {"message": "Insights endpoint - Coming soon"}
